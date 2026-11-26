# Samsung Galaxy S22 Ultra: Enable Multi-User

![Platform](https://img.shields.io/badge/Platform-Android%2016-green?style=for-the-badge&logo=android)
![Device](https://img.shields.io/badge/Device-Galaxy%20S22%20Ultra-blue?style=for-the-badge)
![Root](https://img.shields.io/badge/Root-KernelSU-orange?style=for-the-badge)
![Version](https://img.shields.io/badge/Version-1.0.1-purple?style=for-the-badge)

A KernelSU module that turns on Android multi-user on Samsung firmware that limits phones to a single user. It sets two system properties at boot and changes nothing else.

## What it does

- Allows up to 4 users
- Shows the multi-user interface
- Sets the properties without touching `/system` or `framework.jar`
- Leaves existing users alone

## Tested on

| Component | Version |
|---|---|
| Device | Galaxy S22 Ultra (SM-S908E, b0q) |
| Android / One UI | 16 / 8 |
| KernelSU | 3.3.0 |
| Zygisk | Vector v2.2 |

I haven't tested other devices or firmware. It may work on other Samsung builds that read the same properties, but that's a guess.

## Requirements

- KernelSU, working
- A working `resetprop` binary

## How it works

Samsung's multi-user helper reads two properties: `fw.max_users` and `fw.show_multiuserui`. The module sets them with:

    resetprop -n fw.max_users 4
    resetprop -n fw.show_multiuserui true

It runs again at late-start boot in case the first pass gets overwritten.

## Install

1. Download `multiuser_enable_ksu_v1.0.1.zip`.
2. In KernelSU Manager, go to Modules > Install from storage.
3. Pick the ZIP. If an older version is installed, this updates it.
4. Check that "Multi-User Enablement" shows up in the module list.

> **Warning:** If you only have temporary root, make sure you can restore it after a full reboot before you test. The module can't run without KernelSU.

## Verify

From a root shell:

    getprop fw.max_users
    getprop fw.show_multiuserui
    pm get-max-users
    pm list users

Expected:

    4
    true
    Maximum supported users: 4

Your existing users should still be listed.

## Create a secondary user

    pm create-user --user-type android.os.usertype.full.SECONDARY Decoy
    pm list users

Then switch with the normal user switcher.

## Disable or uninstall

- **KernelSU Manager:** Modules > Multi-User Enablement > disable or uninstall.
- **Manual disable:** `touch /data/adb/modules/multiuser_enable/disable`
- **Manual removal:** `rm -rf /data/adb/modules/multiuser_enable`

The properties stop being applied from the next boot. Secondary users you already created are not deleted.

## Limitations

This module only enables multi-user. It does not do:

- Decoy PIN recognition
- Lock-screen user switching
- Credential authentication
- Duress PIN handling

Those need a separate lock-screen implementation for One UI.

## Status

- [x] Investigated Samsung's multi-user restriction
- [x] Enabled multi-user
- [x] Created a secondary user
- [x] Built the KernelSU module
- [x] Tested soft reboot
- [ ] Test full reboot with temporary root restored
- [ ] Build decoy PIN switching for One UI

## Safety

The module doesn't wipe data, reset the device, or bypass credentials. Keep a recovery method ready before you change root or boot configuration. Use at your own risk.
