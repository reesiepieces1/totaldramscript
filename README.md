# Developer Teleport Script

A server-side Roblox Studio script for quickly teleporting authorized developers to marker locations in their own experience.

## Setup

1. Put `DevTeleport.server.lua` in `ServerScriptService`.
2. In `Workspace`, create a folder named `TeleportTargets`.
3. Add a `Part` or `Model` inside the folder for each destination, named exactly:
   - `Statue`
   - `Bags`
   - `ChallengeEnd`
4. Move each marker to the location where you want to arrive. For a Part marker, anchoring it and setting `Transparency` to `1` and `CanCollide` to `false` keeps it out of the way.
5. In chat, use `!tp statue`, `!tp bags`, or `!tp challenge-end`.

The creator of a user-owned experience is authorized automatically. For a group-owned experience, add each developer's Roblox user ID to `ADMIN_USER_IDS` in the script. Other players cannot use the teleport commands.
