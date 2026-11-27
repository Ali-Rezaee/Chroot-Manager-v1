

````markdown
# Chroot Manager — Version 1

A Bash script for creating and configuring a basic Linux `chroot` environment for a specified user.

## Features

- Creates a new Linux user
- Sets a password for the user
- Creates a custom `chroot` directory
- Copies Bash into the `chroot` environment
- Copies the required Bash libraries
- Creates required device nodes inside `/dev`
- Mounts `/dev/pts`
- Creates the user's home directory
- Configures SSH to place the specified user inside the `chroot`
- Sets ownership of the home directory to the specified user
- Sets permissions for the home directory and its contents

## Important Note

This is **Version 1** of the project.

The current `chroot` environment contains only the required built-in components and **does not include additional Linux commands such as `ls`, `cp`, `mkdir`, `date`, etc.**

Additional commands and features will be added in future versions of the project.

## Requirements

- Linux
- Bash
- OpenSSH server
- Root privileges

## Root Privileges

This script requires **root access** because it performs operations such as:

- Creating users
- Creating device nodes
- Mounting `/dev/pts`
- Modifying SSH configuration
- Creating and configuring the `chroot` environment

Run the script as root.

## Usage

```bash
chmod +x chroot.sh
./chroot.sh
```

## Current Limitations

Version 1 provides only a basic `chroot` environment.

Additional commands are intentionally not included in this version.

## Future Improvements

Future versions will add:

- Additional Linux commands
- More complete command dependencies
- Improved environment isolation
- Additional security features
- Better error handling
- More configuration options

## Disclaimer

This project is created for educational purposes and Linux system administration practice.
````
