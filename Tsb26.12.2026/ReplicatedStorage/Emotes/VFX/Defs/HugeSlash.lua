-- ModuleScript: HugeSlash
-- Path: ReplicatedStorage/Emotes/VFX/Defs/HugeSlash

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local script = p1.script;
    local emitAll = p1.emitAll;
    local markerBind = p1.markerBind;
    local parent = p1.parent;
    local shake = p1.shake;

    return {
        StartupFunction = function(p2) -- Line: 5, Name: StartupFunction
            -- upvalues: script (copy), shake (copy), parent (copy), emitAll (copy), markerBind (copy)
            local Char = p2.Char;
            local _ = p2.Char.PrimaryPart;
            local cleanup = p2.cleanup;
            local RealAnim = p2.RealAnim;
            local HugeSlash = script.RealAssets.HugeSlash;
            local u3 = nil;
            local u4 = nil;

            for _, child in pairs(HugeSlash.Final:GetChildren()) do
                local v5 = child:Clone();
                game.Debris:AddItem(v5, 10);
                table.insert(cleanup, v5);

                if tostring(v5) == "+" then
                    u4 = v5;
                else
                    u3 = v5;
                end;

                v5.Parent = Char["Right Arm"];
            end;

            local u6 = {};
            local u7 = {};
            local meshemit = require(script.VfxMods.meshemit);

            local function _(p8) -- Line: 35
                -- upvalues: cleanup (copy)
                game.Debris:AddItem(p8, 7);
                table.insert(cleanup, p8);
            end;

            tick();
            markerBind({
                DontDisconnectMarkers = false,
                anim = RealAnim,
                markers = {
                    first = function() -- Line: 43
                        -- upvalues: shake (ref), Char (copy), parent (ref), HugeSlash (copy), cleanup (copy), meshemit (copy), u3 (ref), u4 (ref), u6 (copy), u7 (copy), emitAll (ref)
                        shake({ Char }, 2);
                        local v9 = parent(Char, HugeSlash.meshes.p1, {
                            all = true
                        });
                        game.Debris:AddItem(v9, 7);
                        table.insert(cleanup, v9);

                        for _, child in pairs(v9:GetChildren()) do
                            meshemit(child);
                        end;

                        local v10 = HugeSlash.ArmTrails.p1.Trail:Clone();
                        game.Debris:AddItem(v10, 7);
                        table.insert(cleanup, v10);
                        v10.Parent = Char["Right Arm"];
                        v10.Enabled = true;
                        v10.Attachment0 = u3;
                        v10.Attachment1 = u4;
                        table.insert(u6, v10);
                        local v11 = parent(Char, HugeSlash.S1);
                        game.Debris:AddItem(v11, 7);
                        table.insert(cleanup, v11);
                        table.insert(cleanup, v11);
                        u7.s1 = v11;
                        emitAll(v11.s1);
                    end,

                    sec = function() -- Line: 74
                        -- upvalues: shake (ref), Char (copy), parent (ref), HugeSlash (copy), cleanup (copy), meshemit (copy), u7 (copy), u3 (ref), u4 (ref), u6 (copy)
                        shake({ Char }, 2);
                        local v12 = parent(Char, HugeSlash.meshes.p2, {
                            all = true
                        });
                        game.Debris:AddItem(v12, 7);
                        table.insert(cleanup, v12);

                        for _, child in pairs(v12:GetChildren()) do
                            meshemit(child);
                        end;

                        for _, descendant in u7.s1.s2.ROTATE:GetDescendants() do
                            if descendant:IsA("Trail") then
                                descendant.Enabled = true;
                            end;
                        end;

                        local TweenService = game:GetService("TweenService");
                        u7.s1.s2.ROTATE.Position = Vector3.new(-5.005, -2.692, -0.089);
                        u7.s1.s2.ROTATE.Orientation = Vector3.new(0, 0, 0);
                        TweenService:Create(u7.s1.s2.ROTATE, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            Position = Vector3.new(-5.005, 1.345, -0.089)
                        }):Play();
                        TweenService:Create(u7.s1.s2.ROTATE, TweenInfo.new(0.41, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                            Orientation = Vector3.new(0, -207.535, 0)
                        }):Play();
                        task.delay(1.4, function() -- Line: 98
                            -- upvalues: u7 (ref)
                            if not (u7 and (u7.s1 and u7.s1.Parent)) then
                                return;
                            end;

                            for _, descendant in u7.s1.s2.ROTATE:GetDescendants() do
                                if descendant:IsA("Trail") then
                                    descendant.Enabled = false;
                                end;
                            end;
                        end);
                        u7.s1.s2.Attachment.PointLight.Brightness = 3;
                        TweenService:Create(u7.s1.s2.Attachment.PointLight, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            Brightness = 0
                        }):Play();
                        local v13 = HugeSlash.ArmTrails.p2.Trail:Clone();
                        game.Debris:AddItem(v13, 7);
                        table.insert(cleanup, v13);
                        v13.Parent = Char["Right Arm"];
                        v13.Enabled = true;
                        v13.Attachment0 = u3;
                        v13.Attachment1 = u4;
                        table.insert(u6, v13);

                        for _, descendant in u7.s1.s2:GetDescendants() do
                            if descendant:IsA("ParticleEmitter") then
                                shared.smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                            end;
                        end;
                    end,

                    third = function() -- Line: 133
                        -- upvalues: parent (ref), Char (copy), HugeSlash (copy), cleanup (copy), meshemit (copy), shake (ref), u7 (copy), u3 (ref), u4 (ref), u6 (copy)
                        local v14 = parent(Char, HugeSlash.meshes.p3, {
                            all = true
                        });
                        game.Debris:AddItem(v14, 7);
                        table.insert(cleanup, v14);

                        for _, child in pairs(v14:GetChildren()) do
                            meshemit(child);
                        end;

                        local TweenService = game:GetService("TweenService");
                        shake({ Char }, 2);
                        u7.s1.s3.Attachment.PointLight.Brightness = 4;
                        TweenService:Create(u7.s1.s3.Attachment.PointLight, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            Brightness = 0
                        }):Play();
                        local v15 = parent(Char, HugeSlash.ArmAura);
                        game.Debris:AddItem(v15, 7);
                        table.insert(cleanup, v15);
                        u7.armaura = v15;
                        v15.Anchored = false;
                        v15.CanCollide = false;
                        v15.Massless = true;
                        local Motor6D = Instance.new("Motor6D");
                        game.Debris:AddItem(Motor6D, 7);
                        table.insert(cleanup, Motor6D);
                        Motor6D.Part0 = Char["Right Arm"];
                        Motor6D.Part1 = v15;
                        Motor6D.Parent = v15;
                        u7.armaura = v15;
                        local v16 = HugeSlash.WindBeams:Clone();
                        game.Debris:AddItem(v16, 7);
                        table.insert(cleanup, v16);
                        u7.windbeams = v16;
                        v16.Parent = workspace;
                        local v17 = {};

                        for _, descendant in pairs(v16:GetDescendants()) do
                            if descendant:IsA("Beam") then
                                v17[descendant] = {
                                    Attachment0 = descendant.Attachment0.CFrame,
                                    Attachment1 = descendant.Attachment1.CFrame
                                };
                            end;
                        end;

                        for i, v in pairs(v17) do
                            local Attachment0 = v.Attachment0;
                            local Attachment1 = v.Attachment1;
                            local v18 = i;

                            for _, descendant in pairs(v15:GetDescendants()) do
                                if descendant:IsA("Attachment") then
                                    local CFrame = descendant.CFrame;

                                    if CFrame == Attachment0 then
                                        v18.Attachment0 = descendant;
                                    elseif CFrame == Attachment1 then
                                        v18.Attachment1 = descendant;
                                    end;
                                end;
                            end;
                        end;

                        for _, descendant in v16:GetDescendants() do
                            if descendant:IsA("Beam") then
                                descendant.Brightness = 0.3;
                                descendant.TextureSpeed = 2;
                            end;
                        end;

                        local v19 = HugeSlash.ArmTrails.p3.Trail:Clone();
                        game.Debris:AddItem(v19, 7);
                        table.insert(cleanup, v19);
                        v19.Parent = Char["Right Arm"];
                        v19.Enabled = true;
                        v19.Attachment0 = u3;
                        v19.Attachment1 = u4;
                        table.insert(u6, v19);

                        for _, descendant in u7.s1.s3:GetDescendants() do
                            if descendant:IsA("ParticleEmitter") then
                                shared.smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                            end;
                        end;

                        v15.D.ROT.Orientation = Vector3.new(0, 0, 0);
                        TweenService:Create(v15.D.ROT, TweenInfo.new(2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                            Orientation = Vector3.new(0, -450, 0)
                        }):Play();

                        for _, descendant in v15:GetDescendants() do
                            if descendant:IsA("ParticleEmitter") then
                                shared.smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                                descendant.Enabled = true;
                            end;
                        end;
                    end,

                    fourth = function() -- Line: 234
                        -- upvalues: shake (ref), Char (copy), parent (ref), HugeSlash (copy), cleanup (copy), meshemit (copy)
                        shake({ Char }, 1, 0.25);
                        local v20 = parent(Char, HugeSlash.Invertt, {
                            all = true
                        });
                        game.Debris:AddItem(v20, 7);
                        table.insert(cleanup, v20);

                        for _, child in pairs(v20:GetChildren()) do
                            meshemit(child);
                        end;
                    end,

                    fifth = function() -- Line: 246
                        -- upvalues: shake (ref), Char (copy), parent (ref), HugeSlash (copy), meshemit (copy), u7 (copy)
                        spawn(function() -- Line: 247
                            -- upvalues: shake (ref), Char (ref)
                            for i = 1, 3 do
                                shake({ Char }, 15);
                                task.wait(0.01);
                                local _ = i;
                            end;
                        end);
                        local v21 = tick();

                        repeat
                            task.wait();
                        until Char:GetAttribute("ForcedCFrame") or tick() - v21 >= 0.25;

                        local v22 = parent(Char, HugeSlash.meshes.s, {
                            all = true
                        });

                        for _, child in pairs(v22:GetChildren()) do
                            meshemit(child);
                        end;

                        local TweenService = game:GetService("TweenService");
                        local Debris = game:GetService("Debris");
                        local u23 = parent(Char, HugeSlash.INVERT);
                        local v24 = parent(Char, HugeSlash.ENDSPHERE);
                        Debris:AddItem(u23, 1);
                        u23.Parent = workspace.Camera;
                        TweenService:Create(u23, TweenInfo.new(0.15, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
                            Position = v24.Position
                        }):Play();
                        TweenService:Create(u23, TweenInfo.new(0.15, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                            Size = v24.Size
                        }):Play();
                        task.delay(0.135, function() -- Line: 281
                            -- upvalues: u23 (copy)
                            u23:Destroy();
                        end);
                        local u25 = parent(Char, HugeSlash.WorldSlash);
                        local Highlight = Instance.new("Highlight");
                        Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
                        Highlight.FillColor = Color3.fromRGB(0, 0, 0);
                        Highlight.OutlineColor = Color3.fromRGB(255, 255, 255);
                        Highlight.OutlineTransparency = 0;
                        Highlight.Parent = u25;
                        Highlight.OutlineTransparency = 0;
                        local v26 = parent(Char, HugeSlash.ENDDD);
                        Debris:AddItem(u25, 1);
                        u25.Parent = workspace.Camera;
                        TweenService:Create(u25, TweenInfo.new(0.05, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                            Size = v26.Size
                        }):Play();
                        TweenService:Create(u25, TweenInfo.new(0.05, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                            Position = v26.Position
                        }):Play();
                        task.delay(1, function() -- Line: 305
                            -- upvalues: u25 (copy)
                            u25:Destroy();
                        end);
                        local v27 = parent(Char, HugeSlash.SLASH);
                        local v28 = HugeSlash.Wind2:Clone();
                        Debris:AddItem(v28, 5);
                        u7.windbeams = v28;
                        v28.Parent = workspace.Thrown;
                        local v29 = {};

                        for _, descendant in pairs(v28:GetDescendants()) do
                            if descendant:IsA("Beam") then
                                v29[descendant] = {
                                    Attachment0 = descendant.Attachment0.CFrame,
                                    Attachment1 = descendant.Attachment1.CFrame
                                };
                            end;
                        end;

                        for i, v in pairs(v29) do
                            local Attachment0 = v.Attachment0;
                            local Attachment1 = v.Attachment1;
                            local v30 = i;

                            for _, descendant in pairs(v27:GetDescendants()) do
                                if descendant:IsA("Attachment") then
                                    local CFrame = descendant.CFrame;

                                    if CFrame == Attachment0 then
                                        v30.Attachment0 = descendant;
                                    elseif CFrame == Attachment1 then
                                        v30.Attachment1 = descendant;
                                    end;
                                end;
                            end;
                        end;

                        for _, descendant in v28:GetDescendants() do
                            if descendant:IsA("Beam") then
                                descendant.Brightness = 0.45;
                                descendant.TextureSpeed = 1.7;
                                TweenService:Create(descendant, TweenInfo.new(2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                    TextureSpeed = 0.4
                                }):Play();
                                TweenService:Create(descendant, TweenInfo.new(2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                    Brightness = 0
                                }):Play();
                            end;
                        end;

                        for _, descendant in v27:GetDescendants() do
                            if descendant:IsA("ParticleEmitter") then
                                shared.smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                            end;

                            if descendant:GetAttribute("EmitDuration") then
                                descendant.Enabled = true;
                                task.delay(descendant:GetAttribute("EmitDuration"), function() -- Line: 359
                                    -- upvalues: descendant (copy)
                                    descendant.Enabled = false;
                                end);
                            end;
                        end;

                        for _, descendant in u7.armaura:GetDescendants() do
                            if descendant:IsA("ParticleEmitter") then
                                descendant.Enabled = false;
                            end;
                        end;

                        for _, descendant in u7.windbeams:GetDescendants() do
                            if descendant:IsA("Beam") then
                                TweenService:Create(descendant, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                    Brightness = 0
                                }):Play();
                                TweenService:Create(descendant, TweenInfo.new(1, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                                    TextureSpeed = 0.6
                                }):Play();
                            end;
                        end;
                    end
                },
                sendingdata = p2,
                cleanup = cleanup
            });
        end
    };
end;