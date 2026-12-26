-- ModuleScript: ChargeSpiralBezier
-- Path: ReplicatedStorage/Resources/Shinji/Helpers/Vermillion/Beziers/ChargeSpiralBezier

-- Decompiled with Potassium's decompiler.

local _ = require(script.Parent.Parent:WaitForChild("Shared")).MathUtils.Random;
local BezierUtils = require(script.Parent:WaitForChild("BezierUtils"));
local u15 = {
    Play = function(p1) -- Line: 10, Name: Play
        -- upvalues: BezierUtils (copy)
        if not p1.Part then
            return BezierUtils.DeadHandle;
        end;

        local v2 = BezierUtils.ResolveCFrame(p1.Origin);
        local Raycast = p1.Raycast;

        if Raycast then
            local v3 = workspace:Raycast(v2.Position, Raycast.Direction, Raycast.Params);

            if v3 then
                v2 = CFrame.new(v3.Position) * v2.Rotation;
            end;
        end;

        local v4 = BezierUtils.ResolveBasis(p1, v2, BezierUtils.ResolvePosition(p1.Target));
        local Position = v4.Position;
        local v5 = BezierUtils.Num(p1.Amount, 6) + 0.5;
        local math_floor_ret = math.floor(v5);
        local math_max_ret = math.max(1, math_floor_ret);
        local PartColor = p1.PartColor;
        local PartMaterial = p1.PartMaterial;
        local v6 = BezierUtils.Num(p1.StartAngle, 0);
        local math_rad_ret = math.rad(v6);
        local v7 = {};

        for i = 1, math_max_ret do
            local v8 = BezierUtils.Num(p1.Distance, 12);
            local v9 = BezierUtils.Num(p1.EndRadius, 0);
            local v10 = BezierUtils.Num(p1.StartHeight, 0);
            local v11 = BezierUtils.Num(p1.Height, 8);
            local v12 = BezierUtils.Num(p1.Turns, 2);
            local v13 = BezierUtils.Num(p1.AngleJitter, 0);
            local math_rad_ret2 = math.rad(v13);
            local v14 = BezierUtils.ClonePart(p1.Part);

            if PartColor then
                v14.Color = PartColor;
            end;

            if PartMaterial then
                v14.Material = PartMaterial;
            end;

            v7[i] = {
                Object = v14,
                Path = BezierUtils.SpiralPath(Position, v8, v9, v10, v11, v12, math_rad_ret + (i - 1) / math_max_ret * 3.141592653589793 * 2 + math_rad_ret2, v4)
            };
            local _ = i;
        end;

        return BezierUtils.Run(v7, p1, BezierUtils.Tracker(p1, v2, v4));
    end
};

function u15.Enable(p16: any, p17: number?, p18: number?) -- Line: 54
    -- upvalues: BezierUtils (copy), u15 (copy)
    return BezierUtils.Enable(u15.Play, p16, p17, p18);
end;

function u15.Disable(p19) -- Line: 58
    if p19 and p19.Destroy then
        p19:Destroy();
    end;
end;

return u15;