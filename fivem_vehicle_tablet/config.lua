Config = {}

-- Key that opens the tablet (F5 by default).
-- Any valid control id works, see https://docs.fivem.net/docs/game-references/controls/
Config.OpenKey = 'F5'

-- Who can use the tablet:
--   'everyone' = all players
--   'ace'      = players with the ace permission below (add_ace identifier.fivem:xxxxx vehicletablet.use allow)
--   'admins'   = server console defined list of Rockstar license identifiers
Config.AccessMode = 'everyone'

-- Used when Config.AccessMode = 'ace'
Config.AcePermission = 'vehicletablet.use'

-- Used when Config.AccessMode = 'admins'
Config.Admins = {
    -- 'license:xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx',
}

-- Only these vehicle classes can be tuned (class ids from GTA).
-- Class 15 = jets, 16 = planes, 21 = trains are excluded on purpose.
Config.AllowedClasses = { 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 17, 18, 19, 20 }

-- Sliders shown in the tablet: label, handling flag, minimum, maximum, default
Config.Options = {
    { key = 'maxspeed',    label = 'Max speed (km/h)',    flag = 'fInitialDriveForce',    min = 0.2,  max = 8.0,  step = 0.05, default = 1.0,  isForce = true },
    { key = 'accel',       label = 'Acceleration',        flag = 'fDriveInertia',         min = 0.2,  max = 4.0,  step = 0.05, default = 1.0 },
    { key = 'grip',        label = 'Grip / Handling',     flag = 'fTractionCurveMax',     min = 0.5,  max = 4.0,  step = 0.05, default = 1.0 },
    { key = 'brake',       label = 'Braking force',       flag = 'fBrakeForce',           min = 0.2,  max = 4.0,  step = 0.05, default = 1.0 },
    { key = 'deform',      label = 'Suspension stiffness',flag = 'fSuspensionForce',      min = 0.5,  max = 4.0,  step = 0.05, default = 1.0 },
    { key = 'gearcount',   label = 'Gears',               flag = 'nInitialDriveGears',    min = 1,    max = 8,    step = 1,    default = nil, isInt = true },
}

-- If true, tuning only affects the current vehicle. If false it affects the model globally (all vehicles of that model).
Config.PerVehicleOnly = true
