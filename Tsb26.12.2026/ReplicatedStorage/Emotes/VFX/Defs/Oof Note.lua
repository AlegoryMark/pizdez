-- ModuleScript: Oof Note
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Oof Note

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local script = p1.script;
    local realAssets = p1.realAssets;

    return {
        CutsceneData = {
            Anim = 128510051061131,
            From = "HumanoidRootPart",
            ActualPart = "Bone",
            NoLerp = true,
            Time = true,
            Offset = CFrame.new(
                -0.00048828125,
                0,
                0.000064849853515625,
                0.9999995231628418,
                0,
                4.371138828673793e-8,
                0,
                1,
                0,
                -4.3711366970455856e-8,
                0,
                1
            ),
            SpecificRig = realAssets.OofNote.OofNoteCameraRig,
            Fov = script.Fovs.OofNoteFOV
        },

        Startup = function(u2) -- Line: 15, Name: Startup
            -- upvalues: realAssets (copy), script (copy)
            local u3 = realAssets.OofNote.FX:Clone();
            u3.Name = "OofNoteVFX";
            u3:SetAttribute("DelayDeletion", 3);
            local CFrame2 = u2.Char.HumanoidRootPart.CFrame;

            for _, child in ipairs(u3:GetChildren()) do
                child.CFrame = CFrame2 * child:GetAttribute("Offset");
            end;

            u3.Parent = workspace.Thrown;
            table.insert(u2.cleanup, u3);
            local LocalPlayer = game:GetService("Players").LocalPlayer;
            local Character = LocalPlayer.Character;
            local u4 = nil;
            local u5;

            if Character and (Character == u2.Char or (Character == u2.targChar or Character == u2.CutsceneBind)) then
                u5 = Instance.new("Sound");
                u5.Name = "OofNoteCutsceneAudio";
                u5.SoundId = "rbxassetid://112690935459294";
                u5.Volume = 1;
                u5.SoundGroup = game:GetService("SoundService"):FindFirstChild("Sounds");
                u5.Parent = LocalPlayer:WaitForChild("PlayerGui");
                u5.TimePosition = u2.RealAnim.TimePosition;
                u5:Play();
                table.insert(u2.cleanup, u5);

                if not u5.IsLoaded then
                    table.insert(u2.cleanup, u5.Loaded:Connect(function() -- Line: 37
                        -- upvalues: u5 (ref), u2 (copy)
                        if u5.Parent then
                            u5.TimePosition = u2.RealAnim.TimePosition;
                        end;
                    end));
                end;
            else
                u5 = nil;
            end;

            local OofNoteCameraRig = u2.Char:FindFirstChild("OofNoteCameraRig");
            local u6 = nil;

            if OofNoteCameraRig then
                local v7 = OofNoteCameraRig:FindFirstChildOfClass("AnimationController");

                if v7 then
                    u6 = v7:GetPlayingAnimationTracks()[1];
                end;
            end;

            local u8 = nil;
            local u9 = nil;
            local u10 = {};
            local u11 = { "RightHandle", "LeftHandle", "medal", "Feather", "Ink", "Roblox Chair", "Truck", "computer", "OofNoteDesk" };
            local u12 = { { 231, "SwipeEmit1" }, { 233, "Paper", 3 }, { 389, "SwipeEmit2" }, { 390, "Paper", 3 }, { 552, "SwipeEmit1" }, { 599, "CarHit" }, { 602, "CarHit", 2 } };
            local u13 = 1;
            local u14 = false;
            local u15 = false;

            local function close() -- Line: 53
                -- upvalues: u14 (ref), u5 (ref), u4 (ref), u8 (ref), u3 (copy), u11 (copy), u2 (copy)
                if u14 then
                    return;
                end;

                u14 = true;

                if u5 and not u4 then
                    u5:Destroy();
                end;

                if u8 then
                    u8:Stop(0);
                end;

                local v16 = { u3 };

                for _, v in ipairs(u11) do
                    local v17 = u2.Char:FindFirstChild(v);

                    if v17 then
                        table.insert(v16, v17);
                    end;
                end;

                for _, v in ipairs(v16) do
                    for _, descendant in ipairs(v:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") or (descendant:IsA("Trail") or descendant:IsA("Beam")) then
                            descendant.Enabled = false;
                        end;
                    end;
                end;
            end;

            table.insert(u2.cleanup, u2.RealAnim.Stopped:Once(close));

            if u2.Bind then
                table.insert(u2.cleanup, u2.Bind.AncestryChanged:Connect(function() -- Line: 71
                    -- upvalues: u2 (copy), close (copy)
                    if not u2.Bind:IsDescendantOf(workspace) then
                        close();
                    end;
                end));
            end;

            local cleanup = u2.cleanup;
            local RenderStepped = game:GetService("RunService").RenderStepped;
            table.insert(cleanup, RenderStepped:Connect(function() -- Line: 75
                -- upvalues: u14 (ref), u2 (copy), u5 (ref), u4 (ref), OofNoteCameraRig (ref), u6 (ref), u11 (copy), u10 (copy), u12 (copy), u13 (ref), u3 (copy), u15 (ref), script (ref), CFrame2 (copy), u8 (ref), u9 (ref)
                if u14 then
                    return;
                end;

                local TimePosition = u2.RealAnim.TimePosition;
                local v18 = TimePosition * 60 + 0.001;

                if u5 and not (u4 or (u2.RealAnim.Length <= 0 or u2.RealAnim.Length - 0.15 > TimePosition)) then
                    u4 = true;
                    local table_find_ret = table.find(u2.cleanup, u5);

                    if table_find_ret then
                        table.remove(u2.cleanup, table_find_ret);
                    end;

                    game:GetService("Debris"):AddItem(u5, math.max(u5.TimeLength - u5.TimePosition, 0) + 0.5);
                end;

                if not OofNoteCameraRig then
                    OofNoteCameraRig = u2.Char:FindFirstChild("OofNoteCameraRig");
                end;

                if OofNoteCameraRig and not u6 then
                    local v19 = OofNoteCameraRig:FindFirstChildOfClass("AnimationController");

                    if v19 then
                        for _, v in ipairs(v19:GetPlayingAnimationTracks()) do
                            if v.Animation.AnimationId == "rbxassetid://128510051061131" then
                                u6 = v;
                                break;
                            end;
                        end;
                    end;
                end;

                for _, v in ipairs(u11) do
                    local v20 = u2.Char:FindFirstChild(v);

                    if v20 and not u10[v20] then
                        u10[v20] = true;

                        for _, descendant in ipairs(v20:GetDescendants()) do
                            if descendant:GetAttribute("OofNoteEnabled") ~= nil then
                                descendant.Enabled = descendant:GetAttribute("OofNoteEnabled");
                            end;
                        end;
                    end;
                end;

                local Feather = u2.Char:FindFirstChild("Feather");

                if Feather then
                    Feather = Feather:FindFirstChild("PartTip", true);
                end;

                if Feather then
                    local Light = Feather:FindFirstChild("Light");
                    local Ink = Feather:FindFirstChild("Ink");

                    if Light then
                        Light.Enabled = (v18 >= 222 and v18 < 268 or v18 >= 372 and v18 < 415) and true or v18 >= 548;
                    end;

                    if Ink then
                        local v21;

                        if v18 < 222 or v18 >= 268 and v18 < 372 then
                            v21 = true;
                        elseif v18 >= 415 then
                            v21 = v18 < 548;
                        else
                            v21 = false;
                        end;

                        Ink.Enabled = v21;
                    end;
                end;

                while u12[u13] and u12[u13][1] <= v18 do
                    local v22 = u12[u13];

                    if v22[2] == "Paper" then
                        local OofNoteDesk = u2.Char:FindFirstChild("OofNoteDesk");

                        if OofNoteDesk then
                            OofNoteDesk = OofNoteDesk:FindFirstChildWhichIsA("ParticleEmitter", true);
                        end;

                        if OofNoteDesk then
                            shared.smartEmit(OofNoteDesk, v22[3]);
                        end;
                    else
                        for _, descendant in ipairs(u3[v22[2]]:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                shared.smartEmit(descendant, v22[3] or (descendant:GetAttribute("EmitCount") or 1));
                            end;
                        end;
                    end;

                    u13 = u13 + 1;
                end;

                if not (u15 or (v18 < 599 or not (u2.targChar and u2.targChar:FindFirstChild("Torso")))) then
                    u15 = true;
                    local HumanoidRootPart = u2.Char:FindFirstChild("HumanoidRootPart");
                    local v23, u24, u25 = require(script.VfxMods.KillHandoff)(u2.targChar, nil, HumanoidRootPart and HumanoidRootPart.CFrame or u2.targChar.Torso.CFrame, u2.Char, CFrame2.RightVector * 140 + Vector3.new(0, 80, 0), CFrame2:VectorToWorldSpace(Vector3.new(2, 3, 14)));
                    v23();
                    local os_clock_ret = os.clock();
                    local u26 = nil;
                    u26 = game:GetService("RunService").RenderStepped:Connect(function(p27) -- Line: 129
                        -- upvalues: u24 (copy), os_clock_ret (copy), u26 (ref), u25 (copy)
                        if u24(p27) or os.clock() - os_clock_ret > 2 then
                            u26:Disconnect();
                            u25();
                        end;
                    end);
                end;

                if not u8 and (u2.targChar and u2.targChar:FindFirstChildOfClass("Humanoid")) then
                    for _, v in ipairs(u2.targChar.Humanoid:GetPlayingAnimationTracks()) do
                        if v.Animation.AnimationId == "rbxassetid://82078100406951" then
                            u8 = v;
                            break;
                        end;
                    end;
                end;

                if u8 and (u8.Length > 0 and u8.Length - 0.1 <= TimePosition) then
                    u8.Looped = false;
                    u8:AdjustSpeed(0);
                    u8.TimePosition = math.min(TimePosition, u8.Length - 0.00001);
                end;

                if not u9 then
                    for _, child in ipairs((u2.Char:FindFirstChild("Torso") or u2.Char.HumanoidRootPart):GetChildren()) do
                        if child:IsA("Sound") and (child.SoundId == "rbxassetid://112690935459294" and (child.IsLoaded and child.IsPlaying)) then
                            child.TimePosition = TimePosition;
                            u9 = true;
                            break;
                        end;
                    end;
                end;

                if OofNoteCameraRig and (OofNoteCameraRig.Parent and (u6 and u6.Length > 0)) then
                    local v28 = u6.Length - 0.1 <= TimePosition;
                    OofNoteCameraRig:SetAttribute("AnimSpeedAdjustment", v28 and 0 or u2.RealAnim.Speed);

                    if v28 or math.abs(u6.TimePosition - TimePosition) > 0.016666666666666666 then
                        if v28 then
                            u6:AdjustSpeed(0);
                        end;

                        u6.TimePosition = math.min(TimePosition, u6.Length - 0.00001);
                    end;
                end;
            end));
        end
    };
end;