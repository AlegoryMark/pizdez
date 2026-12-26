-- ModuleScript: CharacterIdle
-- Path: ReplicatedStorage/Resources/CharacterIdle

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local u1 = {
    Fallback = 124561476583592,
    HunterOpen = 84088949534959,
    Hunter = 84288223773558,
    CyborgOpen = 72726376902475,
    Cyborg = 117075203816823,
    NinjaOpen = 112616600220780,
    Ninja = 74458325351745,
    BatterOpen = 79034282252216,
    Batter = 103402331430972,
    KJ1 = 118772816482240,
    KJ2 = 101006684239436,
    KJ3 = 138939658439102,
    KJ3Walk = 139264566570025
};
local u2 = {
    KJ = { "KJ1", "KJ2", "KJ3", "KJ3Walk" },
    Hunter = { "HunterOpen", "Hunter" },
    Cyborg = { "CyborgOpen", "Cyborg" },
    Ninja = { "NinjaOpen", "Ninja" },
    Batter = { "BatterOpen", "Batter" }
};
local u3 = { "Freeze", "Slowed", "Ragdoll", "DoingEmote", "DoingEmote1", "IntroBind", "NoRotate", "NoEmotes", "NoEmote", "RootAnchor", "CrabCamera", "WitchCamera", "WitchBroom", "M1ing", "InDash", "Fishing" };
local u4 = { "Blocking", "Ulted", "InMech", "Hiding", "Balloon", "CircusSpectator", "CircusDuel" };
local u7 = {
    animation = function(p5) -- Line: 44, Name: animation
        -- upvalues: u1 (copy), RunService (copy)
        local v6;

        if p5 then
            v6 = u1[p5] or RunService:IsStudio() and script:FindFirstChild(p5) or nil;
        else
            v6 = nil;
        end;

        return v6;
    end
};

function u7.has(p8) -- Line: 48
    -- upvalues: u7 (copy), u2 (copy)
    if u2[p8 or ""] then
        p8 = u2[p8][1] or p8;
    end;

    return u7.animation(p8) ~= nil;
end;

function u7.loops(p9) -- Line: 52
    -- upvalues: u2 (copy)
    local v10;

    if p9 == nil then
        v10 = false;
    else
        v10 = u2[p9] ~= nil;
    end;

    return v10;
end;

local function isAction(p11, p12) -- Line: 56
    local Value = p11.Priority.Value;

    if Value < Enum.AnimationPriority.Action.Value or Enum.AnimationPriority.Action4.Value < Value then
        return false;
    end;

    if p12 and (p11.Looped and p11.Priority == Enum.AnimationPriority.Action) then
        return false;
    end;

    local Animation = p11.Animation;

    if Animation then
        Animation = string.find(Animation.AnimationId, "14357943487", 1, true);
    end;

    return not Animation;
end;

