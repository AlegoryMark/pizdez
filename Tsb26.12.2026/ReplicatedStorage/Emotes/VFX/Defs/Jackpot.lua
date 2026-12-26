-- ModuleScript: Jackpot
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Jackpot

-- Decompiled with Potassium's decompiler.

return function(u1) -- Line: 1
    local script = u1.script;
    local RunService = game:GetService("RunService");
    local TweenService = game:GetService("TweenService");
    local Debris = game:GetService("Debris");
    local u2 = require(script.Defs["Let Us Groove"])(u1);
    local u3 = { 46, 62 };
    local u4 = { 226, 241 };
    local u5 = { Color3.new(0.435294, 0.819608, 1), Color3.new(1, 0.0313726, 0.0470588) };
    local u6 = setmetatable({}, {
        __mode = "k"
    });

    local function setTrails(p7, p8) -- Line: 22
        for _, descendant in p7:GetDescendants() do
            if descendant:IsA("Trail") then
                descendant.Enabled = p8;
            end;
        end;
    end;

    local function emit(p9) -- Line: 30
        if p9 and (shared.vfx and shared.vfx.emit) then
            pcall(shared.vfx.emit, p9);
        end;
    end;

    local function dress(p10, u11) -- Line: 36
        -- upvalues: script (copy), u6 (copy), setTrails (copy), u2 (copy), RunService (copy)
        local Char = p10.Char;
        local Bind = p10.Bind;
        local RealAnim = p10.RealAnim;
        local v12 = u11:FindFirstChild("Left Arm");
        local Torso = u11:FindFirstChild("Torso");

        if v12 and Torso then
            local u13 = script.RealAssets.Jackpot.Ivory:Clone();
            local Motor6D = Instance.new("Motor6D");
            Motor6D.Name = "Handle";
            local PrimaryPart = u13.PrimaryPart;
            Motor6D.Part0 = v12;
            Motor6D.Part1 = PrimaryPart;
            Motor6D.C0 = CFrame.new(0, -1, 0.0404);
            u13.Parent = u11;
            Motor6D.Parent = v12;

            return function() -- Line: 49
                -- upvalues: u6 (ref), Char (copy), u13 (copy), setTrails (ref), u2 (ref), Torso (copy), u11 (copy), RunService (ref), Bind (copy), RealAnim (copy)
                u6[Char] = u13;
                setTrails(u13, true);
                u2.Flash(Torso.Position);
                local Position = Torso.Position;
                local u14 = nil;

                local function leave() -- Line: 55
                    -- upvalues: u14 (ref), u6 (ref), Char (ref), u13 (ref), u2 (ref), Position (ref), u11 (ref)
                    if not u14.Connected then
                        return;
                    end;

                    u14:Disconnect();

                    if u6[Char] == u13 then
                        u6[Char] = nil;
                    end;

                    u2.Flash(Position);

                    for _, descendant in u11:GetDescendants() do
                        if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                            descendant.Transparency = 1;
                        elseif descendant:IsA("ParticleEmitter") or (descendant:IsA("Trail") or (descendant:IsA("Beam") or (descendant:IsA("Light") or (descendant:IsA("Fire") or (descendant:IsA("Smoke") or descendant:IsA("Sparkles")))))) then
                            descendant.Enabled = false;
                        end;
                    end;
                end;

                u14 = RunService.PostSimulation:Connect(function() -- Line: 72
                    -- upvalues: Bind (ref), leave (copy), Position (ref), Torso (ref), RealAnim (ref)
                    if not Bind:IsDescendantOf(game) then
                        leave();

                        return;
                    end;

                    Position = Torso.Position;

                    if RealAnim.TimePosition >= 5.466666666666667 then
                        leave();
                    end;
                end);
            end;
        end;
    end;

    local function skipVictimFade(u15, u16) -- Line: 85
        -- upvalues: RunService (copy), u1 (copy)
        if u15 then
            u15 = u15:FindFirstChildOfClass("Humanoid");
        end;

        if not u15 then
            return;
        end;

        local u17 = os.clock() + 3;
        local u18 = nil;
        u18 = RunService.PreAnimation:Connect(function() -- Line: 92
            -- upvalues: u1 (ref), u15 (copy), u17 (copy), u16 (copy), u18 (ref)
            local v19 = u1.returnAnim(u15, 113194941282288);

            if v19 then
                v19:AdjustWeight(1, 0);
            end;

            if v19 or (u17 < os.clock() or not u16:IsDescendantOf(game)) then
                u18:Disconnect();
            end;
        end);
    end;

    local function toss(p20, p21) -- Line: 103
        -- upvalues: setTrails (copy), Debris (copy), TweenService (copy)
        local v22 = p20:FindFirstChildWhichIsA("MeshPart");

        if not v22 then
            return;
        end;

        local u23 = v22:Clone();
        u23.Name = "JackpotGun";
        u23.Blade:Destroy();
        u23.Massless = false;
        u23.CanCollide = true;
        u23.CollisionGroup = "untouchable";
        u23.Parent = workspace.Thrown;
        u23.AssemblyLinearVelocity = p21.CFrame:VectorToWorldSpace(Vector3.new(20, -13, 19));
        u23.AssemblyAngularVelocity = u23.CFrame:VectorToWorldSpace(Vector3.new(-4, 0, 0));
        v22.Transparency = 1;
        setTrails(p20, false);
        Debris:AddItem(u23, 2.35);
        task.delay(2, function() -- Line: 119
            -- upvalues: TweenService (ref), u23 (copy)
            TweenService:Create(u23, TweenInfo.new(0.25), {
                Transparency = 1
            }):Play();
        end);
    end;

    local function ramp(p24, p25) -- Line: 124
        return math.clamp((p25 - p24[1]) / (p24[2] - p24[1]), 0, 1);
    end;

    local function lightAt(p26, p27) -- Line: 128
        -- upvalues: u3 (copy), u4 (copy), u5 (copy)
        local v28 = u3;
        local v29 = u4;
        p26.Brightness = 5 * (math.clamp((p27 - v28[1]) / (v28[2] - v28[1]), 0, 1) - math.clamp((p27 - v29[1]) / (v29[2] - v29[1]), 0, 1));
        local v30 = math.max(p27 - 50, 0) / 30 % 2;
        p26.Color = u5[1]:Lerp(u5[2], v30 <= 1 and v30 and v30 or 2 - v30);
    end;

    local function syncSound(p31, p32) -- Line: 134
        for _, child in p31:GetChildren() do
            if child:IsA("Sound") and (child.SoundId == "rbxassetid://75650594672623" and (child.IsLoaded and child.IsPlaying)) then
                local TimePosition = p32.TimePosition;

                if math.abs(child.TimePosition - TimePosition) > 0.1 then
                    child.TimePosition = TimePosition;
                end;
            end;
        end;
    end;

    local function effects(u33) -- Line: 145
        -- upvalues: script (copy), skipVictimFade (copy), u6 (copy), u1 (copy), toss (copy), Debris (copy), RunService (copy), setTrails (copy), lightAt (copy), syncSound (copy)
        local Char = u33.Char;
        local Bind = u33.Bind;
        local RealAnim = u33.RealAnim;
        local HumanoidRootPart = Char:FindFirstChild("HumanoidRootPart");

        if not HumanoidRootPart then
            return;
        end;

        local Jackpot = script.RealAssets.Jackpot;
        skipVictimFade(u33.targChar, Bind);
        local Folder = Instance.new("Folder");
        Folder.Name = "JackpotEffects";

        local function add(p34) -- Line: 156
            -- upvalues: Jackpot (copy), HumanoidRootPart (copy), Folder (copy)
            local v35 = Jackpot[p34]:Clone();
            local u36 = {};

            if v35:IsA("BasePart") then
                u36[v35] = v35.CFrame;
            end;

            for _, descendant in v35:GetDescendants() do
                if descendant:IsA("BasePart") then
                    u36[descendant] = descendant.CFrame;
                end;
            end;

            local function place() -- Line: 167
                -- upvalues: u36 (copy), HumanoidRootPart (ref)
                for i, v in u36 do
                    i.CFrame = HumanoidRootPart.CFrame * v;
                end;
            end;

            for i, v in u36 do
                i.CFrame = HumanoidRootPart.CFrame * v;
            end;

            v35.Parent = Folder;

            return v35, place;
        end;

        local u37, u38 = add("Charge");
        local u39, u40 = add("Shoot");
        local u41, u42 = add("Light");
        Folder.Parent = workspace.Thrown;

        local function setCharge(p43) -- Line: 181
            -- upvalues: u37 (copy)
            for _, descendant in u37:GetDescendants() do
                if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
                    descendant.Enabled = p43;
                elseif descendant:HasTag("ConstantVFX") then
                    descendant:SetAttribute("Enabled", p43);
                end;
            end;
        end;

        local u44 = nil;

        local function glint(p45) -- Line: 192
            if p45 then
                p45 = p45:FindFirstChild("Blade", true);
            end;

            if p45 and (shared.vfx and shared.vfx.emit) then
                pcall(shared.vfx.emit, p45);
            end;
        end;

        local u50 = {
            { 46, function() -- Line: 197
                    -- upvalues: u44 (ref), u6 (ref), Char (copy)
                    local v46 = u44;

                    if v46 then
                        v46 = v46:FindFirstChild("Blade", true);
                    end;

                    if v46 and (shared.vfx and shared.vfx.emit) then
                        pcall(shared.vfx.emit, v46);
                    end;

                    local v47 = u6[Char];

                    if v47 then
                        v47 = v47:FindFirstChild("Blade", true);
                    end;

                    if v47 and (shared.vfx and shared.vfx.emit) then
                        pcall(shared.vfx.emit, v47);
                    end;
                end, true },
            { 49, function() -- Line: 201
                    -- upvalues: u38 (copy), setCharge (copy)
                    u38();
                    setCharge(true);
                end },
            { 226, function() -- Line: 205
                    -- upvalues: u40 (copy), u39 (copy)
                    u40();
                    local v48 = u39;

                    if v48 and (shared.vfx and shared.vfx.emit) then
                        pcall(shared.vfx.emit, v48);
                    end;
                end, true },
            { 230, function() -- Line: 209
                    -- upvalues: setCharge (copy)
                    setCharge(false);
                end },
            { 240, function() -- Line: 212
                    -- upvalues: Char (copy), u33 (copy), u1 (ref)
                    local v49 = { Char };
                    table.insert(v49, u33.targChar);
                    table.insert(v49, u33.CutsceneBind);
                    u1.shake(v49, 1.5, 0.6);
                end, true },
            { 344, function() -- Line: 218
                    -- upvalues: u44 (ref), toss (ref), HumanoidRootPart (copy)
                    if u44 then
                        toss(u44, HumanoidRootPart);
                    end;
                end }
        };
        local u51 = 1;
        local u52 = nil;

        local function finish() -- Line: 226
            -- upvalues: u52 (ref), setCharge (copy), u41 (copy), Debris (ref), Folder (copy)
            if not u52.Connected then
                return;
            end;

            u52:Disconnect();
            setCharge(false);
            u41.PointLight.Brightness = 0;
            Debris:AddItem(Folder, 4);
        end;

        u52 = RunService.RenderStepped:Connect(function() -- Line: 235
            -- upvalues: Bind (copy), RealAnim (copy), u52 (ref), setCharge (copy), u41 (copy), Debris (ref), Folder (copy), u44 (ref), Char (copy), setTrails (ref), u42 (copy), lightAt (ref), syncSound (ref), u50 (copy), u51 (ref)
            if not (Bind:IsDescendantOf(game) and RealAnim.IsPlaying) then
                if not u52.Connected then
                    return;
                end;

                u52:Disconnect();
                setCharge(false);
                u41.PointLight.Brightness = 0;
                Debris:AddItem(Folder, 4);

                return;
            end;

            if not u44 then
                local Ebony = Char:FindFirstChild("Ebony");

                if Ebony and Ebony:FindFirstChildWhichIsA("Trail", true) then
                    u44 = Ebony;
                    setTrails(u44, true);
                end;
            end;

            local v53 = RealAnim.TimePosition * 60 + 0.001;
            u42();
            lightAt(u41.PointLight, v53);
            local Torso = Char:FindFirstChild("Torso");

            if Torso then
                syncSound(Torso, RealAnim);
            end;

            while u50[u51] and u50[u51][1] <= v53 do
                local v54 = u50[u51];
                u51 = u51 + 1;

                if not v54[3] or v53 - v54[1] < 20 then
                    v54[2]();
                end;
            end;
        end);
    end;

    return {
        CanRotate = true,

        StartupFunction = function(u55) -- Line: 266, Name: StartupFunction
            -- upvalues: u2 (copy), dress (copy), effects (copy)
            local Bind = u55.Bind;

            if not (u55.Char and (Bind and (u55.RealAnim and Bind:IsDescendantOf(game)))) then
                return;
            end;

            if Bind:GetAttribute("FriendAnimations") then
                u2.CallFriends(u55, {
                    Once = true,
                    NoFlash = true,

                    Dress = function(p56, p57) -- Line: 275, Name: Dress
                        -- upvalues: dress (ref), u55 (copy)
                        return dress(u55, p57);
                    end
                });

                return;
            end;

            effects(u55);
        end
    };
end;