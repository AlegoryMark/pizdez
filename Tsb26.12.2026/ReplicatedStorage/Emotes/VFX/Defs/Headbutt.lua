-- ModuleScript: Headbutt
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Headbutt

-- Decompiled with Potassium's decompiler.

return function(u1) -- Line: 1
    local script = u1.script;
    local RunService = game:GetService("RunService");
    local Players = game:GetService("Players");
    local SoundService = game:GetService("SoundService");
    local Debris = game:GetService("Debris");
    local ContentProvider = game:GetService("ContentProvider");
    local Headbutt = script.RealAssets.Headbutt;
    local u2 = nil;
    local u3 = nil;
    task.spawn(function() -- Line: 11
        -- upvalues: Headbutt (copy), ContentProvider (copy)
        local v4 = {};

        for _, descendant in ipairs(Headbutt:GetDescendants()) do
            if descendant:IsA("Animation") or (descendant:IsA("Sound") or (descendant:IsA("MeshPart") or (descendant:IsA("Decal") or descendant:IsA("Texture")))) then
                table.insert(v4, descendant);

                if #v4 >= 40 then
                    pcall(ContentProvider.PreloadAsync, ContentProvider, v4);
                    table.clear(v4);
                end;
            end;
        end;

        if #v4 > 0 then
            pcall(ContentProvider.PreloadAsync, ContentProvider, v4);
        end;
    end);

    local function showBlackout(p5) -- Line: 24
        -- upvalues: Players (copy), u3 (ref)
        local LocalPlayer = Players.LocalPlayer;

        if not LocalPlayer or LocalPlayer.Character ~= p5 then
            return;
        end;

        if u3 and u3.Parent then
            return;
        end;

        local ScreenGui = Instance.new("ScreenGui");
        ScreenGui.Name = "HeadbuttVictimBlackout";
        ScreenGui.IgnoreGuiInset = true;
        ScreenGui.ResetOnSpawn = false;
        ScreenGui.DisplayOrder = 2147483647;
        ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Global;
        local Frame = Instance.new("Frame");
        Frame.Name = "Black";
        Frame.Size = UDim2.fromScale(1, 1);
        Frame.BackgroundColor3 = Color3.new(0, 0, 0);
        Frame.BackgroundTransparency = 0;
        Frame.BorderSizePixel = 0;
        Frame.Active = false;
        Frame.Parent = ScreenGui;
        u3 = ScreenGui;
        LocalPlayer.CharacterAdded:Once(function() -- Line: 43
            -- upvalues: ScreenGui (copy), u3 (ref)
            ScreenGui:Destroy();

            if u3 == ScreenGui then
                u3 = nil;
            end;
        end);
        ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui");
    end;

    local function cameraPose(p6) -- Line: 49
        -- upvalues: u2 (ref), Headbutt (copy)
        if not u2 then
            u2 = Headbutt.CameraPoses:GetChildren();
            table.sort(u2, function(p7, p8) -- Line: 52
                return p7:GetAttribute("Time") < p8:GetAttribute("Time");
            end);
        end;

        if p6 <= u2[1]:GetAttribute("Time") then
            return u2[1].Value;
        end;

        local v9 = #u2;
        local v10 = 1;

        while v10 < v9 do
            local math_floor_ret = math.floor((v10 + v9 + 1) / 2);

            if u2[math_floor_ret]:GetAttribute("Time") <= p6 then
                v10 = math_floor_ret;
            else
                v9 = math_floor_ret - 1;
            end;
        end;

        local v11 = u2[v10];
        local v12 = u2[math.min(v10 + 1, #u2)];
        local Attribute = v11:GetAttribute("Time");
        local Attribute2 = v12:GetAttribute("Time");

        if Attribute == Attribute2 then
            return v11.Value;
        end;

        return v11.Value:Lerp(v12.Value, (math.clamp((p6 - Attribute) / (Attribute2 - Attribute), 0, 1)));
    end;

    return {
        CanRotate = true,

        StartupFunction = function(u13) -- Line: 67, Name: StartupFunction
            -- upvalues: Players (copy), Headbutt (copy), SoundService (copy), Debris (copy), cameraPose (copy), u1 (copy), showBlackout (copy), RunService (copy)
            task.spawn(function() -- Line: 68
                -- upvalues: u13 (copy), Players (ref), Headbutt (ref), SoundService (ref), Debris (ref), cameraPose (ref), u1 (ref), showBlackout (ref), RunService (ref)
                local Char = u13.Char;
                local targChar = u13.targChar;
                local Bind = u13.Bind;
                local RealAnim = u13.RealAnim;
                local u14;

                if Char then
                    u14 = Char:FindFirstChild("HumanoidRootPart");
                else
                    u14 = Char;
                end;

                local v15;

                if Char then
                    v15 = Char:FindFirstChildOfClass("Humanoid");
                else
                    v15 = Char;
                end;

                if not (u14 and (v15 and (targChar and Bind))) then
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
                local u16 = (LocalPlayer.Character == Char or LocalPlayer.Character == targChar) and true or LocalPlayer.Character == u13.CutsceneBind;
                local u17 = LocalPlayer.Character == targChar and true or LocalPlayer.Character == u13.CutsceneBind;
                local Character = LocalPlayer.Character;
                local u18 = {};
                local u19 = {};
                local u20 = {};
                local u21 = false;
                local u22 = nil;
                local u23 = nil;
                local u24 = nil;
                local os_clock_ret = os.clock();
                local u25 = false;
                local u26 = false;
                local u27 = 0;
                local u28 = Headbutt.Sound:Clone();
                u28.Name = "Headbutt" .. (u16 and "_CutsceneAudio" or "_OutsideAudio");
                u28.Parent = u16 and SoundService or (Char:FindFirstChild("Torso") or u14);
                table.insert(u19, u28);

                local function connect(p29, p30) -- Line: 87
                    -- upvalues: u18 (copy)
                    local v31 = p29:Connect(p30);
                    table.insert(u18, v31);

                    return v31;
                end;

                local function alive() -- Line: 92
                    -- upvalues: u21 (ref), Bind (copy), Char (copy), targChar (copy), RealAnim (copy)
                    local v32 = not u21;

                    if v32 then
                        if Bind.Parent == Char then
                            v32 = Char:IsDescendantOf(workspace) and targChar:IsDescendantOf(workspace) and RealAnim.IsPlaying;
                        else
                            v32 = false;
                        end;
                    end;

                    return v32;
                end;

                local function finish() -- Line: 96
                    -- upvalues: u21 (ref), u18 (copy), u22 (ref), u23 (ref), u20 (copy), u27 (ref), RealAnim (copy), u25 (ref), u26 (ref), u28 (copy), u19 (copy), Debris (ref)
                    if u21 then
                        return;
                    end;

                    u21 = true;

                    for _, v in ipairs(u18) do
                        v:Disconnect();
                    end;

                    if u22 then
                        pcall(u22);
                    end;

                    if u23 and u23.Parent then
                        u23:Destroy();
                    end;

                    for i, v in pairs(u20) do
                        if i.Parent then
                            i.LocalTransparencyModifier = v;
                        end;
                    end;

                    u27 = math.max(u27, RealAnim.TimePosition);
                    local v33 = u25 and (not u26 and u28.Parent);

                    if v33 then
                        if RealAnim.Length > 0 and u27 >= RealAnim.Length - 0.25 then
                            v33 = u28.TimePosition >= u27 - 0.5;
                        else
                            v33 = false;
                        end;
                    end;

                    for _, v in ipairs(u19) do
                        if v.Parent and (not v33 or v ~= u28) then
                            v:Destroy();
                        end;
                    end;

                    if v33 then
                        u28.Looped = false;
                        u28.PlaybackSpeed = 1;

                        if u28.IsPaused then
                            u28:Resume();
                        end;

                        Debris:AddItem(u28, math.max(u28.TimeLength - u28.TimePosition, 0) + 1);
                    end;
                end;

                local v34 = Bind.AncestryChanged:Connect(function() -- Line: 117
                    -- upvalues: Bind (copy), Char (copy), finish (copy)
                    if Bind.Parent ~= Char then
                        finish();
                    end;
                end);
                table.insert(u18, v34);
                local v35 = RealAnim.Stopped:Connect(finish);
                table.insert(u18, v35);
                local v36 = RealAnim.DidLoop:Connect(finish);
                table.insert(u18, v36);
                local v37 = Char.Destroying:Connect(finish);
                table.insert(u18, v37);
                local v38 = targChar.Destroying:Connect(finish);
                table.insert(u18, v38);
                local v39 = v15.Died:Connect(finish);
                table.insert(u18, v39);
                local v40 = LocalPlayer.CharacterAdded:Connect(finish);
                table.insert(u18, v40);
                local v41 = u28.Ended:Connect(function() -- Line: 124
                    -- upvalues: u26 (ref)
                    u26 = true;
                end);
                table.insert(u18, v41);

                if u16 then
                    local Head = targChar:FindFirstChild("Head");

                    for _, descendant in ipairs(targChar:GetDescendants()) do
                        if descendant:IsA("BasePart") and (descendant == Head or descendant:FindFirstAncestorWhichIsA("Accessory")) then
                            u20[descendant] = descendant.LocalTransparencyModifier;
                            descendant.LocalTransparencyModifier = 1;
                        end;
                    end;
                end;

                task.spawn(function() -- Line: 134
                    -- upvalues: u16 (copy), u21 (ref), Bind (copy), Char (copy), targChar (copy), RealAnim (copy), u13 (ref), u14 (copy), Headbutt (ref), cameraPose (ref), u1 (ref), u22 (ref), u23 (ref), u24 (ref)
                    if u16 then
                        local v42 = not u21;

                        if v42 then
                            if Bind.Parent == Char then
                                v42 = Char:IsDescendantOf(workspace) and targChar:IsDescendantOf(workspace) and RealAnim.IsPlaying;
                            else
                                v42 = false;
                            end;
                        end;

                        if v42 then
                            local u43 = {
                                NoLerp = true,
                                NoFov = true,
                                smooth = true,
                                smoothtime = 0.6,
                                deletiontime = 15,
                                ActualPart = "CamPart",
                                Time = true,
                                Char = Char,
                                Victim = targChar,
                                CutsceneBind = u13.CutsceneBind,
                                From = u14,
                                AnimSent = RealAnim,
                                Bind = Bind,
                                Offset = CFrame.identity,
                                SpecificRig = Headbutt.CameraRig,
                                Anim = tonumber(Headbutt.PlayerAnimation.AnimationId:match("%d+")),
                                TimePosition = RealAnim.TimePosition,
                                CustomSpeed = RealAnim.Speed,

                                CameraOverride = function() -- Line: 144, Name: CameraOverride
                                    -- upvalues: u14 (ref), cameraPose (ref), RealAnim (ref)
                                    return u14.CFrame * cameraPose(RealAnim.TimePosition);
                                end
                            };
                            local v48, v49, v50, _, v51 = pcall(function() -- Line: 148
                                -- upvalues: u1 (ref), u43 (copy)
                                local v44, v45, v46, v47 = u1.cutsceneEvent(u43);

                                return v44, v45, v46, v47;
                            end);

                            if v48 then
                                u22 = v49;
                                u23 = v50;
                                u24 = v51;
                                local v52 = not u21;

                                if v52 then
                                    if Bind.Parent == Char then
                                        v52 = Char:IsDescendantOf(workspace) and targChar:IsDescendantOf(workspace) and RealAnim.IsPlaying;
                                    else
                                        v52 = false;
                                    end;
                                end;

                                if not v52 then
                                    if v49 then
                                        pcall(v49);
                                    end;

                                    if v50 and v50.Parent then
                                        v50:Destroy();
                                    end;
                                end;
                            else
                                warn("[Headbutt] Camera: " .. tostring(v49));
                            end;
                        end;
                    end;
                end);

                local function update() -- Line: 162
                    -- upvalues: u21 (ref), Bind (copy), Char (copy), targChar (copy), RealAnim (copy), os_clock_ret (copy), finish (copy), u27 (ref), u24 (ref), u28 (copy), u26 (ref), u25 (ref), u17 (copy), showBlackout (ref), Character (copy)
                    local v53 = not u21;

                    if v53 then
                        if Bind.Parent == Char then
                            v53 = Char:IsDescendantOf(workspace) and targChar:IsDescendantOf(workspace) and RealAnim.IsPlaying;
                        else
                            v53 = false;
                        end;
                    end;

                    if not v53 or os.clock() - os_clock_ret > 15 then
                        finish();

                        return;
                    end;

                    local TimePosition = RealAnim.TimePosition;

                    if RealAnim.Length > 0 and (u27 >= RealAnim.Length - 0.25 and TimePosition < u27 - 0.25) then
                        finish();

                        return;
                    end;

                    u27 = math.max(u27, TimePosition);

                    if u24 and u24.IsPlaying then
                        u24:AdjustSpeed(RealAnim.Speed);

                        if u24.Length > 0 and (TimePosition < u24.Length - 0.05 and math.abs(u24.TimePosition - TimePosition) > 0.05) then
                            u24.TimePosition = TimePosition;
                        end;
                    end;

                    if u28.IsLoaded and (not u26 and u28.TimeLength > 0) then
                        local math_max_ret = math.max(RealAnim.Speed, 0);

                        if TimePosition < u28.TimeLength then
                            if u25 or math_max_ret <= 0 then
                                if u25 then
                                    if math_max_ret == 0 and u28.Playing then
                                        u28:Pause();
                                    elseif math_max_ret > 0 then
                                        if u28.IsPaused then
                                            u28:Resume();
                                        end;

                                        u28.PlaybackSpeed = math_max_ret;

                                        if u28.Playing and math.abs(u28.TimePosition - TimePosition) > 0.12 then
                                            u28.TimePosition = TimePosition;
                                        end;
                                    end;
                                end;
                            else
                                u28.TimePosition = TimePosition;
                                u28.PlaybackSpeed = math_max_ret;
                                u28:Play();
                                u25 = true;
                            end;
                        end;
                    end;

                    if u17 and TimePosition >= 2.716666666666667 then
                        showBlackout(Character);
                    end;
                end;

                local v54 = RunService.Heartbeat:Connect(update);
                table.insert(u18, v54);
                update();
            end);
        end
    };
end;