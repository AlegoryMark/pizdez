-- ModuleScript: ChargeBezier
-- Path: ReplicatedStorage/Resources/Shinji/Helpers/Vermillion/Beziers/ChargeBezier

-- Decompiled with Potassium's decompiler.

local Random = require(script.Parent.Parent:WaitForChild("Shared")).MathUtils.Random;
local BezierUtils = require(script.Parent:WaitForChild("BezierUtils"));
local u15 = {
    Play = function(p1) -- Line: 12, Name: Play
        -- upvalues: BezierUtils (copy), Random (copy)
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
        local UpVector = v4.UpVector;
        local v6 = -v4.LookVector;
        local PartColor = p1.PartColor;
        local PartMaterial = p1.PartMaterial;
        local v7 = {};

        for i = 1, math_max_ret do
            local v8 = BezierUtils.Num(p1.Distance, 14);
            local v9 = BezierUtils.Num(p1.Height, 4);
            local v10 = BezierUtils.Num(p1.CurveStrength, 3);
            local v11 = (i - 1) / math_max_ret * 3.141592653589793 * 2 + (Random:NextNumber() - 0.5) * 0.3;
            local v12 = Position + (RightVector * math.cos(v11) + v6 * math.sin(v11)) * v8 + UpVector * v9;
            local v13;

            if p1.Highlight == nil and (p1.StartScale == nil and (p1.EndScale == nil and PartColor == nil)) then
                v13 = PartMaterial == nil;
            else
                v13 = false;
            end;

            local v14 = BezierUtils.ClonePart(p1.Part, v13);

            if PartColor then
                v14.Color = PartColor;
            end;

            if PartMaterial then
                v14.Material = PartMaterial;
            end;

            v7[i] = {
                Object = v14,
                Path = BezierUtils.ArcPath(v12, Position, v9 * 0.5, v10, UpVector)
            };
            local _ = i;
        end;

        return BezierUtils.Run(v7, p1, BezierUtils.Tracker(p1, v2, v4));
    end
};

function u15.Enable(p16: any, p17: number?, p18: number?) -- Line: 53
    -- upvalues: BezierUtils (copy), u15 (copy)
    return BezierUtils.Enable(u15.Play, p16, p17, p18);
end;

function u15.Disable(p19) -- Line: 57
    if p19 and p19.Destroy then
        p19:Destroy();
    end;
end;

return u15;