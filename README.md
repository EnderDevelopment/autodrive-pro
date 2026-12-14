# Vehicle Tablet (F5) - FiveM Vehicle Tuning Mod

Vehicle Tablet is a FiveM mod (standalone resource) that lets players open an in-game tablet with the F5 key while sitting in a vehicle and tune its performance and handling in real time. Through an NUI tablet interface you can adjust max speed (drive force), acceleration (drive inertia), grip and handling (traction curve), braking force, suspension stiffness and the number of gears, all via sliders, with Apply and Reset buttons that instantly change how the vehicle drives. Access control, allowed vehicle classes and all slider ranges are configurable in a single config file.

## Install

1. Copy the `fivem_vehicle_tablet` folder into your server's `resources` directory.
2. Add the following line to your `server.cfg`:

```
ensure fivem_vehicle_tablet
```

3. Restart the server. The resource requires Lua 5.4 (enabled by default in `fxmanifest.lua`).

## Use

1. Join the server and enter a vehicle (or try to enter one).
2. Press **F5** to open the tablet. If access mode is set to `ace` or `admins`, the server first checks whether you are allowed to use it.
3. Adjust the sliders for max speed, acceleration, grip, braking force, suspension stiffness and gear count. Each slider only accepts values within its configured minimum and maximum.
4. Click **Apply** to send the values to the server; after validation they are applied to the vehicle's handling. Click **Reset** to restore the vehicle model's original handling values.
5. Close the tablet with the X button, the Escape key, or by pressing F5 again.

### Configuration

Everything is configured in `config.lua`:

- `Config.OpenKey` - the key that opens the tablet (default `F5`).
- `Config.AccessMode` - `everyone`, `ace` (with `Config.AcePermission`, e.g. `add_ace identifier.fivem:xxxxx vehicletablet.use allow`) or `admins` (a list of license identifiers in `Config.Admins`).
- `Config.AllowedClasses` - vehicle classes that may be tuned. Jets, planes and trains are excluded on purpose.
- `Config.Options` - the sliders shown in the tablet: key, label, handling flag, minimum, maximum, step and default value.

All values are validated both in the NUI layer and on the server side before being applied, and invalid payloads are dropped. When the resource stops, NUI focus is released automatically.

---

More Minecraft mod projects by EnderDevelopment: https://github.com/EnderDevelopment

Project page: https://dash.enderdevelopment.com/community/2593eaa0-62c4-4b6d-901a-cc5dd70cbd70?utm_source=github&utm_medium=readme&utm_campaign=auto_publish&utm_content=2593eaa0-62c4-4b6d-901a-cc5dd70cbd70
