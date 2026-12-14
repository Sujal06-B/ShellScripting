# Shell Scripting Fundamentals & Practice

![Bash](https://img.shields.io/badge/Language-Bash-4EAA25?logo=gnu-bash&logoColor=white)
![Platform](https://img.shields.io/badge/Platform-Linux%20%2F%20WSL-FCC624?logo=linux&logoColor=black)

A structured collection of Bash shell scripting examples and hands-on exercises covering core scripting concepts, control flow, functions, Linux system administration, and text processing with `awk`.

---

## Repository Structure

```text
ShellScripting/
├── 01-basics/              # Hello world, variables, comments, and CLI arguments
├── 02-conditionals/        # If-else logic and file existence checks
├── 03-loops/               # For loops, sequences, and batch operations
├── 04-functions/           # Reusable functions and cross-script sourcing
├── 05-system-admin/        # Package management, services, and error handling
├── 06-awk-and-logs/        # Log parsing with awk and system resource monitoring
└── README.md
```

---

## Modules & Scripts

### `01-basics/` — Core Scripting Fundamentals
| Script | Description |
| :--- | :--- |
| [`hello.sh`](01-basics/hello.sh) | Minimal script printing a greeting. |
| [`script.sh`](01-basics/script.sh) | Simple greeting output example. |
| [`variables.sh`](01-basics/variables.sh) | Declaring and interpolating shell variables. |
| [`comments.sh`](01-basics/comments.sh) | Single-line (`#`) and multi-line (`<<`) comment syntax. |
| [`arguments.sh`](01-basics/arguments.sh) | Reading positional parameters (`$0`, `$1`, `$2`, `$#`, `$@`). |

### `02-conditionals/` — Conditional Logic
| Script | Description |
| :--- | :--- |
| [`ifelse.sh`](02-conditionals/ifelse.sh) | Numeric comparison using `if` / `else` (`-gt`). |
| [`fileexits.sh`](02-conditionals/fileexits.sh) | Prompting for a filename and checking if it exists (`-f`). |

### `03-loops/` — Loops & Iteration
| Script | Description |
| :--- | :--- |
| [`forloopcar.sh`](03-loops/forloopcar.sh) | Iterating over a list of strings with a `for` loop. |
| [`printingno.sh`](03-loops/printingno.sh) | Printing a numeric sequence (`1..10`) using `seq`. |
| [`printingfiles.sh`](03-loops/printingfiles.sh) | Iterating over `.txt` files and printing a timestamp. |
| [`multifilecreation.sh`](03-loops/multifilecreation.sh) | Creating multiple directories (`day1`–`day5`) in a loop. |
| [`loops.sh`](03-loops/loops.sh) | Interactive loop for creating multiple system users. |

### `04-functions/` — Functions & Modularity
| Script | Description |
| :--- | :--- |
| [`functions.sh`](04-functions/functions.sh) | Defining and invoking a basic Bash function. |
| [`funtoinstallpkg.sh`](04-functions/funtoinstallpkg.sh) | Passing arguments to a function to install a package via `apt`. |
| [`funtocreateuser.sh`](04-functions/funtocreateuser.sh) | Function that prompts for credentials and creates a Linux user. |
| [`funtoremoveuser.sh`](04-functions/funtoremoveuser.sh) | Function that deletes a Linux user and their home directory. |
| [`funcallinanotherscript.sh`](04-functions/funcallinanotherscript.sh) | Sourcing and calling `Create_user` from `funtocreateuser.sh`. |

### `05-system-admin/` — System Administration & Error Handling
| Script | Description |
| :--- | :--- |
| [`installpkg.sh`](05-system-admin/installpkg.sh) | Updates `apt`, installs a package, and starts/checks its service. |
| [`checkpackage.sh`](05-system-admin/checkpackage.sh) | Checks if a `.deb` package is installed via `dpkg` before installing. |
| [`runservice.sh`](05-system-admin/runservice.sh) | Prompts for a service name and starts it with `systemctl`. |
| [`errorhandling.sh`](05-system-admin/errorhandling.sh) | Demonstrates `set -e` and fallback handling with `||`. |

### `06-awk-and-logs/` — Text Processing & Monitoring
| File | Description |
| :--- | :--- |
| [`awk.sh`](06-awk-and-logs/awk.sh) | Filtering, column extraction, and pattern matching on `logs.txt`. |
| [`useofawk.sh`](06-awk-and-logs/useofawk.sh) | System health summary (memory, disk, top processes) using `awk`. |
| [`logs.txt`](06-awk-and-logs/logs.txt) | Sample server log dataset used by `awk.sh`. |

---

## Getting Started

### Prerequisites
- A Unix-like shell environment (**Linux**, **macOS**, or **WSL** on Windows) with **Bash** (`4.0+` recommended).
- Standard GNU utilities (`awk`, `free`, `df`, `ps`).
- Debian/Ubuntu-based system with `sudo` privileges for package (`apt`, `dpkg`), service (`systemctl`), and user management (`useradd`, `deluser`) scripts.

### Running a Script

1. **Clone the repository:**
   ```bash
   git clone <your-repo-url>
   cd ShellScripting
   ```

2. **Make a script executable and run it:**
   ```bash
   chmod +x 01-basics/arguments.sh
   ./01-basics/arguments.sh arg1 arg2
   ```
   Or run directly with `bash`:
   ```bash
   bash 01-basics/hello.sh
   ```

3. **Scripts with relative file dependencies:**
   Run [`04-functions/funcallinanotherscript.sh`](04-functions/funcallinanotherscript.sh) and [`06-awk-and-logs/awk.sh`](06-awk-and-logs/awk.sh) from inside their respective directories so relative paths (`./funtocreateuser.sh` and `logs.txt`) resolve properly:
   ```bash
   cd 06-awk-and-logs
   bash awk.sh
   ```

---

## Disclaimer

Scripts in `03-loops/loops.sh`, `04-functions/`, and `05-system-admin/` invoke `sudo` to modify system users, packages, or services. Review each script before running it on a live or production machine.
