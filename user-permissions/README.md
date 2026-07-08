# User & Group Management / File Permissions

`setup_user_permissions.sh` is a hands-on demo of core Linux access-control fundamentals: creating users and groups, and applying permission structures to a shared directory.

## What it demonstrates

- **Group creation** with `groupadd`
- **User creation** with `useradd -m -G` (home directory + immediate group membership)
- **Adding an existing user to a group** with `usermod -aG`
- **Ownership control** with `chown owner:group`
- **Permission bits** with `chmod`, including the **setgid bit** (`2770`) so any new file created inside the folder automatically inherits the group — a common real-world pattern for shared team directories

## Why `2770` specifically

| Digit | Meaning |
|---|---|
| `2` | setgid — new files/folders inherit the parent's group |
| `7` (owner) | read + write + execute |
| `7` (group) | read + write + execute |
| `0` (others) | no access at all |

This mirrors a realistic setup: a shared project folder where a whole team can collaborate, but outsiders on the same machine can't see or touch it.

## Usage

```bash
chmod +x setup_user_permissions.sh
sudo ./setup_user_permissions.sh
```

Edit the variables at the top (`GROUP_NAME`, `USER_NAME`, `PROJECT_DIR`) to match your own lab setup.

## Verifying it worked

```bash
ls -ld /srv/projects/shared
id projectuser
```

You should see the group listed as `devteam` and permission bits showing `drwxrws---`.
