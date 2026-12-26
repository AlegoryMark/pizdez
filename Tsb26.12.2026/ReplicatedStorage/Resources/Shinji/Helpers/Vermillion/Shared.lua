-- ModuleScript: Shared
-- Path: ReplicatedStorage/Resources/Shinji/Helpers/Vermillion/Shared

-- Decompiled with Potassium's decompiler.

local MathUtils = require(script:WaitForChild("MathUtils"));
local TimeUtils = require(script:WaitForChild("TimeUtils"));
local MoveBatch = require(script:WaitForChild("MoveBatch"));
local InstanceUtils = require(script:WaitForChild("InstanceUtils"));

return table.freeze({
    MathUtils = MathUtils,
    TimeUtils = TimeUtils,
    MoveBatch = MoveBatch,
    NewStopwatch = TimeUtils.Stopwatch,
    NewSpring = MathUtils.Spring,
    InstanceUtils = InstanceUtils
});