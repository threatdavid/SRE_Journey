
# Automated Backup Script

A simple Bash script that automates folder backups using `cp`, `find`, and `cron`.

## Overview

The purpose of this script is to automate the backup process of a directory within my SRE Journey.

The script performs three main operations:

1. **Create the backup directory:** Creates the destination directory if it does not already exist and checks whether the operation was successful.

2. **Copy the source files:** Uses the `cp` command to copy the contents of the source directory to the backup destination.

3. **Log and clean up:** Redirects standard output to a backup log file to keep track of the operations. It also uses the `find` command to identify and remove old backups that have not been modified within the last 72 hours.

The cleanup process helps prevent unnecessary storage consumption over time.

## Configuration

Before running the script, you need to modify three variables according to your environment:

| Variable | Description |
|---|---|
| `FROM` | Source directory containing the files to back up. |
| `TO` | Destination directory where backups will be stored. |
| `BACKUP_LOG_PATH` | Location of the log file used to register backup operations. |

Make sure these paths point to the directories you actually want to use.

## Installation and Usage

1. Clone or download this repository.
2. Open the Bash script and configure the three variables described above.
3. Make the script executable:

   ```bash
   chmod +x backup.sh
   ```

4. Run the script to test the backup process:

   ```bash
   ./backup.sh
   ```

### Automating with Cron

To execute the backup automatically, you can schedule it using `cron`.

First, make sure `cron` is available and running on your system.

Open your crontab:

```bash
crontab -e
```

Add the following entry to execute the script every day at 8:00 AM:

```bash
0 20 * * * /path/to/backup.sh
```

You can change the schedule according to your needs.

## Error Handling

One of the more challenging parts of this exercise was handling potential errors during execution.

I used:

- `set -euo pipefail` to make the script fail when encountering unsuccessful commands, undefined variables, or errors in pipelines.
- `if/else` statements to check whether specific operations were successful.
- Standard error (`stderr`) to report errors and exit code `1` to indicate failure.

These mechanisms help prevent the script from continuing when an operation fails.

## What I Learned

Although the script is relatively simple, this exercise helped me practice some important Bash concepts:

- Working with variables and directory paths.
- Creating directories and copying files.
- Redirecting standard output and standard error.
- Using conditional statements for error handling.
- Working with `find` to locate and clean up old files.
- Automating recurring tasks with `cron`.

The main challenge was not the backup operation itself, but making the script handle errors properly and behave predictably.
