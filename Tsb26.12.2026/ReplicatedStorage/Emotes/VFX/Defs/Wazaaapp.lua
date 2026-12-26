-- ModuleScript: Wazaaapp
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Wazaaapp

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local script = p1.script;
    local Players = game:GetService("Players");
    local RunService = game:GetService("RunService");
    local TweenService = game:GetService("TweenService");
    local SoundService = game:GetService("SoundService");
    local Lighting = game:GetService("Lighting");
    local Debris = game:GetService("Debris");
    local Wazaaapp = script.RealAssets.Wazaaapp;
    local u2 = {
        Sound = 140575284880841,
        SoundVolume = 2,
        SoundFadeOut = 0.3,
        ThrowEnd = 6.41,
        HandsetRest = 2.5,
        PhoneFade = 0.25,
        EffectLinger = 4,
        GradeLife = 2,
        LightFade = 0.9
    };
    local u3 = { {
            At = 1.8,
            Fov = -8,
            Time = 0.1
        }, {
            At = 2.05,
            Fov = 0,
            Time = 0.3
        }, {
            At = 5.8,
            Fov = -20,
            Time = 0.15
        }, {
            At = 6.08,
            Fov = 0,
            Time = 0.15
        } };
    local u4 = {
        Dark = {
            In = 0.05,
            Look = {
                Brightness = -0.15,
                Contrast = 0.4,
                Saturation = 0.2
            }
        },
        Flash = {
            Out = 0.45,
            Look = {
                Brightness = 0.45,
                Contrast = -0.2,
                Saturation = 0.1
            }
        }
    };

    if RunService:IsClient() then
        task.spawn(function() -- Line: 43
            -- upvalues: Wazaaapp (copy)
            local Animation = Instance.new("Animation");
            Animation.AnimationId = "rbxassetid://72785366567526";
            local Sound = Instance.new("Sound");
            Sound.SoundId = "rbxassetid://" .. 140575284880841;
            pcall(function() -- Line: 48
                -- upvalues: Wazaaapp (ref), Animation (copy), Sound (copy)
                local v5 = { Wazaaapp, Animation, Sound };
                game:GetService("ContentProvider"):PreloadAsync(v5);
            end);
        end);
    end;

    local function emitOne(u6) -- Line: 54
        -- upvalues: TweenService (copy)
        local Attribute = u6:GetAttribute("TimeScale_Start");
        local Attribute2 = u6:GetAttribute("TimeScale_End");

        if Attribute and (Attribute2 and Attribute ~= Attribute2) then
            u6.TimeScale = Attribute;
            TweenService:Create(u6, TweenInfo.new(u6:GetAttribute("TimeScale_Duration") or 0.1), {
                TimeScale = Attribute2
            }):Play();
        end;

        local v7 = u6:GetAttribute("EmitDuration") or 0;

        if v7 > 0 then
            if shared.vfxrate then
                shared.vfxrate(u6);
            end;

            u6.Enabled = true;
            task.delay(v7, function() -- Line: 66
                -- upvalues: u6 (copy)
                if u6.Parent then
                    u6.Enabled = false;
                end;
            end);

            return;
        end;

        local v8 = u6:GetAttribute("EmitCount") or 1;

        if shared.smartEmit then
            shared.smartEmit(u6, v8);

            return;
        end;

        u6:Emit(v8);
    end;

    local function morph(u9) -- Line: 81
        -- upvalues: TweenService (copy)
        local Start = u9:FindFirstChild("Start");
        local End = u9:FindFirstChild("End");

        if not (Start and End) then
            return;
        end;

        local Attribute = u9:GetAttribute("EffectDuration");
        local TweenInfo_new_ret = TweenInfo.new(Attribute and Attribute.Max or 1, Enum.EasingStyle[u9:GetAttribute("EasingStyle") or "Linear"], Enum.EasingDirection[u9:GetAttribute("EasingDirection") or "Out"]);
        task.delay(u9:GetAttribute("EmitDelay") or 0, function() -- Line: 92
            -- upvalues: Start (copy), End (copy), u9 (copy), TweenService (ref), TweenInfo_new_ret (copy)
            if not Start.Parent then
                return;
            end;

            local v10 = Start:FindFirstChildOfClass("SpecialMesh");
            local v11 = End:FindFirstChildOfClass("SpecialMesh");
            local v12 = Start:FindFirstChildOfClass("Decal");
            v12.Transparency = v12:GetAttribute("Transparency_Start") or (u9:GetAttribute("Decal_StartTransparency") or 0.5);
            TweenService:Create(Start, TweenInfo_new_ret, {
                CFrame = End.CFrame,
                Size = End.Size
            }):Play();
            TweenService:Create(v10, TweenInfo_new_ret, {
                Scale = v11.Scale,
                Offset = v11.Offset
            }):Play();
            TweenService:Create(v12, TweenInfo_new_ret, {
                Transparency = v12:GetAttribute("Transparency_End") or 1
            }):Play();
        end);
    end;

    local function play(p13) -- Line: 105
        -- upvalues: emitOne (copy), morph (copy)
        for _, descendant in p13:GetDescendants() do
            if descendant:IsA("ParticleEmitter") then
                task.delay(descendant:GetAttribute("EmitDelay") or 0, emitOne, descendant);
            elseif descendant:IsA("Model") then
                morph(descendant);
            end;
        end;
    end;

    local function throwHandset(p14, p15, p16) -- Line: 115
        -- upvalues: TweenService (copy), Debris (copy)
        local u17 = p14:Clone();
        u17:ClearAllChildren();
        u17.Name = "WazaaappHandset";
        u17.Anchored = false;
        u17.Massless = false;
        u17.CanCollide = true;
        u17.CollisionGroup = "untouchable";
        u17.Parent = workspace:FindFirstChild("Thrown") or workspace;
        u17.AssemblyLinearVelocity = p15;
        u17.AssemblyAngularVelocity = p16;
        p14.LocalTransparencyModifier = 1;
        task.delay(2.5, function() -- Line: 127
            -- upvalues: TweenService (ref), u17 (copy), Debris (ref)
            TweenService:Create(u17, TweenInfo.new(0.25), {
                Transparency = 1
            }):Play();
            Debris:AddItem(u17, 0.35);
        end);
    end;

    local u18 = setmetatable({}, {
        __mode = "k"
    });

    return {
        CanRotate = true,

        StartupFunction = function(p19) -- Line: 137, Name: StartupFunction
            -- upvalues: u18 (copy), Players (copy), Wazaaapp (copy), SoundService (copy), Lighting (copy), Debris (copy), TweenService (copy), play (copy), u4 (copy), u2 (copy), u3 (copy), throwHandset (copy), RunService (copy)
            local Char = p19.Char;
            local Bind = p19.Bind;
            local RealAnim = p19.RealAnim;
            local v20;

            if Char then
                v20 = Char:FindFirstChild("HumanoidRootPart");
            else
                v20 = Char;
            end;

            local v21;

            if Char then
                v21 = Char:FindFirstChildOfClass("Humanoid");
            else
                v21 = Char;
            end;

            if not (v20 and (v21 and (Bind and (Bind:IsDescendantOf(game) and not u18[Bind])))) then
                return;
            end;

            u18[Bind] = true;
            local u22 = Char == Players.LocalPlayer.Character;
            local workspace_CurrentCamera = workspace.CurrentCamera;
            local u23 = Players.LocalPlayer:GetAttribute("S_FOV") or 70;
            local u24 = Wazaaapp.Effects:Clone();
            u24.Name = "Wazaaapp_" .. Char.Name;
            u24:PivotTo(v20.CFrame);
            u24.Parent = workspace:FindFirstChild("Thrown") or workspace;
            local u25 = u24.Light:FindFirstChildOfClass("PointLight");
            u25.Enabled = false;
            local Sound = Instance.new("Sound");
            Sound.Name = "WazaaappSound";
            Sound.SoundId = "rbxassetid://" .. 140575284880841;
            Sound.Volume = 2;
            Sound.RollOffMaxDistance = 85;
            Sound.SoundGroup = SoundService:FindFirstChild("Sounds");
            Sound.Parent = v20;
            Sound:Play();
            Sound.Ended:Once(function() -- Line: 164
                -- upvalues: Sound (copy)
                Sound:Destroy();
            end);
            local u26 = nil;

            local function setGrade(p27, p28) -- Line: 169
                -- upvalues: u26 (ref), Lighting (ref), Debris (ref), TweenService (ref)
                if not (u26 and u26.Parent) then
                    u26 = Instance.new("ColorCorrectionEffect");
                    u26.Name = "WazaaappGrade";
                    u26.Parent = Lighting;
                    Debris:AddItem(u26, 2);
                end;

                if p28 > 0 then
                    TweenService:Create(u26, TweenInfo.new(p28), p27):Play();

                    return;
                end;

                for i, v in p27 do
                    u26[i] = v;
                end;
            end;

            local function clearGrade(p29) -- Line: 184
                -- upvalues: u26 (ref), setGrade (copy), Debris (ref)
                if not (u26 and u26.Parent) then
                    return;
                end;

                setGrade({
                    Brightness = 0,
                    Contrast = 0,
                    Saturation = 0
                }, p29);
                Debris:AddItem(u26, p29 + 0.05);
                u26 = nil;
            end;

            local u30 = {
                { 0.3, function() -- Line: 194
                        -- upvalues: play (ref), u24 (copy)
                        play(u24.Question);
                    end },
                { 1.9, function() -- Line: 197
                        -- upvalues: play (ref), u24 (copy)
                        play(u24.OnHit);
                    end },
                { 5.95, function() -- Line: 200
                        -- upvalues: play (ref), u24 (copy), u22 (copy), setGrade (copy), u4 (ref)
                        play(u24.Warning);

                        if u22 then
                            setGrade(u4.Dark.Look, u4.Dark.In);
                        end;
                    end },
                { 6.28, function() -- Line: 206
                        -- upvalues: play (ref), u24 (copy), u25 (copy), TweenService (ref), u22 (copy), u4 (ref), u26 (ref), Lighting (ref), Debris (ref), u2 (ref), clearGrade (copy)
                        play(u24.Explosion);
                        u25.Enabled = true;
                        TweenService:Create(u25, TweenInfo.new(0.9), {
                            Brightness = 0
                        }):Play();

                        if u22 then
                            local Look = u4.Flash.Look;

                            if not (u26 and u26.Parent) then
                                u26 = Instance.new("ColorCorrectionEffect");
                                u26.Name = "WazaaappGrade";
                                u26.Parent = Lighting;
                                Debris:AddItem(u26, u2.GradeLife);
                            end;

                            for i, v in Look do
                                u26[i] = v;
                            end;
                        end;

                        clearGrade(u4.Flash.Out);
                    end }
            };

            if u22 then
                for _, v in u3 do
                    table.insert(u30, { v.At, function() -- Line: 218
                            -- upvalues: TweenService (ref), workspace_CurrentCamera (copy), v (copy), u23 (copy)
                            TweenService:Create(workspace_CurrentCamera, TweenInfo.new(v.Time), {
                                FieldOfView = u23 + v.Fov
                            }):Play();
                        end });
                end;
            end;

            local u31 = nil;
            local u32 = nil;
            local u33 = nil;
            local u34 = nil;
            local u35 = nil;
            local u36 = nil;
            local u37 = nil;
            local u38 = nil;
            table.insert(u30, { 6.41, function() -- Line: 226
                    -- upvalues: u34 (ref), u37 (ref), throwHandset (ref), u38 (ref)
                    if u34 and u37 then
                        throwHandset(u34, u37, u38);
                    end;
                end });

            local function stop() -- Line: 231
                -- upvalues: u31 (ref), clearGrade (copy), u32 (ref), Sound (copy), TweenService (ref), u22 (copy), workspace_CurrentCamera (copy), u23 (copy), Debris (ref), u24 (copy)
                u31:Disconnect();
                clearGrade(0.2);

                if (not u32 or u32 < 6.28) and Sound.Parent then
                    local v39 = TweenService:Create(Sound, TweenInfo.new(0.3), {
                        Volume = 0
                    });
                    v39.Completed:Once(function() -- Line: 237
                        -- upvalues: Sound (ref)
                        Sound:Destroy();
                    end);
                    v39:Play();
                end;

                if u22 then
                    TweenService:Create(workspace_CurrentCamera, TweenInfo.new(0.2), {
                        FieldOfView = u23
                    }):Play();
                end;

                Debris:AddItem(u24, 4);
            end;

            u31 = RunService.RenderStepped:Connect(function() -- Line: 249
                -- upvalues: Bind (copy), Char (copy), stop (copy), RealAnim (copy), clearGrade (copy), u34 (ref), u35 (ref), u36 (ref), u37 (ref), u38 (ref), u33 (ref), Sound (copy), u30 (copy), u32 (ref)
                if not (Bind:IsDescendantOf(game) and Char.Parent) then
                    return stop();
                end;

                if not (RealAnim and RealAnim.IsPlaying) then
                    clearGrade(0.2);

                    return;
                end;

                local TimePosition = RealAnim.TimePosition;
                local Phone = Char:FindFirstChild("Phone");

                if Phone then
                    Phone = Phone:FindFirstChild("Phone_Telephone_0");
                end;

                u34 = Phone;

                if u34 then
                    local os_clock_ret = os.clock();
                    local CFrame = u34.CFrame;

                    if u35 and u36 < os_clock_ret then
                        local v40 = os_clock_ret - u36;
                        local v41, v42 = u35:ToObjectSpace(CFrame):ToAxisAngle();
                        u37 = (CFrame.Position - u35.Position) / v40;
                        u38 = u35:VectorToWorldSpace(v41) * v42 / v40;
                    end;

                    u35 = CFrame;
                    u36 = os_clock_ret;
                end;

                if not (u33 or (not Sound.Parent or Sound.TimePosition <= 0)) then
                    u33 = true;
                    Sound.TimePosition = TimePosition;
                end;

                for _, v in u30 do
                    if v[1] <= TimePosition and (not u32 or u32 < v[1]) then
                        v[2]();
                    end;
                end;

                u32 = TimePosition;
            end);
        end
    };
end;