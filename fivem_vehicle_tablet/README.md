# Vehicle Tablet (F5)

FiveM resource: press **F5** while in a vehicle to open a tablet where you can
tune performance and handling in real time.

## Install
1. Copy the `fivem_vehicle_tablet` folder into your server's `resources` directory.
2. Add `ensure fivem_vehicle_tablet` to `server.cfg`.
3. Restart the server.

## Features
- F5 opens the tablet (configurable in `config.lua` via `Config.OpenKey`).
- Sliders for: max speed (drive force), acceleration (drive inertia),
  grip / handling (traction curve), braking force, suspension stiffness,
  number of gears.
- Apply / Reset buttons (Reset restores the model's original handling).
- Access control: everyone, ACE permission, or admin license list.
- Class whitelist so planes / trains / boats stay untouched.
- Values are validated on both NUI and server side.

## Config
Everything is in `config.lua`: key bind, access mode, allowed vehicle
classes and slider ranges.
