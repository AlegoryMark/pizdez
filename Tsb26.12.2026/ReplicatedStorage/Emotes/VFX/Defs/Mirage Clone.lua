-- ModuleScript: Mirage Clone
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Mirage Clone

-- Decompiled with Potassium's decompiler.

return function(u1) -- Line: 1
    local script = u1.script;
    local RunService = game:GetService("RunService");
    local Players = game:GetService("Players");
    local SoundService = game:GetService("SoundService");
    local Debris = game:GetService("Debris");
    local ContentProvider = game:GetService("ContentProvider");
    local u2 = script.RealAssets["Mirage Clone"];
    local u3 = false;
    task.spawn(function() -- Line: 11
        -- upvalues: u2 (copy), ContentProvider (copy), u3 (ref)
        local v4 = {};
        local v5 = {};

        for _, descendant in ipairs(u2:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") and not v4[descendant.Texture] then
                v4[descendant.Texture] = true;
                table.insert(v5, descendant.Texture);
            end;
        end;

        pcall(ContentProvider.PreloadAsync, ContentProvider, v5);
        u3 = true;
        local v6 = {};

        for _, descendant in ipairs(u2:GetDescendants()) do
            if descendant:IsA("Animation") or (descendant:IsA("Sound") or (descendant:IsA("MeshPart") or (descendant:IsA("Decal") or descendant:IsA("Texture")))) then
                table.insert(v6, descendant);

                if #v6 >= 40 then
                    pcall(ContentProvider.PreloadAsync, ContentProvider, v6);
                    table.clear(v6);
                end;
            end;
        end;

        if #v6 > 0 then
            pcall(ContentProvider.PreloadAsync, ContentProvider, v6);
        end;
    end);

    local function prepareParts(p7) -- Line: 33
        local Descendants = p7:GetDescendants();

        if p7:IsA("BasePart") then
            table.insert(Descendants, p7);
        end;

        for _, v in ipairs(Descendants) do
            if v:IsA("BasePart") then
                v.Anchored = false;
                v.CanCollide = false;
                v.CanTouch = false;
                v.CanQuery = false;
                v.Massless = true;
                v.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
                v.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
            elseif v:IsA("BaseScript") or v:IsA("ModuleScript") then
                v:Destroy();
            end;
        end;
    end;

    local function findTrack(p8, p9) -- Line: 47
        local v10 = "rbxassetid://" .. p9;

        for _, v in ipairs(p8:GetPlayingAnimationTracks()) do
            if v.Animation and v.Animation.AnimationId == v10 then
                return v;
            end;
        end;
    end;

    return {
        CanRotate = true,

        StartupFunction = function(u11) -- Line: 57, Name: StartupFunction
            -- upvalues: Players (copy), u2 (copy), SoundService (copy), Debris (copy), prepareParts (copy), u1 (copy), findTrack (copy), u3 (ref), RunService (copy)
            task.spawn(function() -- Line: 58
                -- upvalues: u11 (copy), Players (ref), u2 (ref), SoundService (ref), Debris (ref), prepareParts (ref), u1 (ref), findTrack (ref), u3 (ref), RunService (ref)
                local Char = u11.Char;
                local targChar = u11.targChar;
                local Bind = u11.Bind;
                local RealAnim = u11.RealAnim;
                local u12;

                if Char then
                    u12 = Char:FindFirstChild("HumanoidRootPart");
                else
                    u12 = Char;
                end;

                local v13;

                if Char then
                    v13 = Char:FindFirstChildOfClass("Humanoid");
                else
                    v13 = Char;
                end;

                if not (u12 and (v13 and (targChar and Bind))) then
                    return;
                end;

                if Bind:GetAttribute("HeadbuttMirageClientActive") then
                    return;
                end;

                Bind:SetAttribute("HeadbuttMirageClientActive", true);

                if not (RealAnim and (RealAnim.IsPlaying and Bind.Parent == Char)) then
                    return;
                end;

                local LocalPlayer = Players.LocalPlayer;
                local u14 = (LocalPlayer.Character == Char or LocalPlayer.Character == targChar) and true or LocalPlayer.Character == u11.CutsceneBind;
                local os_clock_ret = os.clock();
                local u15 = 0;
                local u16 = {};
                local u17 = {};
                local u18 = nil;
                local u19 = nil;
                local u20 = nil;
                local u21 = 0;
                local u22 = {};
                local u23 = false;
                local u24 = false;
                local u25 = false;
                local u26 = false;
                local u27 = {};
                local u28 = false;
                local u29 = false;
                local u30 = nil;
                local u31 = {};

                for _, descendant in ipairs(u2.DecoyEffects:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        u15 = u15 + 1;
                    end;
                end;

                local u32 = u2.Sound:Clone();
                u32.Name = "MirageClone" .. (u14 and "_CutsceneAudio" or "_OutsideAudio");
                u32.Parent = u14 and SoundService or (Char:FindFirstChild("Torso") or u12);
                table.insert(u16, u32);

                local function connect(p33, p34) -- Line: 81
                    -- upvalues: u17 (copy)
                    local v35 = p33:Connect(p34);
                    table.insert(u17, v35);

                    return v35;
                end;

                local function alive() -- Line: 86
                    -- upvalues: u29 (ref), Bind (copy), Char (copy), targChar (copy), RealAnim (copy)
                    local v36 = not u29;

                    if v36 then
                        if Bind.Parent == Char then
                            v36 = Char:IsDescendantOf(workspace) and targChar:IsDescendantOf(workspace) and RealAnim.IsPlaying;
                        else
                            v36 = false;
                        end;
                    end;

                    return v36;
                end;

                local function finish() -- Line: 90
                    -- upvalues: u29 (ref), u17 (copy), u19 (ref), u20 (ref), u21 (ref), RealAnim (copy), u25 (ref), u28 (ref), u32 (copy), u16 (copy), Debris (ref)
                    if u29 then
                        return;
                    end;

                    u29 = true;

                    for _, v in ipairs(u17) do
                        v:Disconnect();
                    end;

                    if u19 then
                        pcall(u19);
                    end;

                    if u20 and u20.Parent then
                        u20:Destroy();
                    end;

                    u21 = math.max(u21, RealAnim.TimePosition);
                    local v37 = u25 and (not u28 and u32.Parent);

                    if v37 then
                        if RealAnim.Length > 0 and u21 >= RealAnim.Length - 0.25 then
                            v37 = u32.TimePosition >= u21 - 0.5;
                        else
                            v37 = false;
                        end;
                    end;

                    for _, v in ipairs(u16) do
                        if v.Parent and (not v37 or v ~= u32) then
                            v:Destroy();
                        end;
                    end;

                    if v37 then
                        u32.Looped = false;
                        u32.PlaybackSpeed = 1;

                        if u32.IsPaused then
                            u32:Resume();
                        end;

                        Debris:AddItem(u32, math.max(u32.TimeLength - u32.TimePosition, 0) + 1);
                    end;
                end;

                local v38 = Bind.AncestryChanged:Connect(function() -- Line: 108
                    -- upvalues: Bind (copy), Char (copy), finish (copy)
                    if Bind.Parent ~= Char then
                        finish();
                    end;
                end);
                table.insert(u17, v38);
                local v39 = RealAnim.Stopped:Connect(finish);
                table.insert(u17, v39);
                local v40 = RealAnim.DidLoop:Connect(finish);
                table.insert(u17, v40);
                local v41 = Char.Destroying:Connect(finish);
                table.insert(u17, v41);
                local v42 = targChar.Destroying:Connect(finish);
                table.insert(u17, v42);
                local v43 = v13.Died:Connect(finish);
                table.insert(u17, v43);
                local v44 = LocalPlayer.CharacterAdded:Connect(finish);
                table.insert(u17, v44);
                local v45 = u32.Ended:Connect(function() -- Line: 115
                    -- upvalues: u28 (ref)
                    u28 = true;
                end);
                table.insert(u17, v45);
                local u46 = u2.Kick:Clone();
                prepareParts(u46);
                local v47 = u2.KickWeld:Clone();
                v47.Part0 = Char["Right Leg"];
                v47.Part1 = u46;
                u46.CFrame = v47.Part0.CFrame * v47.C0 * v47.C1:Inverse();
                v47.Parent = u46;
                u46.Parent = Char;

                for _, descendant in ipairs(u46:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        descendant.Enabled = false;
                    end;
                end;

                table.insert(u16, u46);

                local function pulse(p48, p49) -- Line: 126
                    -- upvalues: u22 (copy)
                    local Descendants = p48:GetDescendants();

                    if p48:IsA("ParticleEmitter") then
                        table.insert(Descendants, p48);
                    end;

                    for _, v in ipairs(Descendants) do
                        if v:IsA("ParticleEmitter") then
                            local v50 = {
                                Object = v,
                                Time = p49 + (v:GetAttribute("EmitDelay") or 0)
                            };
                            local v51;

                            if v:GetAttribute("MirageDecoyEffect") then
                                local v52 = v:GetAttribute("EmitCount") or 1;
                                local math_ceil_ret = math.ceil(v.Rate * 0.1);
                                v51 = math.max(v52, math_ceil_ret) or (v:GetAttribute("EmitCount") or 1);
                            else
                                v51 = v:GetAttribute("EmitCount") or 1;
                            end;

                            v50.Count = v51;
                            table.insert(u22, v50);
                        end;
                    end;
                end;

                local function bindDecoy() -- Line: 139
                    -- upvalues: Bind (copy), u30 (ref), u31 (copy), u27 (copy), u23 (ref), u26 (ref)
                    local MirageDecoy = Bind:FindFirstChild("MirageDecoy");

                    if not (MirageDecoy and (MirageDecoy.Value and MirageDecoy.Value:IsDescendantOf(workspace))) then
                        return;
                    end;

                    u30 = MirageDecoy.Value;

                    for _, descendant in ipairs(u30:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") and (descendant:GetAttribute("MirageDecoyEffect") and not u31[descendant]) then
                            u31[descendant] = true;
                            table.insert(u27, descendant);
                        elseif descendant:GetAttribute("MirageRevealTransparency") ~= nil then
                            if u23 then
                                descendant.Transparency = 1;
                            elseif u26 then
                                descendant.Transparency = descendant:GetAttribute("MirageRevealTransparency");

                                if descendant:IsA("BasePart") then
                                    descendant.LocalTransparencyModifier = 0;
                                end;
                            end;
                        end;
                    end;
                end;

                task.spawn(function() -- Line: 157
                    -- upvalues: u14 (copy), u29 (ref), Bind (copy), Char (copy), targChar (copy), RealAnim (copy), u11 (ref), u12 (copy), u2 (ref), u1 (ref), u19 (ref), u20 (ref), u18 (ref)
                    if u14 then
                        local v53 = not u29;

                        if v53 then
                            if Bind.Parent == Char then
                                v53 = Char:IsDescendantOf(workspace) and targChar:IsDescendantOf(workspace) and RealAnim.IsPlaying;
                            else
                                v53 = false;
                            end;
                        end;

                        if v53 then
                            local u54 = {
                                NoLerp = true,
                                NoFov = true,
                                smooth = true,
                                smoothtime = 0.6,
                                deletiontime = 15,
                                ActualPart = "camera",
                                Time = true,
                                Char = Char,
                                Victim = targChar,
                                CutsceneBind = u11.CutsceneBind,
                                From = u12,
                                AnimSent = RealAnim,
                                Bind = Bind,
                                Offset = u2:GetAttribute("CameraRootOffset"),
                                SpecificRig = u2.CameraRig,
                                Anim = tonumber(u2.CameraAnimation.AnimationId:match("%d+")),
                                TimePosition = RealAnim.TimePosition,
                                CustomSpeed = RealAnim.Speed
                            };
                            local v59, v60, v61, _, v62 = pcall(function() -- Line: 168
                                -- upvalues: u1 (ref), u54 (copy)
                                local v55, v56, v57, v58 = u1.cutsceneEvent(u54);

                                return v55, v56, v57, v58;
                            end);

                            if v59 then
                                u19 = v60;
                                u20 = v61;
                                u18 = v62;
                                local v63 = not u29;

                                if v63 then
                                    if Bind.Parent == Char then
                                        v63 = Char:IsDescendantOf(workspace) and targChar:IsDescendantOf(workspace) and RealAnim.IsPlaying;
                                    else
                                        v63 = false;
                                    end;
                                end;

                                if not v63 then
                                    if v60 then
                                        pcall(v60);
                                    end;

                                    if v61 and v61.Parent then
                                        v61:Destroy();
                                    end;
                                end;
                            else
                                warn("[Mirage Clone] Camera: " .. tostring(v60));
                            end;
                        end;
                    end;
                end);

                local function update() -- Line: 182
                    -- upvalues: u29 (ref), Bind (copy), Char (copy), targChar (copy), RealAnim (copy), os_clock_ret (copy), finish (copy), u21 (ref), u18 (ref), u32 (copy), u28 (ref), u25 (ref), bindDecoy (copy), u30 (ref), findTrack (ref), u24 (ref), pulse (copy), u46 (copy), u27 (copy), u15 (ref), u3 (ref), u26 (ref), u23 (ref), u22 (copy)
                    local v64 = not u29;

                    if v64 then
                        if Bind.Parent == Char then
                            v64 = Char:IsDescendantOf(workspace) and targChar:IsDescendantOf(workspace) and RealAnim.IsPlaying;
                        else
                            v64 = false;
                        end;
                    end;

                    if not v64 or os.clock() - os_clock_ret > 15 then
                        finish();

                        return;
                    end;

                    local TimePosition = RealAnim.TimePosition;

                    if RealAnim.Length > 0 and (u21 >= RealAnim.Length - 0.25 and TimePosition < u21 - 0.25) then
                        finish();

                        return;
                    end;

                    u21 = math.max(u21, TimePosition);

                    if u18 and u18.IsPlaying then
                        u18:AdjustSpeed(RealAnim.Speed);

                        if u18.Length > 0 and (TimePosition < u18.Length - 0.05 and math.abs(u18.TimePosition - TimePosition) > 0.05) then
                            u18.TimePosition = TimePosition;
                        end;
                    end;

                    if u32.IsLoaded and (not u28 and u32.TimeLength > 0) then
                        local math_max_ret = math.max(RealAnim.Speed, 0);

                        if TimePosition < u32.TimeLength then
                            if u25 or math_max_ret <= 0 then
                                if u25 then
                                    if math_max_ret == 0 and u32.Playing then
                                        u32:Pause();
                                    elseif math_max_ret > 0 then
                                        if u32.IsPaused then
                                            u32:Resume();
                                        end;

                                        u32.PlaybackSpeed = math_max_ret;

                                        if u32.Playing and math.abs(u32.TimePosition - TimePosition) > 0.12 then
                                            u32.TimePosition = TimePosition;
                                        end;
                                    end;
                                end;
                            else
                                u32.TimePosition = TimePosition;
                                u32.PlaybackSpeed = math_max_ret;
                                u32:Play();
                                u25 = true;
                            end;
                        end;
                    end;

                    bindDecoy();

                    if u30 and TimePosition >= 5.1 then
                        local v65 = u30:FindFirstChildOfClass("Humanoid");

                        if v65 then
                            v65 = findTrack(v65, 111106912059276);
                        end;

                        if v65 then
                            v65:AdjustSpeed(0);
                            v65.TimePosition = 5.2;
                        end;
                    end;

                    if not u24 and TimePosition >= 4 then
                        u24 = true;

                        if TimePosition - 4 < 0.25 then
                            pulse(u46, 4);
                        end;
                    end;

                    local v66 = u30;

                    if v66 then
                        if #u27 == u15 then
                            v66 = u3;
                        else
                            v66 = false;
                        end;
                    end;

                    if v66 and (not u26 and TimePosition < 5.233333333333333) then
                        u26 = true;

                        for _, descendant in ipairs(u30:GetDescendants()) do
                            local Attribute = descendant:GetAttribute("MirageRevealTransparency");

                            if Attribute ~= nil then
                                descendant.Transparency = Attribute;

                                if descendant:IsA("BasePart") then
                                    descendant.LocalTransparencyModifier = 0;
                                end;
                            end;
                        end;

                        for _, v in ipairs(u27) do
                            pulse(v, TimePosition);
                        end;

                        Bind:SetAttribute("MirageSpawnBurstTime", TimePosition);
                        Bind:SetAttribute("MirageEffectCount", #u27);
                    end;

                    if v66 and (not u23 and TimePosition >= 5.233333333333333) then
                        u23 = true;

                        for _, v in ipairs(u27) do
                            pulse(v, TimePosition);
                        end;

                        Bind:SetAttribute("MirageDissolveBurstTime", TimePosition);

                        for _, descendant in ipairs(u30:GetDescendants()) do
                            if descendant:GetAttribute("MirageRevealTransparency") ~= nil then
                                descendant.Transparency = 1;
                            end;
                        end;
                    end;

                    for _, v in ipairs(u22) do
                        if not v.Done and v.Time <= TimePosition then
                            v.Done = true;

                            if v.Object.Parent and TimePosition - v.Time < 0.25 then
                                v.Object:Emit(v.Count);
                            end;
                        end;
                    end;
                end;

                local v67 = RunService.Heartbeat:Connect(update);
                table.insert(u17, v67);
                update();
            end);
        end
    };
end;