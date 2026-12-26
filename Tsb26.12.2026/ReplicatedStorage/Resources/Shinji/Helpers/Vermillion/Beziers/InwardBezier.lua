-- ModuleScript: InwardBezier
-- Path: ReplicatedStorage/Resources/Shinji/Helpers/Vermillion/Beziers/InwardBezier

-- Decompiled with Potassium's decompiler.

local _ = require(script.Parent.Parent:WaitForChild("Shared")).MathUtils.Random;
local BezierUtils = require(script.Parent:WaitForChild("BezierUtils"));
local u13 = {
    Play = function(p1) -- Line: 12, Name: Play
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
        local v5 = BezierUtils.Num(p1.Amount, 10) + 0.5;
        local math_floor_ret = math.floor(v5);
        local math_max_ret = math.max(1, math_floor_ret);
        local RightVector = v4.RightVector;
        local LookVector = v4.LookVector;
        local UpVector = v4.UpVector;
        local PartColor = p1.PartColor;
        local PartMaterial = p1.PartMaterial;
        local v6 = {};

        for i = 1, math_max_ret do
            local v7 = BezierUtils.Num(p1.Distance, 18);
            local v8 = BezierUtils.Num(p1.Height, 0);
            local v9 = BezierUtils.Num(p1.CurveStrength, 0);
            local v10 = (i - 1) / math_max_ret * 3.141592653589793 * 2;
            local v11 = Position + (RightVector * math.cos(v10) + LookVector * math.sin(v10)).Unit * v7 + UpVector * v8;
            local v12 = BezierUtils.ClonePart(p1.Part);

            if PartColor then
                v12.Color = PartColor;
            end;

            if PartMaterial then
                v12.Material = PartMaterial;
            end;

            v6[i] = {
                Object = v12,
                Path = BezierUtils.ArcPath(v11, Position, 0, v9, UpVector)
            };
            local _ = i;
        end;

        return BezierUtils.Run(v6, p1, BezierUtils.Tracker(p1, v2, v4));
    end
};

function u13.Enable(p14: any, p15: number?, p16: number?) -- Line: 53
    -- upvalues: BezierUtils (copy), u13 (copy)
    return BezierUtils.Enable(u13.Play, p14, p15, p16);
end;

function u13.Disable(p17) -- Line: 57
    if p17 and p17.Destroy then
        p17:Destroy();
    end;
end;

return u13;