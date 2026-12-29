# Execution log guide and historical limitations

The [execution log](execution_log.md) is the frozen historical append-only record of observed project commands and outcomes. It is useful for audit and historical context, but it is not a single executable replay script.

## Reading the existing log

- Entries marked **retroactive** were written after the execution, from output available at the time. Their times are approximate where stated.
- Some older entries record inline commands that were not saved as scripts. The log identifies these cases rather than implying that the commands can be replayed.
- Later deduplication entries record the named review runner, SQL dependencies, observed result and checkpoint context. They do not all contain a complete timestamp, environment description and verbatim command transcript.
- The opening paragraph of `execution_log.md` records commit `68a0db10d6ee2e5096fafbd939d79b5827ccf849`. **Correction:** that hash is historical context from the early log entries; it must not be interpreted as the commit for every later entry or as the current head of the `work` branch. Later sections refer to their own checkpoint hashes where available. The original log is left unchanged because it is append-only.

Missing historical details must not be reconstructed by guesswork. The log should not be treated as proof that an execution happened at a time, in an environment, or against a commit that it does not explicitly identify.

## Requirements for new executions

For every new script, SQL statement, migration or executable check:

1. Save the complete executable content in the repository before running it.
2. Review the saved file and execute that file, not an ephemeral copy.
3. Record the date, time and timezone; purpose; script path; exact command; relevant SQL dependencies; target environment; observed status and outcome; warnings or errors; and commit hash when available.
4. Append the entry immediately after the execution to the current per-task log. Use `logs/metadata/` for new metadata lots and exports; preserve the historical aggregate unchanged. Keep failed and partial attempts as well as successful ones.
5. Never add credentials, passwords or secret connection strings.

These requirements are defined in [AGENTS.md](../AGENTS.md).

## Reproducing the reviewed catalogue

For the catalogue with prerequisites, verify the [step 324 checksum](../dump/agregation-enriched-2310-324.dump.sha256) and restore the [PostgreSQL 17 dump](../dump/agregation-enriched-2310-324.dump) as described in the README. The [catalogue guide](../docs/catalogue_guide.md) covers earlier snapshots and reproducible exports.

Historical replay is optional and requires the appropriate verified checkpoint. The 2,509-record historical snapshot, the 2,496-record editorial checkpoint and the 2,310-record reviewed dump are different states; do not substitute one for another. Use the scripts and starting-state checks documented in the [repository README](../README.md).
