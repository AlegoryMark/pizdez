-- ModuleScript: Beziers
-- Path: ReplicatedStorage/Resources/Shinji/Helpers/Vermillion/Beziers

-- Decompiled with Potassium's decompiler.

local BezierUtils = require(script:WaitForChild("BezierUtils"));
local ChargeBezier = require(script:WaitForChild("ChargeBezier"));
local ExplosionBezier = require(script:WaitForChild("ExplosionBezier"));
local ChargeSpiralBezier = require(script:WaitForChild("ChargeSpiralBezier"));
local OutwardBezier = require(script:WaitForChild("OutwardBezier"));
local InwardBezier = require(script:WaitForChild("InwardBezier"));

return table.freeze({
    ChargeBezier = ChargeBezier,
    ExplosionBezier = ExplosionBezier,
    ChargeSpiralBezier = ChargeSpiralBezier,
    OutwardBezier = OutwardBezier,
    InwardBezier = InwardBezier,
    BezierUtils = BezierUtils
});