#!/bin/bash
# setup_user_permissions.sh
# Demonstrates basic Linux user/group management and file permission control.
#
# What it does:
#   1. Creates a new group (if it doesn't already exist)
#   2. Creates a new user and adds them to that group
#   3. Creates a project folder owned by that group
#   4. Locks down permissions so only group members can read/write into it
#
# Run as root or with sudo.

set -e

GROUP_NAME="devteam"
USER_NAME="projectuser"
PROJECT_DIR="/srv/projects/shared"

echo "----- User & Group Setup -----"

# 1. Create the group if it doesn't exist
if ! getent group "$GROUP_NAME" > /dev/null 2>&1; then
    groupadd "$GROUP_NAME"
    echo "Group created: $GROUP_NAME"
else
    echo "Group already exists: $GROUP_NAME"
fi

# 2. Create the user and add to the group (no login shell, for a service-style account)
if ! id "$USER_NAME" > /dev/null 2>&1; then
    useradd -m -G "$GROUP_NAME" -s /bin/bash "$USER_NAME"
    echo "User created: $USER_NAME (added to $GROUP_NAME)"
else
    usermod -aG "$GROUP_NAME" "$USER_NAME"
    echo "User already exists: $USER_NAME (ensured group membership)"
fi

# 3. Create the shared project directory
mkdir -p "$PROJECT_DIR"
echo "Project directory ready: $PROJECT_DIR"

# 4. Set ownership and permissions
#    - Owner: root, Group: devteam
#    - rwxrwx---  => owner and group can read/write/execute, others get nothing
#    - setgid bit so new files inherit the group automatically
chown root:"$GROUP_NAME" "$PROJECT_DIR"
chmod 2770 "$PROJECT_DIR"

echo ""
echo "Final permissions:"
ls -ld "$PROJECT_DIR"
echo ""
echo "Setup complete. Members of '$GROUP_NAME' can read/write inside $PROJECT_DIR."
