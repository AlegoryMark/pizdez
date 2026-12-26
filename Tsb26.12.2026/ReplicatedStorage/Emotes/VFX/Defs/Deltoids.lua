-- ModuleScript: Deltoids
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Deltoids

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local script = p1.script;
    local Players = game:GetService("Players");
    local RunService = game:GetService("RunService");
    local TweenService = game:GetService("TweenService");
    local SoundService = game:GetService("SoundService");
    local CollectionService = game:GetService("CollectionService");
    local u2 = {
        CameraAnimation = 92991226053062,
        FriendAnimation = 115574990969245,
        WalkAnimation = 92869214169590,
        FirstBump = 6.783,
        Sync = 0.05,
        AudioSync = 0.08,
        CameraOffset = CFrame.new(-0.0419, -2.5755, 0.2611) * CFrame.fromEulerAnglesXYZ(0.06323327879975456, 0.017453292519943295, 0),
        FriendOffset = CFrame.new(-0.0419, -0.1803, 0.4128) * CFrame.fromEulerAnglesXYZ(0.06323327879975456, 0, 0),
        Sounds = {
            EndFade = 0.3,
            Vocals = {
                Id = 84157178582602,
                Volume = 2,
                Fade = 0.1
            },
            Intro = {
                Id = 134497015469658,
                Volume = 1
            },
            Loop = {
                Id = 123813239424837,
                Volume = 1,
                WorldVolume = 1.5,
                Length = 10.312
            },
            RollOff = {
                Min = 10,
                Max = 85
            }
        },
        Flash = {
            From = 0.78,
            Time = 0.35
        },
        Bump = {
            Rise = 0.1,
            Fall = 0.13,
            Peak = 22,
            Creep = 6
        },
        Shake = {
            Roll = 7,
            Pitch = 2.5,
            Yaw = 3,
            Jitter = 1.2,
            KickRoll = 6,
            KickPitch = 3,
            KickDecay = 9
        }
    };

    local function findTrack(p3, p4) -- Line: 30
        local v5 = "rbxassetid://" .. p4;

        for _, v in ipairs(p3:GetPlayingAnimationTracks()) do
            if v.Animation and v.Animation.AnimationId == v5 then
                return v;
            end;
        end;
    end;

    local function shakeScale(p6) -- Line: 39
        if p6:GetAttribute("S_RemoveCameraShake") then
            return 0;
        end;

        local v7 = p6:GetAttribute("S_ShakeScale") or 1;

        if p6:GetAttribute("S_ReducedCamshake") then
            v7 = v7 / 2;
        end;

        return v7;
    end;

    local function bumpFov(p8, p9) -- Line: 50
        -- upvalues: u2 (copy)
        local Bump = u2.Bump;

        if p8 < Bump.Rise then
            return -Bump.Creep + (Bump.Peak + Bump.Creep) * (1 - (1 - p8 / Bump.Rise) ^ 2);
        end;

        if p8 < Bump.Rise + Bump.Fall then
            return Bump.Peak * (1 - (p8 - Bump.Rise) / Bump.Fall);
        end;

        return -Bump.Creep * math.clamp((p8 - Bump.Rise - Bump.Fall) / (p9 - Bump.Rise - Bump.Fall), 0, 1);
    end;

    local function shakeAngles(p10, p11, p12, p13, p14, p15) -- Line: 61
        -- upvalues: u2 (copy)
        local Shake = u2.Shake;
        local math_exp_ret = math.exp(-p11 * Shake.KickDecay);
        local v16 = Shake.Roll * math.sin(p10 * 3.141592653589793 / p15) + Shake.Jitter * math.noise(p10 * 3, p13, 0.5) + Shake.KickRoll * math_exp_ret * (p12 % 2 == 0 and 1 or -1);
        local v17 = Shake.Pitch * math.sin(p10 * 2.3 + 1.1) + Shake.Jitter * math.noise(p13, p10 * 3, 0.5) - Shake.KickPitch * math_exp_ret;
        local v18 = Shake.Yaw * math.sin(p10 * 1.7) + Shake.Jitter * math.noise(0.5, p13, p10 * 3);

        return CFrame.Angles(math.rad(v17 * p14), math.rad(v18 * p14), (math.rad(v16 * p14)));
    end;

    return {
        CanRotate = true,

        StartupFunction = function(p19) -- Line: 73, Name: StartupFunction
            -- upvalues: Players (copy), TweenService (copy), u2 (copy), RunService (copy), SoundService (copy), CollectionService (copy), bumpFov (copy), shakeAngles (copy), findTrack (copy), script (copy)
            local Char = p19.Char;
            local Bind = p19.Bind;
            local RealAnim = p19.RealAnim;

            if not (Char and (Bind and (RealAnim and (Bind:IsDescendantOf(game) and not Bind:GetAttribute("DeltoidsClient"))))) then
                return;
            end;

            Bind:SetAttribute("DeltoidsClient", true);
            local u20 = Char:FindFirstChildOfClass("Humanoid");
            local HumanoidRootPart = Char:FindFirstChild("HumanoidRootPart");

            if not (u20 and HumanoidRootPart) then
                return;
            end;

            local u21 = {};

            for _, v in ipairs(string.split(Bind:GetAttribute("Bumps") or "", ",")) do
                local v22 = tonumber(v);
                table.insert(u21, v22);
            end;

            local u23 = Bind:GetAttribute("Beat") or 0.6445;

            local function musicAt(p24) -- Line: 90
                -- upvalues: u21 (copy), u23 (copy)
                for i = 1, #u21 - 1 do
                    if p24 < u21[i + 1] then
                        return (i - 1) * u23 + (p24 - u21[i]) / (u21[i + 1] - u21[i]) * u23;
                    end;

                    local _ = i;
                end;

                return math.max(#u21 - 1, 0) * u23;
            end;

            local LocalPlayer = Players.LocalPlayer;
            local u25 = LocalPlayer.Character == Char;
            local workspace_CurrentCamera = workspace.CurrentCamera;
            local u26 = "Deltoids" .. math.random(1, 1000000);
            local u27 = {};
            local u28 = false;
            local u29 = nil;
            local u30 = nil;
            local u31 = nil;
            local CFrame_identity = CFrame.identity;
            local u32 = false;
            local u33 = nil;
            local u34 = {};
            local u35 = LocalPlayer:GetAttribute("S_FOV") or 70;

            local function finish() -- Line: 113
                -- upvalues: u28 (ref), u27 (copy), u34 (copy), TweenService (ref), u2 (ref), RunService (ref), u26 (copy), u32 (ref), workspace_CurrentCamera (copy), CFrame_identity (ref), LocalPlayer (copy), u30 (ref)
                if u28 then
                    return;
                end;

                u28 = true;

                for _, v in ipairs(u27) do
                    v:Disconnect();
                end;

                for _, v in ipairs(u34) do
                    if v.Parent then
                        TweenService:Create(v, TweenInfo.new(u2.Sounds.EndFade), {
                            Volume = 0
                        }):Play();
                        task.delay(u2.Sounds.EndFade, function() -- Line: 124
                            -- upvalues: v (copy)
                            v:Destroy();
                        end);
                    end;
                end;

                RunService:UnbindFromRenderStep(u26 .. "Undo");
                RunService:UnbindFromRenderStep(u26 .. "Apply");

                if u32 then
                    workspace_CurrentCamera.CFrame = workspace_CurrentCamera.CFrame * CFrame_identity:Inverse();
                    CFrame_identity = CFrame.identity;
                    workspace_CurrentCamera.FieldOfView = LocalPlayer:GetAttribute("S_FOV") or 70;
                end;

                if u30 then
                    u30:Destroy();
                end;
            end;

            local function flash() -- Line: 141
                -- upvalues: u30 (ref), LocalPlayer (copy), u31 (ref), u2 (ref), TweenService (ref)
                if not u30 then
                    u30 = Instance.new("ScreenGui");
                    u30.Name = "DeltoidsFlash";
                    u30.IgnoreGuiInset = true;
                    u30.ResetOnSpawn = false;
                    u30.DisplayOrder = 50;
                    local Frame = Instance.new("Frame");
                    Frame.Name = "Flash";
                    Frame.Size = UDim2.fromScale(1, 1);
                    Frame.BackgroundColor3 = Color3.new(1, 1, 1);
                    Frame.BackgroundTransparency = 1;
                    Frame.BorderSizePixel = 0;
                    Frame.Parent = u30;
                    u30.Parent = LocalPlayer:WaitForChild("PlayerGui");
                end;

                if u31 then
                    u31:Cancel();
                end;

                u30.Flash.BackgroundTransparency = u2.Flash.From;
                u31 = TweenService:Create(u30.Flash, TweenInfo.new(u2.Flash.Time, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    BackgroundTransparency = 1
                });
                u31:Play();
            end;

            local function localSound(p36, p37, u38) -- Line: 165
                -- upvalues: SoundService (ref), CollectionService (ref), LocalPlayer (copy), u27 (copy), u34 (copy)
                local Sound = Instance.new("Sound");
                Sound.Name = "DeltoidsCutsceneAudio";
                Sound.SoundId = "rbxassetid://" .. p36.Id;
                Sound.Volume = p36.Volume;
                Sound.Looped = p37;
                Sound.SoundGroup = SoundService:FindFirstChild("Sounds");
                CollectionService:AddTag(Sound, "EmoteMusic");
                Sound.Parent = LocalPlayer:WaitForChild("PlayerGui");
                Sound.TimePosition = u38();
                Sound:Play();

                if not Sound.IsLoaded then
                    table.insert(u27, Sound.Loaded:Once(function() -- Line: 177
                        -- upvalues: Sound (copy), u38 (copy)
                        Sound.TimePosition = u38();
                    end));
                end;

                table.insert(u34, Sound);

                return Sound;
            end;

            local u39 = nil;

            local function musicFor(p40) -- Line: 186
                -- upvalues: musicAt (copy), u2 (ref)
                local v41 = musicAt(p40);

                return math.max(0, v41) % u2.Sounds.Loop.Length;
            end;

            local function drop() -- Line: 189
                -- upvalues: u33 (ref), u28 (ref), u25 (copy), u39 (ref), u2 (ref), TweenService (ref), localSound (copy), RealAnim (copy), musicAt (copy)
                if u33 or (u28 or not u25) then
                    return;
                end;

                if u39 then
                    local Fade = u2.Sounds.Vocals.Fade;
                    local u42 = u39;
                    TweenService:Create(u42, TweenInfo.new(Fade), {
                        Volume = 0
                    }):Play();
                    task.delay(Fade, function() -- Line: 197
                        -- upvalues: u42 (copy)
                        u42:Destroy();
                    end);
                end;

                u33 = localSound(u2.Sounds.Loop, true, function() -- Line: 201
                    -- upvalues: RealAnim (ref), musicAt (ref), u2 (ref)
                    local v43 = musicAt(RealAnim.TimePosition);

                    return math.max(0, v43) % u2.Sounds.Loop.Length;
                end);
            end;

            local function startLoop() -- Line: 206
                -- upvalues: u32 (ref), u28 (ref), drop (copy), u33 (ref), u2 (ref), CollectionService (ref), Char (copy), HumanoidRootPart (copy), u35 (ref), LocalPlayer (copy), u23 (copy), RunService (ref), u26 (copy), CFrame_identity (ref), workspace_CurrentCamera (copy), flash (copy), bumpFov (ref), shakeAngles (ref)
                if u32 or u28 then
                    return;
                end;

                u32 = true;
                drop();

                if u33 then
                    local RollOff = u2.Sounds.RollOff;
                    u33.RollOffMode = Enum.RollOffMode.Inverse;
                    u33.RollOffMinDistance = RollOff.Min;
                    u33.RollOffMaxDistance = RollOff.Max;
                    u33.Volume = u2.Sounds.Loop.WorldVolume;
                    u33:SetAttribute("EmoteMusicBase", u2.Sounds.Loop.WorldVolume);
                    CollectionService:RemoveTag(u33, "EmoteMusic");
                    CollectionService:AddTag(u33, "EmoteMusic");
                    u33.Parent = Char:FindFirstChild("Torso") or HumanoidRootPart;
                end;

                u35 = LocalPlayer:GetAttribute("S_FOV") or 70;
                local u44 = math.random() * 100;
                local Length = u2.Sounds.Loop.Length;
                local os_clock_ret = os.clock();
                local u45 = 0;
                local u46 = u33 and u33.TimePosition or 0;
                local u47 = nil;
                local u48 = nil;

                local function now() -- Line: 229
                    -- upvalues: os_clock_ret (copy), u33 (ref), u46 (ref), Length (copy), u45 (ref), u47 (ref), u48 (ref)
                    local v49 = os.clock() - os_clock_ret;

                    if u33 and u33.Parent then
                        local TimePosition = u33.TimePosition;

                        if TimePosition < u46 - Length / 2 then
                            u45 = u45 + 1;
                        end;

                        u46 = TimePosition;
                        v49 = u45 * Length + TimePosition;
                    end;

                    local v50 = u47 and u47 + os.clock() - u48;

                    if v50 and math.abs(v50 - v49) <= 0.03 then
                        v49 = v50;
                    else
                        local os_clock_ret2 = os.clock();
                        u47 = v49;
                        u48 = os_clock_ret2;
                    end;

                    return v49;
                end;

                local v51 = now();
                local math_floor_ret = math.floor(v51 / u23);

                if v51 - math_floor_ret * u23 < 0.12 then
                    math_floor_ret = math_floor_ret - 1;
                end;

                RunService:BindToRenderStep(u26 .. "Undo", Enum.RenderPriority.Camera.Value - 1, function() -- Line: 251
                    -- upvalues: CFrame_identity (ref), workspace_CurrentCamera (ref)
                    if CFrame_identity ~= CFrame.identity then
                        workspace_CurrentCamera.CFrame = workspace_CurrentCamera.CFrame * CFrame_identity:Inverse();
                        CFrame_identity = CFrame.identity;
                    end;
                end);
                RunService:BindToRenderStep(u26 .. "Apply", Enum.RenderPriority.Camera.Value + 1, function() -- Line: 257
                    -- upvalues: now (copy), u23 (ref), math_floor_ret (ref), flash (ref), workspace_CurrentCamera (ref), u35 (ref), bumpFov (ref), LocalPlayer (ref), CFrame_identity (ref), shakeAngles (ref), u44 (copy)
                    local v52 = now();
                    local math_floor_ret2 = math.floor(v52 / u23);
                    local v53 = v52 - math_floor_ret2 * u23;

                    if math_floor_ret2 ~= math_floor_ret then
                        math_floor_ret = math_floor_ret2;
                        flash();
                    end;

                    workspace_CurrentCamera.FieldOfView = u35 + bumpFov(v53, u23);
                    local v54 = LocalPlayer;
                    local v55;

                    if v54:GetAttribute("S_RemoveCameraShake") then
                        v55 = 0;
                    else
                        v55 = v54:GetAttribute("S_ShakeScale") or 1;

                        if v54:GetAttribute("S_ReducedCamshake") then
                            v55 = v55 / 2;
                        end;
                    end;

                    if v55 > 0 then
                        CFrame_identity = shakeAngles(v52, v53, math_floor_ret2, u44, v55, u23);
                        workspace_CurrentCamera.CFrame = workspace_CurrentCamera.CFrame * CFrame_identity;
                    end;
                end);
            end;

            table.insert(u27, Bind.AncestryChanged:Connect(function() -- Line: 274
                -- upvalues: Bind (copy), finish (copy)
                if not Bind:IsDescendantOf(game) then
                    finish();
                end;
            end));
            local u56 = setmetatable({}, {
                __mode = "k"
            });

            local function ghost(p57) -- Line: 281
                if p57:IsA("BasePart") then
                    p57.CanCollide = false;
                    p57.CanTouch = false;
                    p57.CanQuery = false;
                    p57.Massless = true;
                end;
            end;

            table.insert(u27, RunService.Heartbeat:Connect(function() -- Line: 289
                -- upvalues: RealAnim (copy), CollectionService (ref), Char (copy), u56 (copy), u27 (copy), ghost (copy), HumanoidRootPart (copy), u2 (ref), findTrack (ref), u29 (ref)
                if not RealAnim.IsPlaying then
                    return;
                end;

                for _, v in ipairs(CollectionService:GetTagged("bffsclone" .. Char.Name)) do
                    local PrimaryPart = v.PrimaryPart;
                    local v58;

                    if PrimaryPart then
                        if u56[v] then
                            v58 = v;
                        else
                            u56[v] = true;
                            v58 = v;

                            for _, child in ipairs(Char:GetChildren()) do
                                if child:IsA("Weld") and child.Part1 == PrimaryPart then
                                    child:Destroy();
                                end;
                            end;

                            PrimaryPart.Anchored = true;

                            for _, descendant in ipairs(v58:GetDescendants()) do
                                if descendant:IsA("BasePart") then
                                    descendant.CanCollide = false;
                                    descendant.CanTouch = false;
                                    descendant.CanQuery = false;
                                    descendant.Massless = true;
                                end;
                            end;

                            table.insert(u27, v58.DescendantAdded:Connect(ghost));
                        end;

                        PrimaryPart.CFrame = HumanoidRootPart.CFrame * u2.FriendOffset;
                    else
                        v58 = v;
                    end;

                    local v59 = v58:FindFirstChildOfClass("Humanoid");

                    if v59 then
                        v59 = findTrack(v59, u2.FriendAnimation);
                    end;

                    if v59 and (v59.Length > 0 and math.abs(v59.TimePosition - RealAnim.TimePosition) > u2.Sync) then
                        v59.TimePosition = RealAnim.TimePosition;
                    end;
                end;

                if u29 and math.abs(u29.Speed - RealAnim.Speed) > 0.001 then
                    u29:AdjustSpeed(RealAnim.Speed);
                end;

                if u29 and (u29.Length > 0 and math.abs(u29.TimePosition - RealAnim.TimePosition) > u2.Sync) then
                    u29.TimePosition = RealAnim.TimePosition;
                end;
            end));

            if not u25 then
                table.insert(u27, RealAnim.Stopped:Connect(finish));

                return;
            end;

            if shared.CutsceneEvent then
                local v60, _, _, _, v61 = pcall(shared.CutsceneEvent, {
                    ActualPart = "CamPart",
                    Time = true,
                    NoLerp = true,
                    smooth = true,
                    deletiontime = 20,
                    Char = Char,
                    From = HumanoidRootPart,
                    Offset = u2.CameraOffset,
                    SpecificRig = script.Assets.DeltoidsCam,
                    Anim = u2.CameraAnimation,
                    AnimSent = RealAnim,
                    Bind = Bind,
                    Fov = script.Fovs.Deltoids,
                    TimePosition = RealAnim.TimePosition
                });
                u29 = v60 and v61;

                if u29 then
                    local MarkerReachedSignal = u29:GetMarkerReachedSignal("bump");
                    table.insert(u27, MarkerReachedSignal:Connect(flash));
                end;
            end;

            local function introTime() -- Line: 355
                -- upvalues: RealAnim (copy)
                return RealAnim.TimePosition;
            end;

            u39 = localSound(u2.Sounds.Vocals, false, introTime);
            local u62 = localSound(u2.Sounds.Intro, false, introTime);

            local function keep(p63, p64) -- Line: 360
                -- upvalues: u2 (ref)
                if p63 and (p63.Parent and (p63.IsLoaded and (p63.IsPlaying and math.abs(p63.TimePosition - p64) > u2.AudioSync))) then
                    p63.TimePosition = p64;
                end;
            end;

            table.insert(u27, RunService.Heartbeat:Connect(function() -- Line: 365
                -- upvalues: RealAnim (copy), u33 (ref), u2 (ref), drop (copy), musicAt (copy), u39 (ref), u62 (copy)
                if not RealAnim.IsPlaying then
                    return;
                end;

                local TimePosition = RealAnim.TimePosition;

                if not u33 and u2.FirstBump <= TimePosition then
                    drop();
                end;

                if u33 then
                    local v65 = u33;
                    local v66 = musicAt(TimePosition);
                    local v67 = math.max(0, v66) % u2.Sounds.Loop.Length;

                    if v65 and (v65.Parent and (v65.IsLoaded and (v65.IsPlaying and math.abs(v65.TimePosition - v67) > u2.AudioSync))) then
                        v65.TimePosition = v67;
                    end;
                else
                    local v68 = u39;

                    if v68 and (v68.Parent and (v68.IsLoaded and (v68.IsPlaying and math.abs(v68.TimePosition - TimePosition) > u2.AudioSync))) then
                        v68.TimePosition = TimePosition;
                    end;

                    local v69 = u62;

                    if v69 and (v69.Parent and (v69.IsLoaded and (v69.IsPlaying and math.abs(v69.TimePosition - TimePosition) > u2.AudioSync))) then
                        v69.TimePosition = TimePosition;
                    end;
                end;
            end));
            table.insert(u27, RealAnim.Stopped:Connect(function() -- Line: 381
                -- upvalues: u28 (ref), Bind (copy), findTrack (ref), u20 (copy), u2 (ref), startLoop (copy), RunService (ref)
                local v70 = os.clock() + 1;

                while not (u28 or (not Bind:IsDescendantOf(game) or os.clock() >= v70)) do
                    if findTrack(u20, u2.WalkAnimation) then
                        return startLoop();
                    end;

                    RunService.Heartbeat:Wait();
                end;
            end));
        end
    };
end;