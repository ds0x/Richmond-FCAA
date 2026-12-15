#!/bin/sh
# Sets the "Hello" key to true (boolean) in
# /Library/Preferences/com.fleetdm.class.info.plist.
# Creates the plist if it doesn't exist and leaves any other keys untouched.
# Safe to run repeatedly. Runs as root through Fleet.

PLIST="/Library/Preferences/com.fleetdm.class.info.plist"
KEY="Hello"

# `defaults` takes the path without the .plist extension.
if ! /usr/bin/defaults write "${PLIST%.plist}" "$KEY" -bool true; then
  echo "ERROR: could not write $KEY to $PLIST"
  exit 1
fi

# Keep it readable by all users, like other files in /Library/Preferences.
/bin/chmod 644 "$PLIST"
/usr/sbin/chown root:wheel "$PLIST"

# Confirm the value actually landed as boolean true.
VALUE=$(/usr/libexec/PlistBuddy -c "Print :$KEY" "$PLIST" 2>/dev/null)
if [ "$VALUE" = "true" ]; then
  echo "OK: $KEY is true in $PLIST"
  exit 0
fi

echo "ERROR: $KEY in $PLIST is '$VALUE', expected true"
exit 1
