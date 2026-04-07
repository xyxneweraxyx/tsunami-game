# Tsunami Survival — Roblox Game

A round-based survival game where players must outlast an incoming tsunami wave. Survivors are rewarded with coins, which can be spent in a shop.

## Gameplay

1. A 10-second lobby countdown starts.
2. Players are teleported to a random map.
3. A tsunami wave sweeps across the map — any player it touches dies instantly.
4. Players who survive are teleported back to the lobby and earn **+10 Coins** and **+1 Survival**.
5. The cycle repeats.

The shop (toggled by a button) sells a **Gravity Coil** for 20 coins.

## Architecture

```
ServerScriptService/
  leaderstats.server.lua   — Creates Coins and Survivals leaderboard values on join
  main sys.server.lua      — Core game loop: map cloning, wave tween, round reset

StarterGui/ScreenGui/
  TextLabel/LocalScript    — Countdown timer UI + teleport logic on round events
  TextButton/shopOpen      — Toggles the shop frame visibility
  Frame/TextButton/buyButton — Gravity Coil purchase (deducts coins, gives tool)

ReplicatedStorage/
  startTimer  (RemoteEvent) — Server → client: signals round start
  tpBack      (RemoteEvent) — Server → client: signals round end / tp back
```

## Author

EPITECH / Roblox project, 2025