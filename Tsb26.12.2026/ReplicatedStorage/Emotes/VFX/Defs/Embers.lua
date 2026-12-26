-- ModuleScript: Embers
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Embers

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local script = p1.script;
    local mainfunc = p1.mainfunc;

    return {
        DontDisconnectMarkers = true,
        CutsceneData = {
            Anim = 85767288686407,
            From = "HumanoidRootPart",
            ActualPart = "CamPart",
            NoLerpAfter = true,
            NoFov = true,
            EmberDelay = true,
            CustomSpeed = 0.96,
            Offset = CFrame.new(0, -3, 0, 0.999999881, 0, 2.98023224e-8, 0, 1, 0, 2.98023224e-8, 0, 1.00000024),
            SpecificRig = script.Assets.Cam
        },
        ManualVfxMarkers = {
            hit = function(p2) -- Line: 20
                -- upvalues: script (copy)
                local Char = p2.Char;
                local cleanup = p2.cleanup;
                local Part = script.RealAssets.Ember.Part;

                if not p2.hitcount then
                    p2.hitcount = 0;
                end;

                p2.hitcount = p2.hitcount + 1;
                local v3 = Char[({ "Right Arm", "Left Arm", "Right Arm", "Left Arm" })[p2.hitcount]];

                if not v3:FindFirstChild("HitEmber") then
                    for _, child in pairs(Part:GetChildren()) do
                        local v4 = child:Clone();
                        game.Debris:AddItem(v4, 10);
                        table.insert(cleanup, v4);
                        v4.Parent = v3;
                    end;
                end;

                for _, child in pairs(v3:GetChildren()) do
                    if child:IsA("Attachment") and (child.Name == "HitEmber" or child.Name == "Impact") then
                        for _, child2 in pairs(child:GetChildren()) do
                            shared.smartEmit(child2, child2:GetAttribute("EmitCount") * 2);
                        end;
                    end;
                end;

                for _, v in pairs({ Char, p2.Victim }) do
                    local cinderhighlight = v:FindFirstChild("cinderhighlight");

                    if cinderhighlight then
                        cinderhighlight:Destroy("");
                    end;

                    local Highlight = Instance.new("Highlight");
                    Highlight.Name = "cinderhighlight";
                    Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
                    Highlight.FillColor = Color3.fromRGB(0, 0, 0);
                    Highlight.OutlineColor = Color3.fromRGB(255, 255, 255);
                    Highlight.OutlineTransparency = 0;
                    Highlight.FillTransparency = 0;
                    Highlight.Parent = v;
                    game.Debris:AddItem(Highlight, 0.1);
                end;
            end,

            room = function(p5) -- Line: 80
                -- upvalues: script (copy)
                local v6 = {};
                local Char = p5.Char;
                local cleanup = p5.cleanup;
                local PrimaryPart = Char.PrimaryPart;
                local v7 = Char == game.Players.LocalPlayer.Character and true or p5.targChar == game.Players.LocalPlayer.Character;
                local v8 = script.RealAssets.Ember.ye.Lightning:Clone();
                table.insert(cleanup, v8);
                game.Debris:AddItem(v8, 2);
                v8.Parent = Char["Right Arm"];
                table.insert(v6, v8["1"]);
                table.insert(v6, v8["2"]);
                local Ember = script.RealAssets.Ember;
                local v9 = Ember.Background:Clone();
                table.insert(v6, v9);
                game.Debris:AddItem(v9, 10);
                v9.Parent = workspace.Thrown;
                table.insert(cleanup, v9);
                v9.CFrame = PrimaryPart.CFrame * CFrame.new(
                    0.209411621,
                    1.43823242,
                    -2.70602417,
                    -0.999999881,
                    0,
                    -2.98023224e-8,
                    0,
                    1,
                    0,
                    -2.98023224e-8,
                    0,
                    -1.00000024
                );
                game:GetService("TweenService"):Create(v9, TweenInfo.new(0.65), {
                    Transparency = v7 and 0 or 1
                }):Play();
                local v10 = {
                    Beam1 = CFrame.new(
                        -2.92773438,
                        0.416320801,
                        -19.6693726,
                        -0.999999881,
                        0,
                        -2.98023224e-8,
                        0,
                        1,
                        0,
                        -2.98023224e-8,
                        0,
                        -1.00000024
                    ),
                    Beam2 = CFrame.new(
                        0.983093262,
                        0.266876221,
                        -19.6693726,
                        -0.999999881,
                        0,
                        0,
                        0,
                        0.99619472,
                        -0.087155737,
                        -2.98023224e-8,
                        -0.0871557519,
                        -0.996194899
                    ),
                    Beam3 = CFrame.new(
                        0.983093262,
                        1.34902954,
                        -19.6693726,
                        -0.999999881,
                        3.7252903e-9,
                        -2.98023224e-8,
                        0,
                        0.991392791,
                        0.130921587,
                        -2.98023224e-8,
                        0.130921602,
                        -0.99139297
                    )
                };

                if v7 then
                    for _, v in pairs({ Ember.Beam1, Ember.Beam2, Ember.Beam3 }) do
                        local v11 = v:Clone();
                        table.insert(v6, v11);
                        game.Debris:AddItem(v11, 10);
                        v11.Parent = workspace.Thrown;
                        table.insert(cleanup, v11);
                        v11.CFrame = PrimaryPart.CFrame * v10[tostring(v)];
                    end;
                end;

                p5.othertable = v6;
            end,

            heavy = function(p12) -- Line: 124
                -- upvalues: mainfunc (copy), script (copy)
                local Char = p12.Char;
                mainfunc({
                    Part = script.RealAssets.Ember.End,
                    CFrame = p12.Char.PrimaryPart.CFrame * CFrame.new(
                        0.307342529,
                        0.379882812,
                        -1.87609863,
                        -0.999999881,
                        2.98023224e-8,
                        0,
                        0,
                        0,
                        1,
                        -2.98023224e-8,
                        1.00000024,
                        0
                    ),
                    cleanup = p12.cleanup,
                    Char = Char
                });
                mainfunc({
                    Part = script.RealAssets.Ember.Impulse,
                    CFrame = p12.Char.PrimaryPart.CFrame * CFrame.new(
                        0.0914611816,
                        -0.338897705,
                        -0.94128418,
                        0.999999881,
                        -2.98023224e-8,
                        0,
                        0,
                        0,
                        1,
                        2.98023224e-8,
                        -1.00000024,
                        0
                    ),
                    cleanup = p12.cleanup,
                    Char = Char
                });

                for _, v in pairs(p12.othertable) do
                    if v:IsA("MeshPart") then
                        game:GetService("TweenService"):Create(v, TweenInfo.new(0.15), {
                            Transparency = 1
                        }):Play();
                    elseif v:IsA("ParticleEmitter") then
                        v.Enabled = false;
                    else
                        for _, descendant in pairs(v:GetDescendants()) do
                            if descendant:IsA("Beam") or (descendant:IsA("ParticleEmitter") or descendant:IsA("PointLight")) then
                                descendant.Enabled = false;
                            end;
                        end;
                    end;
                end;

                wait(0.1);
                p12.CutsceneCallback();
            end
        }
    };
end;