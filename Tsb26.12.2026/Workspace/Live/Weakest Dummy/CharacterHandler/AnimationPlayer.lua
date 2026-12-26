-- ModuleScript: AnimationPlayer
-- Path: Workspace/Live/Weakest Dummy/CharacterHandler/AnimationPlayer

-- Decompiled with Potassium's decompiler.

local u1 = {};
local v2 = {};
local u6 = {
    Looped = true,
    IsPlaying = true,

    Play = function(p3) -- Line: 9, Name: Play
    end,

    Stop = function(p4) -- Line: 11, Name: Stop
    end,

    AdjustSpeed = function(p5) -- Line: 13, Name: AdjustSpeed
    end
};

function v2.playAnimation(p7, p8, p9, p10) -- Line: 16
    -- upvalues: u6 (copy), u1 (copy)
    if not (p7 and p7.Parent) then
        return u6;
    end;

    if p7.Parent:FindFirstChild("Ragdoll") and p8 ~= 14840458512 then
        return u6;
    end;

    if rawget(u1, p8) then
        return u1[p8];
    end;

    if not p8 then
        return;
    end;

    if p10 then
        return;
    end;

    local v11;

    if typeof(p8) == "string" then
        local v12 = string.gsub(p8, "rbxassetid://", ""):gsub("[^%-%d]", "");
        v11 = tonumber(v12);
    else
        v11 = p8;
    end;

    local Animation = Instance.new("Animation");

    if typeof(v11) == "string" then
        Animation.AnimationId = v11;
    elseif typeof(v11) == "number" then
        Animation.AnimationId = "rbxassetid://" .. v11;
    elseif typeof(v11) == "Instance" then
        Animation.AnimationId = game:GetService("KeyframeSequenceProvider"):RegisterKeyframeSequence(v11);
    end;

    local Animator = p7:WaitForChild("Animator", 2);

    if Animator and Animator.Parent then
        local v13 = Animator:LoadAnimation(Animation);
        u1[p8] = v13;
        v13:AdjustWeight(0.001);

        return v13;
    end;
end;

function v2.GetStorage(p14) -- Line: 59
    -- upvalues: u1 (copy)
    return u1;
end;

return v2;