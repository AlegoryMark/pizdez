-- ModuleScript: MoonBezier
-- Path: ReplicatedStorage/Resources/LegacyReplication/MoonBezier

-- Decompiled with Potassium's decompiler.

local v1 = {};
v1.__index = v1;
local BezierCurve = require(script:WaitForChild("BezierCurve"));
local Utility = require(script:WaitForChild("Utility"));

function v1.Setup(p2, p3, u4, p5, p6, p7) -- Line: 7
    -- upvalues: Utility (copy), BezierCurve (copy)
    local u8 = {
        Min = {
            X = 5,
            Y = 5,
            Z = 5
        },
        Max = {
            X = 10,
            Y = 10,
            Z = 10
        }
    };
    local u9 = {
        LookAt = true,
        Duration = u4,
        EasingStyle = p5,
        EasingDirection = p6
    };

    local function createBezier(p10: userdata, p11: userdata) -- Line: 29
        -- upvalues: u8 (copy), Utility (ref), BezierCurve (ref), u9 (copy), u4 (copy)
        local Position = p11.Position;
        local Position2 = p10.Position;
        local Min = u8.Min;
        local Max = u8.Max;
        local v12 = Utility.GetRandomNumber(Min.X, Max.X, true) * Utility.GetRandomSign();
        local v13 = Utility.GetRandomNumber(Min.Y, Max.Y, true) * Utility.GetRandomSign();
        local v14 = Utility.GetRandomNumber(Min.Z, Max.Z, true) * Utility.GetRandomSign();
        local RandomNumber = Utility.GetRandomNumber(1, 2, true);
        local CFrame_Angles_ret = CFrame.Angles(CFrame.lookAt(p11.Position, Position2):ToEulerAnglesXYZ());
        local v15 = CFrame.new(Position:Lerp(Position2, RandomNumber)) * CFrame_Angles_ret * CFrame.new(v12, v13, v14);
        BezierCurve.Play(p11, { Position, v15.Position, Position2 }, false, u9);
        p11.Transparency = 1;
        Utility.DelayDestruction(u4 + 1, p11);
    end;

    for i = 1, p3 do
        local v16 = script:WaitForChild("Trail"):Clone();
        local Position = p2.Position;
        local math_random_ret = math.random(-p7, p7);
        local math_random_ret2 = math.random(-p7, p7);
        v16.Position = Position + Vector3.new(math_random_ret, math_random_ret2, math.random(-p7, p7));
        v16.Parent = workspace.Thrown;
        createBezier(p2, v16);
        task.wait(0.03);
        local _ = i;
    end;
end;

return v1;