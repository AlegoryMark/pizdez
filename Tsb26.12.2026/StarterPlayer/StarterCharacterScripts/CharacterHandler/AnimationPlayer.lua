-- ModuleScript: AnimationPlayer
-- Path: StarterPlayer/StarterCharacterScripts/CharacterHandler/AnimationPlayer

-- Decompiled with Potassium's decompiler.

local u1 = {};
local u2 = {};
local u3 = {};
local u4 = {};
local u5 = {};
local u6 = {};
local u7 = {
    [85166661837727] = {
        Looped = false,
        Priority = Enum.AnimationPriority.Action4
    },
    [72881682195727] = {
        Looped = false,
        Priority = Enum.AnimationPriority.Action3
    },
    [119200907942880] = {
        Looped = false,
        Priority = Enum.AnimationPriority.Action3
    },
    [71400733435974] = {
        Looped = false,
        Priority = Enum.AnimationPriority.Action4
    },
    [111106456938213] = {
        Looped = false,
        Priority = Enum.AnimationPriority.Action4
    },
    [86157437083204] = {
        Looped = false,
        Priority = Enum.AnimationPriority.Action4
    },
    [133068393244196] = {
        Looped = false,
        Priority = Enum.AnimationPriority.Action
    },
    [108540171116585] = {
        Looped = false,
        Priority = Enum.AnimationPriority.Action4
    },
    [97376427568762] = {
        Looped = false,
        Priority = Enum.AnimationPriority.Action4
    },
    [95593292947426] = {
        Looped = false,
        Priority = Enum.AnimationPriority.Action4
    },
    [133153701552920] = {
        Looped = false,
        Priority = Enum.AnimationPriority.Action4
    },
    [120495253991846] = {
        Looped = false,
        Priority = Enum.AnimationPriority.Action4
    },
    [80479722047642] = {
        Looped = false
    },
    [136432357670037] = {
        Looped = false
    },
    [98093529031758] = {
        Looped = false
    },
    [132749700521148] = {
        Looped = false,
        Priority = Enum.AnimationPriority.Action4
    },
    [73164438751875] = {
        Looped = false,
        Priority = Enum.AnimationPriority.Action4
    },
    [121434691577715] = {
        Looped = false
    },
    [102363056607622] = {
        Looped = false
    },
    [123296069589003] = {
        Looped = false
    },
    [134784174843500] = {
        Looped = false
    },
    [109396157070251] = {
        Looped = false
    },
    [127088933881496] = {
        Looped = false
    },
    [73536157885878] = {
        Looped = false,
        Priority = Enum.AnimationPriority.Action4
    },
    [107470574646661] = {
        Looped = false,
        Priority = Enum.AnimationPriority.Action4
    },
    [128263166320457] = {
        Looped = false,
        Priority = Enum.AnimationPriority.Action4
    },
    [84567735972914] = {
        Looped = false,
        Priority = Enum.AnimationPriority.Action2
    },
    [78471512268273] = {
        Looped = false,
        Priority = Enum.AnimationPriority.Action2
    },
    [125686360016567] = {
        Looped = false,
        Priority = Enum.AnimationPriority.Action3
    }
};
u6.mechanims = u7;
local u11 = {
    Looped = true,
    IsPlaying = true,
    Stopped = {},

    Play = function(p8) -- Line: 143, Name: Play
    end,

    Stop = function(p9) -- Line: 145, Name: Stop
    end,

    AdjustSpeed = function(p10) -- Line: 147, Name: AdjustSpeed
    end
};

function u11.Stopped.Connect(p12, p13) -- Line: 149
    p13();
end;

local function getAnimationNumber(p14) -- Line: 153
    if typeof(p14) == "number" then
        return p14;
    end;

    if typeof(p14) == "string" then
        if string.find(p14, "rbxassetid") then
            p14 = string.gsub(p14, "rbxassetid://", ""):gsub("[^%-%d]", "");
        end;

        return tonumber(p14);
    end;
end;

local function getMechSettings(p15) -- Line: 166
    -- upvalues: getAnimationNumber (copy), u7 (copy)
    local v16 = getAnimationNumber(p15);

    if v16 then
        local v17 = u7[v16] or u7[tostring(v16)];

        return v17 == true and {} or v17, v16;
    end;
end;

local function makeAnimation(p18) -- Line: 181
    if typeof(p18) == "string" and string.find(p18, "rbxassetid") then
        local v19 = string.gsub(p18, "rbxassetid://", ""):gsub("[^%-%d]", "");
        p18 = tonumber(v19);
    end;

    local Animation = Instance.new("Animation");

    if typeof(p18) == "string" then
        Animation.AnimationId = p18;

        return Animation;
    end;

    if typeof(p18) == "number" then
        Animation.AnimationId = "rbxassetid://" .. p18;

        return Animation;
    end;

    if typeof(p18) == "Instance" and game:GetService("RunService"):IsStudio() then
        Animation.AnimationId = game:GetService("KeyframeSequenceProvider"):RegisterKeyframeSequence(p18);
    end;

    return Animation;
