-- ModuleScript: ExplosionBezier
-- Path: ReplicatedStorage/Resources/Shinji/Helpers/Vermillion/Beziers/ExplosionBezier

-- Decompiled with Potassium's decompiler.

local MathUtils = require(script.Parent.Parent:WaitForChild("Shared")).MathUtils;
local Random = MathUtils.Random;
local BezierUtils = require(script.Parent:WaitForChild("BezierUtils"));
local u16 = {
    Play = function(p1) -- Line: 10, Name: Play
        -- upvalues: BezierUtils (copy), MathUtils (copy), Random (copy)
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

        local Position = v2.Position;
        local v4 = BezierUtils.Num(p1.Amount, 12) + 0.5;
        local math_floor_ret = math.floor(v4);
        local math_max_ret = math.max(1, math_floor_ret);
        local v5 = p1.Direction ~= nil;
        local v6 = BezierUtils.ResolvePosition(p1.Target);
        local v7 = not v5 and Vector3.new(0, 1, 0) or BezierUtils.ResolveDirection(p1.Direction, v2, v6);
        local PartColor = p1.PartColor;
        local PartMaterial = p1.PartMaterial;
        local v8 = {};

        for i = 1, math_max_ret do
            local v9 = BezierUtils.Num(p1.Distance, 20);
            local v10 = BezierUtils.Num(p1.Height, 6);
            local v11 = BezierUtils.Num(p1.CurveStrength, 0);
            local v12 = BezierUtils.Num(p1.Spread, 75);
            local v13;

            if v5 then
                v13 = BezierUtils.RandomConeDir(v7, v12);
            else
                v13 = (MathUtils.RandomUnit() + Vector3.new(0, 0.35, 0)).Unit;
            end;

            local v14 = Position + v13 * (v9 * (0.7 + Random:NextNumber() * 0.6));
            local v15 = BezierUtils.ClonePart(p1.Part);

            if PartColor then
                v15.Color = PartColor;
            end;

            if PartMaterial then
                v15.Material = PartMaterial;
            end;

            v8[i] = {
                Object = v15,
                Path = BezierUtils.ArcPath(Position, v14, v10, v11)
            };
            local _ = i;
        end;

        return BezierUtils.Run(v8, p1, BezierUtils.Tracker(p1, v2, v2));
    end
};

function u16.Enable(p17: any, p18: number?, p19: number?) -- Line: 55
    -- upvalues: BezierUtils (copy), u16 (copy)
    return BezierUtils.Enable(u16.Play, p17, p18, p19);
end;

function u16.Disable(p20) -- Line: 59
    if p20 and p20.Disable then
        p20:Destroy();
    end;
end;

return u16;