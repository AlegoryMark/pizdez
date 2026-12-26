-- ModuleScript: SonicBurst
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/SonicBurst

-- Decompiled with Potassium's decompiler.

local v1 = {};

local function core() -- Line: 6
    local VFXCore = game.ReplicatedStorage:FindFirstChild("VFXCore");
    local v2 = VFXCore and VFXCore:FindFirstChild("Skills") and VFXCore.Skills:FindFirstChild("Ninja Burst");
    local v3;

    if v2 then
        v3 = VFXCore:FindFirstChild("VFXCorePlayer");
    else
        v3 = v2;
    end;

    return v2, v3;
end;

local function track(p4, p5) -- Line: 13
    if p4 then
        p4 = p4:FindFirstChildOfClass("Humanoid");
    end;

    local os_clock_ret = os.clock();

    while p4 and p4.Parent do
        local v6 = p4:FindFirstChildOfClass("Animator");

        for _, v in ipairs(v6 and v6:GetPlayingAnimationTracks() or {}) do
            if v.Animation and v.Animation.AnimationId == "rbxassetid://99798123383608" then
                return v;
            end;
        end;

        if p5 < os.clock() - os_clock_ret then
            break;
        end;

        task.wait();
    end;

    return nil;
end;

local function cast(u7, u8, u9, p10) -- Line: 31
    -- upvalues: track (copy)
    local VFXCore = game.ReplicatedStorage:FindFirstChild("VFXCore");
    local u11 = VFXCore and VFXCore:FindFirstChild("Skills") and VFXCore.Skills:FindFirstChild("Ninja Burst");
    local u12;

    if u11 then
        u12 = VFXCore:FindFirstChild("VFXCorePlayer");
    else
        u12 = u11;
    end;

    local v13 = track(u7, p10);

    if not (u11 and (u12 and (v13 and v13.IsPlaying))) then
        return;
    end;

    local TimePosition = v13.TimePosition;
    local success, result = pcall(function() -- Line: 38
        -- upvalues: u12 (copy), u11 (copy), u7 (copy), u8 (copy), TimePosition (copy), u9 (copy)
        return require(u12).play(u11, {
            character = u7,
            branch = u8,
            parent = workspace:FindFirstChild("Thrown") or workspace,
            startTime = TimePosition,
            refs = u9
        });
    end);

    if not (success and result) then
        warn("Ninja Burst vfx", u8, result);

        return;
    end;

    local os_clock_ret = os.clock();
    v13.Stopped:Once(function() -- Line: 52
        -- upvalues: TimePosition (copy), os_clock_ret (copy), result (copy)
        if TimePosition + os.clock() - os_clock_ret < 1.9 then
            pcall(result.Release, result);
        end;
    end);
end;

function v1.FirstEvent(p14) -- Line: 59
    -- upvalues: cast (copy)
    local Char = p14.Data.Char;

    if not Char then
        return;
    end;

    task.spawn(function() -- Line: 65
        -- upvalues: Char (copy), cast (ref)
        local os_clock_ret = os.clock();

        while not (Char:FindFirstChild("Clone1") and Char:FindFirstChild("Clone2")) and os.clock() - os_clock_ret < 0.3 do
            task.wait();
        end;

        cast(Char, "Main", {
            Clone1 = Char:FindFirstChild("Clone1"),
            Clone2 = Char:FindFirstChild("Clone2")
        }, 0.5);
    end);
end;

function v1.VictimEvent(p15) -- Line: 77
    -- upvalues: cast (copy)
    local Data = p15.Data;
    local Char = Data.Char;
    local Victim = Data.Victim;

    if not (Char and (Victim and Victim.Parent)) then
        return;
    end;

    task.spawn(cast, Char, "Victim", {
        Victim = Victim
    }, 0.2);
end;

return v1;