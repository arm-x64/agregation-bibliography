## Script Execution and Serialization

Whenever you execute or generate a script as part of this project, you MUST preserve the complete script in the repository.

Requirements:

1. **Never execute an ephemeral script.** Do not execute inline Python, SQL, shell, or other scripts without first saving the complete script to a file.
2. **Save before execution.** Create or update the corresponding file in the appropriate project directory before running it.
3. **Preserve exact contents.** The saved file must contain the exact code that is executed, including SQL statements, parameters, and relevant configuration.
4. **Use meaningful filenames.** Follow the existing project naming conventions and directory structure.
5. **Keep scripts reusable.** Prefer standalone scripts that can be executed again to reproduce the same operation.
6. **Version control.** Ensure scripts are suitable for committing to Git. Never include secrets, credentials, or sensitive runtime data.
7. **Execution traceability.** After execution, report:
   - Script filename and path.
   - Command used to execute it.
   - Execution result (success or failure).
   - Any relevant output or errors.

If a temporary script is absolutely necessary, save it in a designated temporary scripts directory before execution. Do not silently delete it afterwards. NEVER DELETE TEMPORARY FILES.

**This requirement applies to all agents, all sessions, and all project tasks.**

## Execution Logging and Auditability

Every time an agent executes a script, SQL statement, database migration, or other executable code for this project, it MUST record the execution in a separate per-task log. New metadata lots and export runs belong in `logs/metadata/`; preserve the historical aggregate `logs/execution_log.md` unchanged.

### Logging requirements

1. Create the relevant per-task log if it does not exist. Do not write to the historical aggregate.
2. Append a new entry after every execution. Never overwrite or remove previous entries.
3. Record the following information:
   - Execution date and time (including timezone).
   - Task or purpose.
   - Script filename and repository path.
   - Exact command used to execute the script.
   - Related SQL files or dependencies, if applicable.
   - Target environment (development, test, production).
   - Execution result (SUCCESS, FAILURE, or PARTIAL).
   - Short summary of the outcome.
   - Errors or warnings, if any.
   - Git commit hash, if available.
4. Record failed executions as well as successful ones.
5. If execution is interrupted or partially completed, explicitly document what was completed and what remains.
6. Never fabricate execution results. Only record results actually observed.
7. Never include passwords, credentials, connection strings containing secrets, or sensitive data in the log.
8. Update the log immediately after each execution, before proceeding to the next task.

### Mandatory execution workflow

The execution workflow MUST be:

1. Write the complete script to its repository file.
2. Review the script.
3. Execute the script.
4. Capture its exit status and relevant output.
5. Append the execution details to the relevant per-task log.
6. Report the script path and execution outcome to the user.

**No execution is considered fully documented until its log entry has been written.**

These requirements apply to all agents, all sessions, and all project tasks.