function u7.watch(u13, u14, u15, p16, u17) -- Line: 68
    -- upvalues: Players (copy), u7 (copy), u2 (copy), ReplicatedStorage (copy), RunService (copy), u4 (copy), u3 (copy), isAction (copy)
    local LocalPlayer = Players.LocalPlayer;

    while not u13:GetAttribute("Character") do
        if not u14.Parent then
            return;
        end;

        task.wait(0.1);
    end;

    local Attribute = u13:GetAttribute("Character");
    local v18;

    if u7.has(Attribute) then
        local v19;

        if u2[Attribute] then
            v19 = u2[Attribute][2] or Attribute;
        else
            v19 = Attribute;
        end;

        v18 = u7.animation(v19) or 0;
    else
        v18 = 0;
    end;

    if type(v18) == "number" then
        require(ReplicatedStorage.Emotes):GetTable(true).Idle.Animation = v18;
        LocalPlayer:SetAttribute("IdlePreview", v18);
    end;

    if not u7.has(Attribute) then
        return;
    end;

    local u20 = {};

    for i, v in ipairs(u2[Attribute] or { Attribute }) do
        local v21 = p16(u7.animation(v));
        local v22 = v;
        local v23 = i;

        while typeof(v21) ~= "Instance" do
            task.wait(0.5);

            if not u14.Parent or u14.Health <= 0 then
                return;
            end;

            v21 = p16(u7.animation(v22));
        end;

        v21.Looped = v23 == 2;
        v21.Priority = v23 == 4 and Enum.AnimationPriority.Action2 or Enum.AnimationPriority.Movement;
        u20[v23] = v21;
    end;

    local u24 = nil;
    local os_clock_ret = os.clock();
    local Position = u15.Position;
    local LookVector = u15.CFrame.LookVector;

    local function leave(p25) -- Line: 104
        -- upvalues: u24 (ref), os_clock_ret (ref), u20 (copy), u17 (copy)
        if not u24 then
            return;
        end;

        local marker = u24.marker;
        u24.con:Disconnect();
        u24 = nil;
        os_clock_ret = os.clock();

        for _, v in ipairs(u20) do
            v:Stop(p25);
        end;

        if marker.Parent then
            u17({
                Goal = "Character Idle"
            });
        end;
    end;

    local function show(p26, p27, p28) -- Line: 120
        -- upvalues: u20 (copy), u24 (ref)
        local v29 = u20[u24.stage];
        u24.stage = p26;
        u24.at = os.clock();
        u20[p26]:Play(p27);

        if p28 then
            u20[p26].TimePosition = p28;
        end;

        if v29 and v29 ~= u20[p26] then
            v29:Stop(p27);
        end;
    end;

    local function step() -- Line: 133
        -- upvalues: u24 (ref), u14 (copy), u13 (copy), leave (copy), u20 (copy)
        if not (u24.marker.Parent and (u14.Health > 0 and not u13:GetAttribute("Blocking"))) then
            leave(0.12);

            return;
        end;

        local stage = u24.stage;
        local v30 = u20[stage];
        local v31 = not v30.IsPlaying;

        if not v31 then
            if v30.Length > 0 then
                v31 = v30.TimePosition >= v30.Length - 0.03;
            else
                v31 = false;
            end;
        end;

        local v32 = not u24.marker:GetAttribute("Posed") and (u14.MoveDirection.Magnitude > 0.05 and true or u14.FloorMaterial == Enum.Material.Air);

        if #u20 == 1 then
            if v32 then
                leave(0.12);

                return;
            end;

            if v31 or u24.marker:GetAttribute("Ending") then
                v30:AdjustSpeed(0);
                leave(0.25);
            end;
        elseif stage >= 3 then
            if v31 then
                v30:AdjustSpeed(0);
                leave(0.25);

                return;
            end;

            if v32 and stage == 3 then
                local TimePosition = v30.TimePosition;
                local v33 = u20[u24.stage];
                u24.stage = 4;
                u24.at = os.clock();
                u20[4]:Play(0.12);

                if TimePosition then
                    u20[4].TimePosition = TimePosition;
                end;

                if v33 and v33 ~= u20[4] then
                    v33:Stop(0.12);
                end;
            end;
        elseif stage == 1 and (v30.Length > 0 and os.clock() - u24.at >= v30.Length - 0.06) then
            local v34 = u20[u24.stage];
            u24.stage = 2;
            u24.at = os.clock();
            u20[2]:Play(0.06);

            if v34 and v34 ~= u20[2] then
                v34:Stop(0.06);
            end;
        else
            if not (v30.IsPlaying and (not v32 or u20[4])) then
                leave(0.12);

                return;
            end;

            if v32 then
                local v35 = u20[u24.stage];
                u24.stage = 4;
                u24.at = os.clock();
                u20[4]:Play(0.12);

                if v35 and v35 ~= u20[4] then
                    v35:Stop(0.12);
                end;
            elseif u24.marker:GetAttribute("Ending") then
                if u20[3] then
                    local v36 = u20[u24.stage];
                    u24.stage = 3;
                    u24.at = os.clock();
                    u20[3]:Play(0.12);

                    if v36 and v36 ~= u20[3] then
                        v36:Stop(0.12);
                    end;
                else
                    leave(0.4);
                end;
            end;
        end;
    end;

    local function begin(p37) -- Line: 171
        -- upvalues: u24 (ref), leave (copy), RunService (ref), step (copy), u20 (copy)
        if u24 then
            leave(0);
        end;

        u24 = {
            stage = 1,
            marker = p37,
            con = RunService.Heartbeat:Connect(step)
        };
        local v38 = u20[u24.stage];
        u24.stage = 1;
        u24.at = os.clock();
        u20[1]:Play(0.2);

        if v38 and v38 ~= u20[1] then
            v38:Stop(0.2);
        end;
    end;

    local function busy() -- Line: 180
        -- upvalues: u15 (copy), Position (ref), LookVector (ref), u14 (copy), LocalPlayer (copy), u13 (copy), u4 (ref), u3 (ref)
        local v39 = (u15.Position - Position).Magnitude > 0.3 and true or u15.CFrame.LookVector:Dot(LookVector) < 0.98;
        Position = u15.Position;
        LookVector = u15.CFrame.LookVector;

        if v39 or (u14.MoveDirection.Magnitude > 0.05 or (u14.FloorMaterial == Enum.Material.Air or u14.Sit)) then
            return true;
        end;

        if LocalPlayer:GetAttribute("cameramode") or (LocalPlayer:GetAttribute("InCircus") or (workspace:GetAttribute("GlobalStun") or u13:HasTag("InParty"))) then
            return true;
        end;

        for _, v in ipairs(u4) do
            if u13:GetAttribute(v) then
                return true;
            end;
        end;

        for _, v in ipairs(u3) do
            if u13:FindFirstChild(v) then
                return true;
            end;
        end;

        return false;
    end;

    local v42 = { u13.ChildAdded:Connect(function(p40) -- Line: 203
            -- upvalues: begin (copy)
            if p40.Name == "CharacterIdle" then
                begin(p40);
            end;
        end), u14.AnimationPlayed:Connect(function(p41) -- Line: 208
            -- upvalues: u20 (copy), isAction (ref), u14 (copy), os_clock_ret (ref), leave (copy)
            if not table.find(u20, p41) and isAction(p41, u14.MoveDirection.Magnitude > 0.05) then
                os_clock_ret = os.clock();
                leave(0.12);
            end;
        end), LocalPlayer:GetAttributeChangedSignal("S_Idles"):Connect(function() -- Line: 214
            -- upvalues: LocalPlayer (copy), leave (copy)
            if LocalPlayer:GetAttribute("S_Idles") == false then
                leave(0.4);
            end;
        end) };

    while u13:IsDescendantOf(workspace) and u14.Health > 0 do
        if busy() or (u24 or LocalPlayer:GetAttribute("S_Idles") == false) then
            os_clock_ret = os.clock();
        elseif os.clock() - os_clock_ret >= 10 then
            os_clock_ret = os.clock();
            u17({
                Goal = "Character Idle",
                Start = true
            });
        end;

        task.wait(0.25);
    end;

    leave(0.12);

    for _, v in ipairs(v42) do
        v:Disconnect();
    end;
end;

return u7;