end;

function u6.playRigAnimation(p20, p21, p22, p23, p24) -- Line: 204
    -- upvalues: getAnimationNumber (copy), u7 (copy), u11 (copy), u4 (copy), u5 (copy), makeAnimation (copy)
    local v25 = getAnimationNumber(p21);
    local v26;

    if v25 then
        local v27 = u7[v25] or u7[tostring(v25)];
        v26 = v27 == true and {} or v27;
    else
        v26 = nil;
        v25 = nil;
    end;

    if not v26 then
        return u11;
    end;

    if not (p20 and p20.Parent) then
        return u11;
    end;

    if p20.Parent:FindFirstChild("Ragdoll") and (p21 ~= 14840458512 and not p24) then
        return u11;
    end;

    if not p21 then
        return;
    end;

    if not p23 then
        local Parent = p20.Parent;

        if not Parent:GetAttribute("InMech") then
            return u11;
        end;

        local Mech = Parent:FindFirstChild("Mech");

        if Mech then
            Mech = Mech:FindFirstChildOfClass("AnimationController");
        end;

        if not Mech then
            return u11;
        end;

        local v28 = "mech:" .. tostring(v25 or p21);
        local v29 = rawget(u4, v28);

        if v29 then
            local v30 = u5[v28];

            if v30 and (v30 == Mech or v30.Parent == Mech) then
                return v29;
            end;

            u4[v28] = nil;
            u5[v28] = nil;
        end;

        local v31 = Mech:FindFirstChildOfClass("Animator");

        if not v31 then
            v31 = Instance.new("Animator");
            v31.Parent = Mech;
        end;

        local v32 = v31:LoadAnimation((makeAnimation(p21)));
        u4[v28] = v32;
        u5[v28] = Mech;

        if type(v26) == "table" then
            v32.Looped = false;

            if v26.Priority then
                v32.Priority = v26.Priority;
            end;
        end;

        v32:AdjustWeight(0.001);

        return v32;
    end;
end;

function u6.playAnimation(u33, p34, p35, p36, p37) -- Line: 264
    -- upvalues: getAnimationNumber (copy), u7 (copy), u6 (copy), u11 (copy), u1 (copy), u3 (copy), u2 (copy)
    local v38 = getAnimationNumber(p34);
    local v39;

    if v38 then
        local v40 = u7[v38] or u7[tostring(v38)];
        v39 = v40 == true and {} or v40;
    else
        v39 = nil;
    end;

    if v39 then
        return u6.playRigAnimation(u33, p34, p35, p36, p37);
    end;

    if not (u33 and u33.Parent) then
        return u11;
    end;

    if u33.Parent:FindFirstChild("Ragdoll") and (p34 ~= 14840458512 and not p37) then
        return u11;
    end;

    if rawget(u1, p34) then
        return u1[p34];
    end;

    if not p34 then
        return;
    end;

    if p36 then
        return;
    end;

    if not (u3[u33] or u33.Parent:GetAttribute("ClonedChar")) then
        u3[u33] = true;
        u33.AncestryChanged:Connect(function() -- Line: 286
            -- upvalues: u33 (copy), u3 (ref), u2 (ref), u1 (ref)
            task.delay(1, function() -- Line: 287
                -- upvalues: u33 (ref), u3 (ref), u2 (ref), u1 (ref)
                if u33:IsDescendantOf(game) then
                    return;
                end;

                u3[u33] = nil;

                for i, v in pairs(u2) do
                    if v == u33 then
                        u1[i] = nil;
                        u2[i] = nil;
                    end;
                end;
            end);
        end);
    end;

    local v41;

    if typeof(p34) == "string" and string.find(p34, "rbxassetid") then
        local v42 = string.gsub(p34, "rbxassetid://", ""):gsub("[^%-%d]", "");
        v41 = tonumber(v42);
    else
        v41 = p34;
    end;

    local Animation = Instance.new("Animation");

    if typeof(v41) == "string" then
        Animation.AnimationId = v41;
    elseif typeof(v41) == "number" then
        Animation.AnimationId = "rbxassetid://" .. v41;
    elseif typeof(v41) == "Instance" and game:GetService("RunService"):IsStudio() then
        Animation.AnimationId = game:GetService("KeyframeSequenceProvider"):RegisterKeyframeSequence(v41);
    end;

    local v43 = u33:FindFirstChild("Animator") or u33:WaitForChild("Animator", 2);

    if v43 and v43.Parent then
        local v44 = v43:LoadAnimation(Animation);
        u1[p34] = v44;
        u2[p34] = u33;
        v44:AdjustWeight(0.001);

        return v44;
    end;
end;

function u6.GetStorage(p45) -- Line: 333
    -- upvalues: u1 (copy)
    return u1;
end;

return u6;