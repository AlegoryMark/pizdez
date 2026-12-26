-- ModuleScript: Power Surge
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Power Surge

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local script = p1.script;
    local RunService = game:GetService("RunService");
    local Players = game:GetService("Players");
    local SoundService = game:GetService("SoundService");
    local Debris = game:GetService("Debris");
    local HttpService = game:GetService("HttpService");
    local u2 = {
        PlayerAnimation = 93918455870304,
        CameraAnimation = 112661989862180,
        CutsceneSoundId = "rbxassetid://72979616396089",
        OutsideSoundId = "rbxassetid://82577478389701",
        CameraStartTime = 1.5166666666666666,
        CameraBlendDuration = 0.45,
        Cues = { {
                Time = 0.1,
                Name = "Charge"
            }, {
                Time = 1.5,
                Name = "GrabDust"
            }, {
                Time = 1.55,
                Name = "Grab"
            }, {
                Time = 2.1167,
                Name = "Surge"
            }, {
                Time = 4.9333,
                Name = "Finish"
            }, {
                Time = 5.15,
                Name = "Release"
            } }
    };

    return {
        CanRotate = true,

        StartupFunction = function(u3) -- Line: 26, Name: StartupFunction
            -- upvalues: u2 (copy), RunService (copy), Players (copy), script (copy), Debris (copy), HttpService (copy), SoundService (copy)
            task.spawn(function() -- Line: 27
                -- upvalues: u3 (copy), u2 (ref), RunService (ref), Players (ref), script (ref), Debris (ref), HttpService (ref), SoundService (ref)
                local Char = u3.Char;
                local targChar = u3.targChar;
                local Bind = u3.Bind;
                local u4;

                if Char then
                    u4 = Char:FindFirstChild("HumanoidRootPart");
                else
                    u4 = Char;
                end;

                local v5;

                if Char then
                    v5 = Char:FindFirstChildOfClass("Humanoid");
                else
                    v5 = Char;
                end;

                if not (u4 and (v5 and (targChar and (Bind and Bind.Parent == Char)))) then
                    return;
                end;

                if Bind:GetAttribute("PowerSurgeClientActive") then
                    return;
                end;

                Bind:SetAttribute("PowerSurgeClientActive", true);
                local v6 = os.clock() + 1.5;
                local u7 = nil;

                while true do
                    for _, v in ipairs(v5:GetPlayingAnimationTracks()) do
                        if (v.Animation and v.Animation.AnimationId) == "rbxassetid://" .. u2.PlayerAnimation then
                            u7 = v;
                            break;
                        end;
                    end;

                    if u7 or Bind.Parent ~= Char then
                        break;
                    end;

                    RunService.Heartbeat:Wait();

                    if v6 <= os.clock() then
                        break;
                    end;
                end;

                if not (u7 and (u7.IsPlaying and Bind.Parent == Char)) then
                    Bind:SetAttribute("PowerSurgeClientActive", nil);

                    return;
                end;

                local LocalPlayer = Players.LocalPlayer;
                local Character = LocalPlayer.Character;
                local u8 = (Character == Char or Character == targChar) and true or Character == u3.CutsceneBind;
                local v9 = script.RealAssets["Power Surge"];
                local Folder = Instance.new("Folder");
                Folder.Name = "PowerSurge_ClientEffects";
                Folder.Parent = workspace.Thrown;
                Debris:AddItem(Folder, 15);
                local u10 = {};
                local u11 = {};
                local u12 = false;
                local u13 = nil;
                local u14 = nil;
                local u15 = nil;
                local u16 = nil;
                local u17 = "PowerSurgeCameraBlend_" .. HttpService:GenerateGUID(false);
                local os_clock_ret = os.clock();

                local function connect(p18, p19) -- Line: 66
                    -- upvalues: u10 (copy)
                    local v20 = p18:Connect(p19);
                    table.insert(u10, v20);

                    return v20;
                end;

                local function alive() -- Line: 71
                    -- upvalues: u12 (ref), Bind (copy), Char (copy), targChar (copy), u7 (ref)
                    local v21 = not u12;

                    if v21 then
                        if Bind.Parent == Char then
                            v21 = Char:IsDescendantOf(workspace) and targChar:IsDescendantOf(workspace) and u7.IsPlaying;
                        else
                            v21 = false;
                        end;
                    end;

                    return v21;
                end;

                local function finish() -- Line: 75
                    -- upvalues: u12 (ref), RunService (ref), u17 (copy), u10 (copy), u16 (ref), u7 (ref), Folder (copy), Debris (ref), u13 (ref), u15 (ref), u14 (ref)
                    if u12 then
                        return;
                    end;

                    u12 = true;
                    RunService:UnbindFromRenderStep(u17);

                    for _, v in ipairs(u10) do
                        v:Disconnect();
                    end;

                    if u16 then
                        u16:Destroy();
                    end;

                    if u7.TimePosition >= 6.05 then
                        local v22 = 0;

                        for _, descendant in ipairs(Folder:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                descendant.Enabled = false;
                                v22 = math.max(v22, descendant.Lifetime.Max);
                            elseif descendant:IsA("Light") then
                                descendant.Enabled = false;
                            elseif descendant:IsA("Weld") then
                                descendant:Destroy();
                            elseif descendant:IsA("BasePart") then
                                descendant.Anchored = true;
                            end;
                        end;

                        Debris:AddItem(Folder, (math.min(v22, 5)));
                    else
                        Folder:Destroy();
                    end;

                    if u13 then
                        task.spawn(function() -- Line: 96
                            -- upvalues: u13 (ref), u15 (ref), u14 (ref)
                            local success, result = pcall(u13);

                            if u15 then
                                u15:Stop(0);
                            end;

                            if u14 then
                                u14:Destroy();
                            end;

                            if not success then
                                warn("[Power Surge] Camera cleanup: " .. tostring(result));
                            end;
                        end);
                    end;
                end;

                local v23 = Bind.Destroying:Connect(finish);
                table.insert(u10, v23);
                local v24 = Bind.AncestryChanged:Connect(function() -- Line: 105
                    -- upvalues: Bind (copy), Char (copy), finish (copy)
                    if Bind.Parent ~= Char then
                        finish();
                    end;
                end);
                table.insert(u10, v24);
                local v25 = Char.Destroying:Connect(finish);
                table.insert(u10, v25);
                local v26 = targChar.Destroying:Connect(finish);
                table.insert(u10, v26);
                local v27 = u7.Stopped:Connect(finish);
                table.insert(u10, v27);
                local v28 = v5.Died:Connect(finish);
                table.insert(u10, v28);
                local v29 = LocalPlayer.CharacterAdded:Connect(function() -- Line: 110
                    -- upvalues: u8 (copy), finish (copy)
                    if u8 then
                        finish();
                    end;
                end);
                table.insert(u10, v29);

                local function prepare(p30) -- Line: 112
                    p30.Anchored = false;
                    p30.CanCollide = false;
                    p30.CanTouch = false;
                    p30.CanQuery = false;
                    p30.Massless = true;
                    p30.Transparency = 1;
                    p30:SetAttribute("EmoteProperty", true);

                    for _, descendant in ipairs(p30:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") or descendant:IsA("Light") then
                            descendant.Enabled = false;
                        end;
                    end;
                end;

                local function mount(p31, p32, p33) -- Line: 124
                    -- upvalues: prepare (copy), Folder (copy)
                    if not p32 then
                        return nil;
                    end;

                    local v34 = p31:Clone();
                    prepare(v34);
                    v34.CFrame = p32.CFrame * (p33 or CFrame.identity);
                    v34.Parent = Folder;
                    local Weld = Instance.new("Weld");
                    Weld.Part0 = p32;
                    Weld.Part1 = v34;
                    Weld.C0 = p33 or CFrame.identity;
                    Weld.Parent = v34;

                    return v34;
                end;

                local function window(p35, p36, p37) -- Line: 137
                    -- upvalues: u11 (copy)
                    table.insert(u11, {
                        Effect = p35,
                        Start = p36,
                        Finish = p37
                    });
                end;

                local function pulse(p38, p39) -- Line: 140
                    -- upvalues: u11 (copy)
                    if not p38 then
                        return;
                    end;

                    for _, descendant in ipairs(p38:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            local v40 = descendant:GetAttribute("EmitCount") or 0;
                            local v41 = descendant:GetAttribute("EmitDelay") or 0;
                            local v42 = descendant:GetAttribute("EmitDuration") or 0;
                            local v43 = p39 + v41;

                            if v42 > 0 then
                                table.insert(u11, {
                                    Effect = descendant,
                                    Start = v43,
                                    Finish = v43 + v42
                                });
                            end;

                            if v40 > 0 then
                                table.insert(u11, {
                                    Effect = descendant,
                                    Start = v43,
                                    Count = v40
                                });
                            end;
                        elseif descendant:IsA("Light") then
                            table.insert(u11, {
                                Effect = descendant,
                                Start = p39,
                                Finish = p39 + 0.4
                            });
                        end;
                    end;
                end;

                local SurgeEmitPart = v9.SurgeEmitPart;
                local u44 = SurgeEmitPart:Clone();
                local LeftArmCharge = u44:FindFirstChild("LeftArmCharge");
                local RightArmCharge = u44:FindFirstChild("RightArmCharge");

                if LeftArmCharge then
                    LeftArmCharge:Destroy();
                end;

                if RightArmCharge then
                    RightArmCharge:Destroy();
                end;

                prepare(u44);
                u44.CFrame = Char.Torso.CFrame;
                u44.Parent = Folder;
                local Weld = Instance.new("Weld");
                Weld.Part0 = Char.Torso;
                Weld.Part1 = u44;
                Weld.Parent = u44;
                local u45 = mount(SurgeEmitPart.LeftArmCharge, Char:FindFirstChild("Left Arm"));
                local u46 = mount(SurgeEmitPart.RightArmCharge, Char:FindFirstChild("Right Arm"));
                local u47 = mount(v9.SurgeHeadEffect, targChar:FindFirstChild("Head"));
                local u48 = mount(v9.Electrocute, targChar:FindFirstChild("Torso"));
                local u49 = mount(v9.PowerGrab, targChar:FindFirstChild("Head"), CFrame.new(0, -0.5, 0));
                local u50 = v9.GrabDust:Clone();
                prepare(u50);
                u50.Anchored = true;
                u50.Parent = Folder;
                local u59 = {
                    Charge = function(p51) -- Line: 180, Name: chargeOn
                        -- upvalues: u45 (copy), u46 (copy), pulse (copy), u11 (copy)
                        for _, v in ipairs({ u45, u46 }) do
                            if v then
                                pulse(v:FindFirstChild("HandChargeEmit"), p51);
                                local HandCharge = v:FindFirstChild("HandCharge");

                                if HandCharge then
                                    for _, descendant in ipairs(HandCharge:GetDescendants()) do
                                        if descendant:IsA("ParticleEmitter") then
                                            table.insert(u11, {
                                                Finish = 5.15,
                                                Effect = descendant,
                                                Start = p51
                                            });
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end,

                    GrabDust = function(p52) -- Line: 195, Name: GrabDust
                        -- upvalues: targChar (copy), u4 (copy), Char (copy), Folder (copy), u50 (copy), pulse (copy)
                        local Torso = targChar:FindFirstChild("Torso");
                        local v53 = Torso and Torso.Position or u4.Position + u4.CFrame.LookVector * 2;
                        local RaycastParams_new_ret = RaycastParams.new();
                        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
                        RaycastParams_new_ret.FilterDescendantsInstances = { Char, targChar, Folder };
                        local v54 = workspace:Raycast(v53 + Vector3.new(0, 4, 0), Vector3.new(0, -15, 0), RaycastParams_new_ret);
                        local v55 = v54 and v54.Position or Vector3.new(v53.X, u4.Position.Y - 3, v53.Z);
                        u50.CFrame = CFrame.new(v55 + Vector3.new(0, 0.5, 0)) * u4.CFrame.Rotation;
                        pulse(u50, p52);
                    end,

                    Grab = function(p56) -- Line: 206, Name: Grab
                        -- upvalues: pulse (copy), u49 (copy)
                        pulse(u49, p56);
                    end,

                    Surge = function(p57) -- Line: 207, Name: Surge
                        -- upvalues: pulse (copy), u47 (copy), u44 (copy), u48 (copy), u11 (copy)
                        pulse(u47, p57);
                        pulse(u44, p57);
                        pulse(u48, p57);

                        if u48 then
                            for _, descendant in ipairs(u48:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") and (descendant:GetAttribute("EmitDuration") or 0) > 0 then
                                    table.insert(u11, {
                                        Finish = 4.9333,
                                        Effect = descendant,
                                        Start = p57
                                    });
                                end;
                            end;
                        end;
                    end,

                    Finish = function(p58) -- Line: 219, Name: Finish
                        -- upvalues: pulse (copy), u47 (copy), u49 (copy)
                        pulse(u47, p58);
                        pulse(u49, p58);
                    end,

                    Release = function() -- Line: 220, Name: Release
                    end
                };
                u16 = Instance.new("Sound");
                u16.Name = u8 and "PowerSurge_CutsceneAudio" or "PowerSurge_OutsideAudio";
                u16.SoundId = u8 and u2.CutsceneSoundId or u2.OutsideSoundId;
                u16.Volume = 1;
                u16.Looped = false;
                u16.RollOffMode = Enum.RollOffMode.InverseTapered;
                u16.RollOffMinDistance = 8;
                u16.RollOffMaxDistance = 100;
                u16.Parent = u8 and SoundService or (Char:FindFirstChild("Torso") or u4);
                local v61 = u16.Loaded:Connect(function() -- Line: 232
                    -- upvalues: u12 (ref), Bind (copy), Char (copy), targChar (copy), u7 (ref), u16 (ref)
                    local v60 = not u12;

                    if v60 then
                        if Bind.Parent == Char then
                            v60 = Char:IsDescendantOf(workspace) and targChar:IsDescendantOf(workspace) and u7.IsPlaying;
                        else
                            v60 = false;
                        end;
                    end;

                    if v60 then
                        local TimePosition = u7.TimePosition;
                        local math_max_ret = math.max(0, u16.TimeLength - 0.01);
                        u16.TimePosition = math.min(TimePosition, math_max_ret);
                    end;
                end);
                table.insert(u10, v61);
                u16:Play();

                if u16.IsLoaded then
                    local TimePosition = u7.TimePosition;
                    local math_max_ret = math.max(0, u16.TimeLength - 0.01);
                    u16.TimePosition = math.min(TimePosition, math_max_ret);
                end;

                local u62 = false;

                local function startCamera() -- Line: 239
                    -- upvalues: u12 (ref), Bind (copy), Char (copy), targChar (copy), u7 (ref), u3 (ref), u4 (copy), script (ref), u2 (ref), u13 (ref), u14 (ref), u15 (ref), RunService (ref), u17 (copy)
                    local v63 = not u12;

                    if v63 then
                        if Bind.Parent == Char then
                            v63 = Char:IsDescendantOf(workspace) and targChar:IsDescendantOf(workspace) and u7.IsPlaying;
                        else
                            v63 = false;
                        end;
                    end;

                    if not (v63 and shared.CutsceneEvent) then
                        return;
                    end;

                    local CFrame2 = workspace.CurrentCamera.CFrame;
                    local TimePosition = u7.TimePosition;
                    local shared_CutsceneEvent = shared.CutsceneEvent;
                    local v64 = {
                        ActualPart = "camera",
                        NoLerp = true,
                        Time = true,
                        smooth = true,
                        deletiontime = 12,
                        Char = Char,
                        Victim = targChar,
                        CutsceneBind = u3.CutsceneBind,
                        From = u4,
                        Offset = CFrame.new(0, -3, 0),
                        SpecificRig = script.RealAssets["Power Surge"].CameraRig,
                        Anim = u2.CameraAnimation,
                        AnimSent = u7,
                        Bind = Bind,
                        TimePosition = u7.TimePosition,
                        CustomSpeed = u7.Speed
                    };
                    local v65, v66, v67, _, v68 = pcall(shared_CutsceneEvent, v64);

                    if not v65 then
                        warn("[Power Surge] Camera could not load: " .. tostring(v66));

                        return;
                    end;

                    u13 = v66;
                    u14 = v67;
                    u15 = v68;
                    local v69 = not u12;

                    if v69 then
                        if Bind.Parent == Char then
                            v69 = Char:IsDescendantOf(workspace) and targChar:IsDescendantOf(workspace) and u7.IsPlaying;
                        else
                            v69 = false;
                        end;
                    end;

                    if v69 then
                        if u15 then
                            u15.TimePosition = math.min(u7.TimePosition, 5.89);
                            u15:AdjustSpeed(u7.Speed);
                        end;

                        RunService:BindToRenderStep(u17, Enum.RenderPriority.Last.Value, function() -- Line: 262
                            -- upvalues: u12 (ref), Bind (ref), Char (ref), targChar (ref), u7 (ref), u14 (ref), u15 (ref), RunService (ref), u17 (ref), TimePosition (copy), u2 (ref), CFrame2 (copy)
                            local v70 = not u12;

                            if v70 then
                                if Bind.Parent == Char then
                                    v70 = Char:IsDescendantOf(workspace) and targChar:IsDescendantOf(workspace) and u7.IsPlaying;
                                else
                                    v70 = false;
                                end;
                            end;

                            if not (v70 and (u14 and (u14.Parent and (u15 and u15.IsPlaying)))) then
                                RunService:UnbindFromRenderStep(u17);

                                return;
                            end;

                            local math_clamp_ret = math.clamp((u7.TimePosition - TimePosition) / u2.CameraBlendDuration, 0, 1);
                            local workspace_CurrentCamera = workspace.CurrentCamera;
                            workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
                            workspace_CurrentCamera.CFrame = CFrame2:Lerp(u14.camera.CFrame, math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2));

                            if math_clamp_ret >= 1 then
                                RunService:UnbindFromRenderStep(u17);
                            end;
                        end);

                        return;
                    end;

                    if v66 then
                        task.spawn(v66);
                    end;

                    if v67 then
                        v67:Destroy();
                    end;
                end;

                local u71 = 1;

                local function update() -- Line: 281
                    -- upvalues: u12 (ref), Bind (copy), Char (copy), targChar (copy), u7 (ref), os_clock_ret (copy), finish (copy), u8 (copy), u62 (ref), u2 (ref), startCamera (copy), u71 (ref), u59 (copy), u11 (copy), u15 (ref), u14 (ref), u16 (ref)
                    local v72 = not u12;

                    if v72 then
                        if Bind.Parent == Char then
                            v72 = Char:IsDescendantOf(workspace) and targChar:IsDescendantOf(workspace) and u7.IsPlaying;
                        else
                            v72 = false;
                        end;
                    end;

                    if not v72 or os.clock() - os_clock_ret > 12 then
                        finish();

                        return;
                    end;

                    local TimePosition = u7.TimePosition;

                    if u8 and (not u62 and u2.CameraStartTime <= TimePosition) then
                        u62 = true;
                        task.spawn(startCamera);
                    end;

                    while u2.Cues[u71] and u2.Cues[u71].Time <= TimePosition do
                        local v73 = u2.Cues[u71];
                        u59[v73.Name](v73.Time);
                        u71 = u71 + 1;
                    end;

                    for _, v in ipairs(u11) do
                        local Effect = v.Effect;

                        if Effect.Parent then
                            if v.Count then
                                if not v.Done and v.Start <= TimePosition then
                                    v.Done = true;

                                    if TimePosition - v.Start <= 0.2 then
                                        Effect:Emit(v.Count);
                                    end;
                                end;
                            else
                                local v74;

                                if v.Start <= TimePosition then
                                    v74 = TimePosition < v.Finish;
                                else
                                    v74 = false;
                                end;

                                Effect.Enabled = v74;
                            end;
                        end;
                    end;

                    if u15 and (u14 and (u14.Parent and u15.IsPlaying)) then
                        if TimePosition < 5.89 and math.abs(u15.TimePosition - TimePosition) > 0.05 then
                            u15.TimePosition = TimePosition;
                        end;

                        u15:AdjustSpeed(u7.Speed);
                    end;

                    if u16.Parent then
                        if u7.Speed == 0 and u16.IsPlaying then
                            u16:Pause();
                        elseif u7.Speed > 0 and u16.IsPaused then
                            u16:Resume();
                        end;

                        if u7.Speed > 0 then
                            u16.PlaybackSpeed = u7.Speed;
                        end;
                    end;
                end;

                local v75 = RunService.Heartbeat:Connect(update);
                table.insert(u10, v75);
                update();
            end);
        end
    };
end;