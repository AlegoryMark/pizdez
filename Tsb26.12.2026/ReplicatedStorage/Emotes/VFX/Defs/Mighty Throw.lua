-- ModuleScript: Mighty Throw
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Mighty Throw

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local _ = p1.script;
    local realAssets = p1.realAssets;

    return {
        Startup = function(u2) -- Line: 5, Name: Startup
            -- upvalues: realAssets (copy)
            local MightyThrow = realAssets.MightyThrow;
            local u3 = MightyThrow.FX:Clone();
            u3.Name = "MightyThrowVFX";
            u3:SetAttribute("DelayDeletion", 3);
            local CFrame2 = u2.Char.HumanoidRootPart.CFrame;

            for _, child in ipairs(u3:GetChildren()) do
                child.CFrame = CFrame2 * child:GetAttribute("Offset");
            end;

            u3.Parent = workspace.Thrown;
            table.insert(u2.cleanup, u3);
            local u4 = MightyThrow.VictimHighlight:Clone();
            u4.Name = "MightyThrowHighlight";
            u4.Adornee = u2.targChar;
            u4.Enabled = true;
            u4.Parent = u2.targChar;
            table.insert(u2.cleanup, u4);
            local u5 = { { 0, 1 }, { 44, 1 }, { 54, 0.7999999999999999 }, { 81, 1 } };
            local u6 = { { 0, Vector3.new(0.001, 0.001, 0.001) }, { 132, Vector3.new(0.001, 0.001, 0.001) }, { 134, Vector3.new(16.391304, 29, 16.391304) }, { 137, Vector3.new(22, 22, 22) }, { 143, Vector3.new(0.001, 0.001, 0.001) } };
            local u7 = {
                { 0, CFrame.new(0.9120941162109375, -1.3039116859436035, 3.510511636734009, 1, 0, 0, 0, 1, 0, 0, 0, 1) },
                { 132, CFrame.new(0.9120941162109375, -1.3039116859436035, 3.510511636734009, 1, 0, 0, 0, 1, 0, 0, 0, 1) },
                { 134, CFrame.new(0.9120941162109375, 3.6960878372192383, 3.510511636734009, 1, 0, 0, 0, 1, 0, 0, 0, 1) },
                { 137, CFrame.new(0.9120941162109375, -1.3039116859436035, 3.510511636734009, 1, 0, 0, 0, 1, 0, 0, 0, 1) },
                { 143, CFrame.new(0.9120941162109375, -1.3039116859436035, 3.510511636734009, 1, 0, 0, 0, 1, 0, 0, 0, 1) }
            };
            local u8 = {
                { 0, CFrame.new(
                        -0.41517484188079834,
                        11.70650577545166,
                        3.0888397693634033,
                        1,
                        0,
                        0,
                        0,
                        -0.5921409726142883,
                        -0.8058344721794128,
                        0,
                        0.8058344721794128,
                        -0.5921409726142883
                    ) },
                { 208, CFrame.new(
                        -0.41517484188079834,
                        11.70650577545166,
                        3.0888397693634033,
                        1,
                        0,
                        0,
                        0,
                        -0.5921409726142883,
                        -0.8058344721794128,
                        0,
                        0.8058344721794128,
                        -0.5921409726142883
                    ) },
                { 245, CFrame.new(
                        -0.41517484188079834,
                        35.64392852783203,
                        20.849157333374023,
                        1,
                        0,
                        0,
                        0,
                        -0.7788910865783691,
                        -0.6271593570709229,
                        0,
                        0.6271593570709229,
                        -0.7788910865783691
                    ) },
                { 272, CFrame.new(
                        -0.41517484188079834,
                        40.09164047241211,
                        27.06063461303711,
                        1,
                        0,
                        0,
                        0,
                        -0.9079447984695435,
                        -0.41909003257751465,
                        0,
                        0.41909003257751465,
                        -0.9079447984695435
                    ) },
                { 310, CFrame.new(
                        -0.41517484188079834,
                        42.399845123291016,
                        33.189430236816406,
                        1,
                        0,
                        0,
                        0,
                        -0.9079447984695435,
                        -0.41909003257751465,
                        0,
                        0.41909003257751465,
                        -0.9079447984695435
                    ) },
                { 440, CFrame.new(
                        -0.41517484188079834,
                        39.58778381347656,
                        40.380245208740234,
                        1,
                        0,
                        0,
                        0,
                        -0.9795069098472595,
                        0.2014114111661911,
                        0,
                        -0.2014114111661911,
                        -0.9795069098472595
                    ) },
                { 519, CFrame.new(
                        -0.41517484188079834,
                        26.377471923828125,
                        44.5638427734375,
                        1,
                        0,
                        0,
                        0,
                        -0.3176363706588745,
                        0.9482124447822571,
                        0,
                        -0.9482124447822571,
                        -0.3176363706588745
                    ) },
                { 554, CFrame.new(
                        -0.41517484188079834,
                        16.918285369873047,
                        45.227176666259766,
                        1,
                        0,
                        0,
                        0,
                        -0.3176363706588745,
                        0.9482124447822571,
                        0,
                        -0.9482124447822571,
                        -0.3176363706588745
                    ) }
            };
            local u9 = { { 0, 0 }, { 436, 0 }, { 487, 5 }, { 523, 5 }, { 591, 0 } };
            local u10 = { { 4, "Jump1" }, { 21, "Wink" }, { 44, "Hit1" }, { 44, "VictimGroundHit" }, { 70, "SwordDown" }, { 134, "Hit2" }, { 195, "SwordGroundHit" }, { 201, "Jump2" }, { 206, "Hit3" }, { 206, "RushParticle1" }, { 389, "GroundSmoke1" }, { 389, "Spin" }, { 439, "Rush2" }, { 543, "Throw" }, { 543, "ThrowGroundSmoke" }, { 558, "VictimThrowHit" } };

            local function sample(p11, p12) -- Line: 26
                local v13 = 1;

                while p11[v13 + 1] and p11[v13 + 1][1] <= p12 do
                    v13 = v13 + 1;
                end;

                local v14 = p11[v13];
                local v15 = p11[v13 + 1];

                if not v15 then
                    return v14[2];
                end;

                local math_clamp_ret = math.clamp((p12 - v14[1]) / (v15[1] - v14[1]), 0, 1);

                if typeof(v14[2]) == "number" then
                    return v14[2] + (v15[2] - v14[2]) * math_clamp_ret;
                end;

                return v14[2]:Lerp(v15[2], math_clamp_ret);
            end;

            local function enable(p16, p17) -- Line: 35
                if not p16 then
                    return;
                end;

                for _, descendant in ipairs(p16:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") or (descendant:IsA("Trail") or (descendant:IsA("Beam") or descendant:IsA("Light"))) then
                        descendant.Enabled = p17;
                    end;
                end;
            end;

            local u18 = 1;
            local u19 = false;
            local u20 = {};
            local u21 = nil;
            local u22 = nil;

            local function close() -- Line: 44
                -- upvalues: u19 (ref), enable (copy), u3 (copy), u2 (copy), u21 (ref), u22 (ref), u4 (copy)
                if u19 then
                    return;
                end;

                u19 = true;
                enable(u3, false);
                enable(u2.Char:FindFirstChild("greatsword flamme"), false);

                if u21 then
                    u21:Stop(0);
                end;

                if u22 then
                    u22:Destroy();
                    u22 = nil;
                end;

                u4.Enabled = false;
            end;

            local Folder = Instance.new("Folder");
            Folder.Name = "MightyThrowCleanup";
            Folder.Destroying:Once(close);
            table.insert(u2.cleanup, Folder);
            table.insert(u2.cleanup, u2.RealAnim.Stopped:Once(close));

            if u2.Bind then
                table.insert(u2.cleanup, u2.Bind.AncestryChanged:Connect(function() -- Line: 58
                    -- upvalues: u2 (copy), close (copy)
                    if not u2.Bind:IsDescendantOf(workspace) then
                        close();
                    end;
                end));
            end;

            local cleanup = u2.cleanup;
            local RenderStepped = game:GetService("RunService").RenderStepped;
            table.insert(cleanup, RenderStepped:Connect(function() -- Line: 61
                -- upvalues: u19 (ref), u2 (copy), u3 (copy), sample (copy), u6 (copy), CFrame2 (copy), u7 (copy), u8 (copy), u4 (copy), u5 (copy), u9 (copy), enable (copy), u10 (copy), u18 (ref), u22 (ref), u21 (ref), u20 (copy)
                if u19 then
                    return;
                end;

                local TimePosition = u2.RealAnim.TimePosition;
                local v23 = TimePosition * 60 + 0.001;
                u3.AirBubble1.Size = sample(u6, v23);
                u3.AirBubble1.CFrame = CFrame2 * sample(u7, v23);
                u3.RushParticle1.CFrame = CFrame2 * sample(u8, v23);
                u4.FillTransparency = sample(u5, v23);
                local SpotLight = u3.PointlightCharge.SpotLight;
                SpotLight.Enabled = true;
                SpotLight.Brightness = sample(u9, v23);
                local v24;

                if v23 >= 206 then
                    v24 = v23 < 558;
                else
                    v24 = false;
                end;

                enable(u3.RushParticle1, v24);
                local v25;

                if v23 >= 439 then
                    v25 = v23 < 543;
                else
                    v25 = false;
                end;

                enable(u3.Rush2, v25);
                local v26 = u2.Char:FindFirstChild("greatsword flamme");
                local v27;

                if v23 >= 493 then
                    v27 = v23 < 558;
                else
                    v27 = false;
                end;

                enable(v26, v27);

                while u10[u18] and u10[u18][1] <= v23 do
                    for _, descendant in ipairs(u3[u10[u18][2]]:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            shared.smartEmit(descendant, descendant:GetAttribute("EmitCount") or 1);
                        end;
                    end;

                    u18 = u18 + 1;
                end;

                if u2.Char == game.Players.LocalPlayer.Character or u2.targChar == game.Players.LocalPlayer.Character then
                    local v28 = TimePosition - 2.25;

                    if v28 >= 0 and v28 < 0.07 then
                        if not u22 then
                            u22 = Instance.new("ColorCorrectionEffect");
                            u22.Name = "MightyThrowFlash";
                            u22.Saturation = -1;
                            u22.Parent = workspace.CurrentCamera;
                            table.insert(u2.cleanup, u22);
                        end;

                        u22.Contrast = v28 < 0.04 and -3 or 3;
                    elseif u22 then
                        u22:Destroy();
                        u22 = nil;
                    end;
                end;

                if not u21 and u2.targChar:FindFirstChildOfClass("Humanoid") then
                    for _, v in ipairs(u2.targChar.Humanoid:GetPlayingAnimationTracks()) do
                        if v.Animation.AnimationId == "rbxassetid://134649417893722" then
                            u21 = v;
                            break;
                        end;
                    end;
                end;

                if u21 and (u21.Length > 0 and u21.Length - 0.1 <= TimePosition) then
                    u21:AdjustSpeed(0);
                    u21.TimePosition = math.min(TimePosition, u21.Length - 0.00001);
                end;

                for _, v in ipairs({ u2.Char, u2.targChar }) do
                    for _, descendant in ipairs(v:GetDescendants()) do
                        if descendant:IsA("Sound") and (not u20[descendant] and (descendant.IsLoaded and (descendant.IsPlaying and (descendant.SoundId == "rbxassetid://88800392262852" or (descendant.SoundId == "rbxassetid://125752326711327" or descendant.SoundId == "rbxassetid://72042761000496"))))) then
                            descendant.TimePosition = TimePosition;
                            u20[descendant] = true;
                        end;
                    end;
                end;
            end));
        end
    };
end;