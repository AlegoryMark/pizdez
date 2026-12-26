-- ModuleScript: Paw
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Paw

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local script = p1.script;
    local realAssets = p1.realAssets;

    return {
        CutsceneData = {
            Anim = 109868705538947,
            From = "HumanoidRootPart",
            ActualPart = "camera",
            NoLerp = true,
            Time = true,
            Offset = CFrame.Angles(0, 3.141592653589793, 0),
            SpecificRig = realAssets.Paw.PawCameraRig,
            Fov = script.Fovs.PawFOV
        },

        Startup = function(u2) -- Line: 15, Name: Startup
            -- upvalues: realAssets (copy)
            local Paw = realAssets.Paw;
            local u3 = Paw.FX:Clone();
            u3.Name = "PawVFX";
            u3:SetAttribute("DelayDeletion", 3.4);
            local CFrame2 = u2.Char.HumanoidRootPart.CFrame;

            for _, child in ipairs(u3:GetChildren()) do
                child.CFrame = CFrame2 * child:GetAttribute("Offset");
            end;

            u3.Parent = workspace.Thrown;
            table.insert(u2.cleanup, u3);
            local u4 = {};

            for _, child in ipairs(Paw.BodyFX:GetChildren()) do
                local v5 = u2.Char:FindFirstChild(child.Name);

                if v5 then
                    for _, child2 in ipairs(child:GetChildren()) do
                        local v6 = child2:Clone();
                        v6.Parent = v5;
                        table.insert(u4, v6);
                        table.insert(u2.cleanup, v6);
                    end;
                end;
            end;

            local u7 = Paw.Hurt:Clone();
            u7.Adornee = u2.targChar;
            u7.Parent = u3;
            local v8 = (game.Players.LocalPlayer.Character == u2.Char or game.Players.LocalPlayer.Character == u2.targChar) and true or game.Players.LocalPlayer.Character == u2.CutsceneBind;
            local u9;

            if v8 then
                u9 = u2.Char:FindFirstChild("PawCameraRig");
            else
                u9 = v8;
            end;

            local u10 = nil;
            local u11 = nil;
            local u12 = nil;

            if u9 then
                local v13 = u9:FindFirstChildOfClass("AnimationController");

                if v13 then
                    u10 = v13:GetPlayingAnimationTracks()[1];
                end;
            end;

            local u14, u15, u16;

            if v8 then
                u14 = Paw.ImpactDark:Clone();
                u14.Name = "PawImpactDark";
                u14.Parent = game.Lighting;
                table.insert(u2.cleanup, u14);
                u15 = Instance.new("ColorCorrectionEffect");
                u15.Name = "PawImpactFrame";
                u15.Saturation = -1;
                u15.Enabled = false;
                u15.Parent = game.Lighting;
                table.insert(u2.cleanup, u15);
                local ScreenGui = Instance.new("ScreenGui");
                ScreenGui.Name = "PawVignette";
                ScreenGui.IgnoreGuiInset = true;
                ScreenGui.ResetOnSpawn = false;
                ScreenGui.DisplayOrder = 100;
                u16 = Instance.new("ImageLabel");
                u16.Name = "Vignette";
                u16.BackgroundTransparency = 1;
                u16.Size = UDim2.fromScale(1, 1);
                u16.Image = "rbxassetid://4764912210";
                u16.ImageTransparency = 1;
                u16.Parent = ScreenGui;
                ScreenGui.Parent = game.Players.LocalPlayer.PlayerGui;
                table.insert(u2.cleanup, ScreenGui);
            else
                u14 = nil;
                u15 = nil;
                u16 = nil;
            end;

            local function sample(p17, p18) -- Line: 81
                for i = 2, #p17 do
                    if p18 < p17[i][1] then
                        local v19 = p17[i - 1];
                        local v20 = p17[i];
                        local math_clamp_ret = math.clamp((p18 - v19[1]) / (v20[1] - v19[1]), 0, 1);

                        if typeof(v19[2]) == "Color3" then
                            return v19[2]:Lerp(v20[2], math_clamp_ret);
                        end;

                        return v19[2] + (v20[2] - v19[2]) * math_clamp_ret;
                    end;

                    local _ = i;
                end;

                return p17[#p17][2];
            end;

            local u21 = { { 0, 1 }, { 23, 1 }, { 26, 0.6 }, { 41, 1 } };
            local u22 = { { 0, 1 }, { 314, 0 }, { 383, 0 }, { 435, 1 } };
            local u23 = { { 0, 1 }, { 400, 1 }, { 404, 0.8 }, { 436, 1 } };
            local u24 = {
                B1 = { { 0, 5 }, { 314, 5 }, { 335, 5 }, { 392, -6 } },
                B2 = { { 0, 6 }, { 314, 6 }, { 337, 6 }, { 390, -7 } },
                B3 = { { 0, 7 }, { 316, 7 }, { 338, 7 }, { 387, -12 } }
            };
            local u25 = { { 0, 1 }, { 22, 1 }, { 27, 0 }, { 83, 0 }, { 310, 0 }, { 365, 0 }, { 403, 0 }, { 410, 0 }, { 497, 1 } };
            local Color3_new_ret = Color3.new(0, 0, 0);
            local Color3_new_ret2 = Color3.new(0.427450980392, 0.427450980392, 0.427450980392);
            local u26 = {
                { 0, Color3_new_ret },
                { 22, Color3_new_ret },
                { 27, Color3.new(1, 0, 0) },
                { 83, Color3_new_ret },
                { 310, Color3_new_ret },
                { 365, Color3_new_ret2 },
                { 403, Color3_new_ret2 },
                { 410, Color3.new(1, 0.269354104996, 0.172549019608) },
                { 497, Color3_new_ret }
            };

            local function enable(p27, p28, p29) -- Line: 107
                if not p27 then
                    return;
                end;

                for _, descendant in ipairs(p27:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") or p29 and descendant:IsA("Beam") then
                        descendant.Enabled = p28;
                    end;
                end;
            end;

            local u30 = { { 26, "VictimGroundHit" }, { 180, "GloveDown1" }, { 240, "GloveDown1" }, { 314, "Wink" }, { 414, "Vanish" } };
            local u31 = 1;
            local u32 = false;

            local function close() -- Line: 116
                -- upvalues: u32 (ref), u11 (ref), enable (copy), u3 (copy), u4 (copy), u9 (copy), u2 (copy)
                if u32 then
                    return;
                end;

                u32 = true;

                if u11 then
                    u11:Stop(0);
                end;

                enable(u3, false, true);

                for _, v in ipairs(u4) do
                    v.Enabled = false;
                end;

                enable(u9, false, true);
                local v33 = u2.Char:FindFirstChild("Gloves Revisi");

                if not v33 then
                    return;
                end;

                for _, descendant in ipairs(v33:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        descendant.Enabled = false;
                    end;
                end;
            end;

            table.insert(u2.cleanup, u2.RealAnim.Stopped:Once(close));

            if u2.Bind then
                table.insert(u2.cleanup, u2.Bind.AncestryChanged:Connect(function() -- Line: 128
                    -- upvalues: u2 (copy), close (copy)
                    if not u2.Bind:IsDescendantOf(workspace) then
                        close();
                    end;
                end));
            end;

            local cleanup = u2.cleanup;
            local RenderStepped = game:GetService("RunService").RenderStepped;
            table.insert(cleanup, RenderStepped:Connect(function() -- Line: 133
                -- upvalues: u32 (ref), u2 (copy), u11 (ref), u12 (ref), u30 (copy), u31 (ref), u3 (copy), u4 (copy), sample (copy), u22 (copy), u24 (copy), u7 (copy), u21 (copy), u9 (copy), u23 (copy), u10 (ref), u14 (ref), u15 (ref), u16 (ref), u25 (copy), u26 (copy)
                if u32 then
                    return;
                end;

                local v34 = u2.RealAnim.TimePosition * 60;

                if not u11 and (u2.targChar and u2.targChar:FindFirstChildOfClass("Humanoid")) then
                    for _, v in ipairs(u2.targChar.Humanoid:GetPlayingAnimationTracks()) do
                        if v.Animation.AnimationId == "rbxassetid://131173444457893" then
                            u11 = v;
                            break;
                        end;
                    end;
                end;

                if u11 and (u11.Length > 0 and (u11.Length - 0.1) * 60 <= v34) then
                    local TimePosition = u2.RealAnim.TimePosition;
                    local math_max_ret = math.max(u11.Length - 0.016666666666666666, u2.RealAnim.TimePosition - 0.15);
                    local math_min_ret = math.min(TimePosition, math_max_ret);
                    u11:AdjustSpeed(0);
                    u11.TimePosition = math.min(math_min_ret, u11.Length - 0.00001);
                end;

                if not u12 then
                    for _, child in ipairs((u2.Char:FindFirstChild("Torso") or u2.Char.HumanoidRootPart):GetChildren()) do
                        if child:IsA("Sound") and (child.SoundId == "rbxassetid://71558913733194" and (child.IsLoaded and child.IsPlaying)) then
                            child.TimePosition = u2.RealAnim.TimePosition;
                            u12 = true;
                            break;
                        end;
                    end;
                end;

                while u30[u31] and u30[u31][1] <= v34 do
                    if u30[u31][2] == "Vanish" and u2.targChar then
                        for _, descendant in ipairs(u2.targChar:GetDescendants()) do
                            if descendant:IsA("BasePart") then
                                descendant.LocalTransparencyModifier = 1;
                            elseif descendant:IsA("Decal") or descendant:IsA("Texture") then
                                descendant.Transparency = 1;
                            elseif descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or (descendant:IsA("Trail") or (descendant:IsA("BillboardGui") or descendant:IsA("Highlight")))) then
                                descendant.Enabled = false;

                                if descendant:IsA("ParticleEmitter") then
                                    descendant:Clear();
                                end;
                            elseif descendant:IsA("Humanoid") then
                                descendant.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;
                            end;
                        end;
                    end;

                    for _, descendant in ipairs(u3[u30[u31][2]]:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            shared.smartEmit(descendant, descendant:GetAttribute("EmitCount") or 1);
                        end;
                    end;

                    u31 = u31 + 1;
                end;

                for _, v in ipairs(u4) do
                    local v35;

                    if v34 >= 314 then
                        v35 = v34 < 356;
                    else
                        v35 = false;
                    end;

                    v.Enabled = v35;
                end;

                local SuperLines = u3.SuperLines;
                local v36;

                if v34 >= 314 then
                    v36 = v34 < 405;
                else
                    v36 = false;
                end;

                if SuperLines then
                    for _, descendant in ipairs(SuperLines:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            descendant.Enabled = v36;
                        end;
                    end;
                end;

                local Strboom = u3.Strboom;
                local v37;

                if v34 >= 376 then
                    v37 = v34 < 405;
                else
                    v37 = false;
                end;

                if Strboom then
                    for _, descendant in ipairs(Strboom:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            descendant.Enabled = v37;
                        end;
                    end;
                end;

                for _, descendant in ipairs(u3.SuperLines:GetDescendants()) do
                    if descendant:IsA("Beam") then
                        local v38;

                        if v34 >= 314 then
                            v38 = v34 < 432;
                        else
                            v38 = false;
                        end;

                        descendant.Enabled = v38;
                        descendant.Transparency = NumberSequence.new(sample(u22, v34));

                        if u24[descendant.Name] then
                            descendant.TextureSpeed = sample(u24[descendant.Name], v34);
                        end;
                    end;
                end;

                u7.FillTransparency = sample(u21, v34);
                local v39 = u2.Char:FindFirstChild("Gloves Revisi");

                if v39 then
                    local GloveRight = v39:FindFirstChild("GloveRight");
                    local v40;

                    if v34 >= 208 then
                        v40 = v34 < 243;
                    else
                        v40 = false;
                    end;

                    if GloveRight then
                        for _, descendant in ipairs(GloveRight:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                descendant.Enabled = v40;
                            end;
                        end;
                    end;
                end;

                if u9 and u9.Parent then
                    local v41 = u9;
                    local v42;

                    if v34 < 26 then
                        v42 = true;
                    elseif v34 >= 292 then
                        v42 = v34 < 314;
                    else
                        v42 = false;
                    end;

                    if v41 then
                        for _, descendant in ipairs(v41:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                descendant.Enabled = v42;
                            end;
                        end;
                    end;

                    for _, descendant in ipairs(u9.camera:GetDescendants()) do
                        if descendant:IsA("Beam") then
                            descendant.Enabled = true;
                            descendant.Transparency = NumberSequence.new(sample(u23, v34));
                        end;
                    end;

                    u9:SetAttribute("AnimSpeedAdjustment", u2.RealAnim.Speed);

                    if u10 and (u10.IsPlaying and (u10.Length > 0 and math.abs(u10.TimePosition - u2.RealAnim.TimePosition) > 0.016666666666666666)) then
                        u10.TimePosition = math.min(u2.RealAnim.TimePosition, u10.Length - 0.001);
                    end;
                end;

                if u14 then
                    local v43;

                    if v34 >= 360 then
                        v43 = v34 < 412;
                    else
                        v43 = false;
                    end;

                    u14.Enabled = v43;
                    local v44 = v34 >= 315 and v34 < 319.2 and v34 - 315;

                    if not v44 then
                        if v34 >= 408 and v34 < 412.2 then
                            v44 = v34 - 408;
                        else
                            v44 = false;
                        end;
                    end;

                    u15.Enabled = v44 ~= false;

                    if v44 then
                        u15.Contrast = v44 < 2.4 and -3 or 3;
                    end;

                    u16.ImageTransparency = sample(u25, v34);
                    u16.ImageColor3 = sample(u26, v34);
                end;
            end));
        end
    };
end;