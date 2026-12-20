"""Reproduce the author review on a private PostgreSQL 17 cluster without a socket."""
import argparse
import pathlib
import re
import subprocess

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("bin", type=pathlib.Path)
parser.add_argument("cluster", type=pathlib.Path)
parser.add_argument("artifacts", type=pathlib.Path)
parser.add_argument("inputs", nargs="+", type=pathlib.Path)
args = parser.parse_args()
root = pathlib.Path.cwd().resolve()
args.artifacts.mkdir(parents=True, exist_ok=True)
artifacts = args.artifacts.resolve()
bin_dir = args.bin.resolve()

def literal(path):
    return "'" + str(path.resolve()).replace("'", "''") + "'"

def expand(lines, source, dump=False):
    for line in lines:
        if line.startswith("\\"):
            if re.match(r"^\\(?:un)?restrict\s", line) and dump:
                continue
            if re.match(r"^\\set\s+ON_ERROR_STOP\s", line):
                continue
            if line.startswith("\\ir "):
                target = (source.parent / line[4:].strip()).resolve()
                if not target.is_relative_to(root):
                    raise ValueError(f"Unexpected include outside project: {target}")
                yield from expand(iter(target.read_text().splitlines()), target)
                continue
            if line.startswith("\\copy "):
                match = re.fullmatch(r"\\copy (.+?) FROM '([^']+)' (.+)", line, re.I)
                if not match:
                    raise ValueError(f"Unsupported COPY command: {line}")
                table, name, options = match.groups()
                path = (root / name).resolve()
                if not path.is_relative_to(root):
                    raise ValueError(f"Unexpected COPY source: {path}")
                yield f"COPY {table} FROM {literal(path)} {options.rstrip(';')};"
                continue
            raise ValueError(f"Unsupported psql directive: {line}")
        if dump and re.match(r"^COPY .+ FROM stdin;$", line):
            data = artifacts / f"copy-{expand.count:03}.tsv"
            expand.count += 1
            with data.open("w") as file:
                for item in lines:
                    if item == r"\.":
                        break
                    file.write(item + "\n")
                else:
                    raise ValueError("Unterminated dump COPY")
            yield line.removesuffix("stdin;") + literal(data) + ";"
        elif line.strip():
            yield line

expand.count = 0
for position, source in enumerate(args.inputs):
    source = source.resolve()
    dump = source.suffix == ".dump"
    contents = (subprocess.check_output([bin_dir / "pg_restore", "--no-owner", "--no-acl", "-f", "-", source], text=True)
                if dump else source.read_text())
    payload = "\n".join(expand(iter(contents.splitlines()), source, dump)) + "\n\n"
    label = f"{position:02d}-{source.stem}"
    effective = artifacts / (label + ".sql")
    effective.write_text(payload)
    result = subprocess.run([bin_dir / "postgres", "--single", "-j", "-D", args.cluster, "postgres"],
                            input=payload, text=True, stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
    (artifacts / (label + ".log")).write_text(result.stdout)
    errors = re.findall(r"^.*(?:ERROR|FATAL|PANIC):.*$", result.stdout, re.M)
    if errors or result.returncode:
        raise SystemExit(f"{source.name}: FAILED exit {result.returncode}: " + "\n".join(errors))
    print(f"{source.name}: SUCCESS", flush=True)
