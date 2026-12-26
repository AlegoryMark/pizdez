-- ModuleScript: Line
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/LightningEmote/Line

-- Decompiled with Potassium's decompiler.

local Debris = game:GetService("Debris");
local TweenService = game:GetService("TweenService");

local function scheduleDestroy(u1) -- Line: 4
    task.delay(15, function() -- Line: 5
        -- upvalues: u1 (copy)
        if u1 and u1.Parent then
            u1:Destroy();
        end;
    end);
end;

local script_Template = script.Template;
local u2 = {
    Length = { 2, 15 },
    CurveSize = { 25, 9 },
    Duration = { 0.3, 1 },
    Dealy = { 0, 0.5 }
};
local math_rad = math.rad;
local Random_new_ret = Random.new();

function create_part(u3)
    -- upvalues: Random_new_ret (copy), u2 (copy), script_Template (copy), math_rad (copy), TweenService (copy), Debris (copy)
    task.delay(Random_new_ret:NextNumber(u2.Dealy[1], u2.Dealy[2]), function() -- Line: 39
        -- upvalues: script_Template (ref), u3 (copy), Random_new_ret (ref), math_rad (ref), u2 (ref), TweenService (ref), Debris (ref)
        local u4 = script_Template:Clone();
        task.delay(15, function() -- Line: 5
            -- upvalues: u4 (copy)
            if u4 and u4.Parent then
                u4:Destroy();
            end;
        end);
        game.Debris:AddItem(u4, 4);
        u4.Parent = workspace.Thrown;
        u4.Anchored = true;
        u4.CFrame = u3 * CFrame.Angles(math_rad((Random_new_ret:NextNumber(-360, 360))), math_rad((Random_new_ret:NextNumber(-360, 360))), (math_rad((Random_new_ret:NextNumber(-360, 360)))));
        local Att2 = u4.Att2;
        local Beam = u4.Beam;
        local Width0 = Beam.Width0;
        local Width1 = Beam.Width1;
        local u5 = Random_new_ret:NextNumber(u2.Duration[1], u2.Duration[2]);
        local v6 = Random_new_ret:NextInteger(u2.CurveSize[1], u2.CurveSize[2]);
        Beam.CurveSize0 = v6;
        Beam.CurveSize1 = v6;
        TweenService:Create(u4, TweenInfo.new(u5), {
            CFrame = u4.CFrame * CFrame.Angles(0, 2.9670597283903604, 0)
        }):Play();
        TweenService:Create(Att2, TweenInfo.new(u5), {
            CFrame = CFrame.new(Random_new_ret:NextNumber(u2.Length[1], u2.Length[2]), 0, 0) * CFrame.Angles(0, 1.5707963267948966, 0)
        }):Play();
        TweenService:Create(Beam, TweenInfo.new(u5), {
            CurveSize0 = v6,
            CurveSize1 = v6
        }):Play();
        Beam.Width0 = 0;
        Beam.Width1 = 0;
        TweenService:Create(Beam, TweenInfo.new(u5 / 2), {
            Width0 = Width0,
            Width1 = Width1
        }):Play();
        task.delay(u5 / 2, function() -- Line: 78
            -- upvalues: TweenService (ref), Beam (copy), u5 (copy)
            TweenService:Create(Beam, TweenInfo.new(u5 / 2), {
                Width0 = 0,
                Width1 = 0
            }):Play();
        end);
        Debris:AddItem(u4, u5);
    end);
end;

return function(p7: number, p8: any) -- Line: 90
    for i = 1, p7 do
        create_part(p8);
        local _ = i;
    end;
end;