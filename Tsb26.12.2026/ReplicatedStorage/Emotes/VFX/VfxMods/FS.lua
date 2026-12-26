-- ModuleScript: FS
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/FS

-- Decompiled with Potassium's decompiler.

local v1 = {};
local library = require(game.ReplicatedStorage.library);
local PlayAttachment = library.PlayAttachment;
local Maid = library.Maid;
local PlayTween = library.PlayTween;
local _ = library.CamShake;
local _ = library.PlayFlipBook;
local dtwait = library.dtwait;
local EFP = library.EFP;
local PlayMesh = library.PlayMesh;
local _ = library.Impact;
local _ = library.GlassLight;
local _ = library.RaiseZIndex;
local Able = library.Able;
local LifeScale = library.LifeScale;
local QuickFX = library.QuickFX;
local _ = library.QuickWeld;
local _ = library.Yield;
local _ = library.ProcessPart;
local _ = library.WeldObject;
local _ = library.Bezier;
local script_vfx = script.vfx;
local u2 = {};
u2.__index = u2;
local Random_new_ret = Random.new();
local TweenService = game:GetService("TweenService");
game:GetService("PhysicsService");
local _ = game.Workspace.Camera;

function v1.FirstEvent(p3) -- Line: 34
    -- upvalues: u2 (copy), Maid (copy), PlayTween (copy), dtwait (copy), QuickFX (copy), script_vfx (copy), TweenService (copy), PlayAttachment (copy), EFP (copy), Able (copy), LifeScale (copy), PlayMesh (copy), Random_new_ret (copy)
    local Char = p3.Char;
    local u4 = Char ~= game.Players.LocalPlayer.Character;
    shared.NerfVfx({
        Script = script,
        Char = Char
    });
    local CleanupTable = p3.CleanupTable;
    local RealAnim = p3.RealAnim;
    local Bind = p3.Bind;
    local _ = Char.Humanoid;
    local HumanoidRootPart = Char.HumanoidRootPart;

    local function GetTorsoCF() -- Line: 54
        -- upvalues: Char (copy)
        local _, v5, _ = Char.HumanoidRootPart.CFrame:ToOrientation();

        return CFrame.new(Char.Torso.Position) * CFrame.Angles(0, v5, 0);
    end;

    local u6 = setmetatable({}, u2);
    u6._maid = Maid.new();
    local u7 = Char == game.Players.LocalPlayer.Character;
    local u8 = nil;
    local u9 = false;

    local function Clean() -- Line: 68
        -- upvalues: u9 (ref), u6 (copy)
        if not u9 then
            u9 = true;
            u6._maid:doCleaning();
        end;
    end;

    local u10 = false;

    local function _() -- Line: 76
        -- upvalues: u10 (ref), RealAnim (copy), Bind (copy)
        if not u10 and (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            return true;
        end;

        u10 = true;

        return false;
    end;

    local shared_sfx_ret = shared.sfx({
        SoundId = "rbxassetid://110844914335330",
        Volume = 7,
        Parent = u7 and workspace or Char.Torso,
        AddTo = CleanupTable,
        TimePosition = RealAnim.TimePosition + 0.1,
        RollOffMaxDistance = u7 and 200 or 80
    });
    shared_sfx_ret:Play();
    local u11 = tick();
    local task_delay_ret = task.delay(9.5, function() -- Line: 97
        -- upvalues: CleanupTable (copy), shared_sfx_ret (copy)
        local v12 = {};

        for _, descendant in pairs(script.vfx:GetDescendants()) do
            v12[tostring(descendant)] = true;
        end;

        for _, v in pairs(CleanupTable) do
            if typeof(v) ~= "thread" and v12[tostring(v)] then
                v:SetAttribute("DelayDeletion", 5);
            end;
        end;

        shared_sfx_ret:SetAttribute("DelayDeletion", 5);
    end);
    table.insert(CleanupTable, task_delay_ret);
    u8 = Bind:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 112
        -- upvalues: Bind (copy), u10 (ref), u11 (copy), task_delay_ret (copy), u9 (ref), u6 (copy), u8 (ref)
        if not (Bind and Bind.Parent) then
            u10 = true;
            workspace.Camera:SetAttribute("paused", false);

            if tick() - u11 < 9.87 then
                if task_delay_ret then
                    task.cancel(task_delay_ret);
                end;

                if not u9 then
                    u9 = true;
                    u6._maid:doCleaning();
                end;
            end;

            return u8:Disconnect();
        end;
    end);
    task.delay(15, function() -- Line: 129
        -- upvalues: u8 (ref)
        if u8 then
            return u8:Disconnect();
        end;
    end);
    task.delay(15, function() -- Line: 135
        -- upvalues: u9 (ref), u6 (copy)
        if not u9 then
            u9 = true;
            u6._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 142, Name: FirstEvent
        -- upvalues: u7 (copy), PlayTween (ref), u10 (ref), RealAnim (copy), Bind (copy), dtwait (ref), u6 (copy), CleanupTable (copy), QuickFX (ref), script_vfx (ref), HumanoidRootPart (copy), TweenService (ref), PlayAttachment (ref), Char (copy), EFP (ref), Able (ref), shared_sfx_ret (copy), LifeScale (ref), u4 (ref), PlayMesh (ref), Random_new_ret (ref)
        local u13 = nil;
        task.delay(2.02, function() -- Line: 144
            -- upvalues: u7 (ref), u13 (ref), PlayTween (ref)
            if u7 and u13 then
                for _, descendant in pairs(u13:GetDescendants()) do
                    if descendant:IsA("Beam") then
                        PlayTween(descendant, {
                            Time = 0.05,
                            EasingStyle = "Sine",
                            Goal = {
                                Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                            }
                        });
                        game.Debris:AddItem(descendant, 0.05);
                    end;
                end;
            end;
        end);

        if u7 then
            local v14;

            if u10 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u10 = true;
                v14 = false;
            else
                v14 = true;
            end;

            if not v14 then
                return;
            end;

            dtwait(0.3);
            local v15;

            if u10 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u10 = true;
                v15 = false;
            else
                v15 = true;
            end;

            if not v15 then
                return;
            end;

            local v16 = u6._maid:give(Instance.new("ColorCorrectionEffect"));
            v16.Brightness = 5;
            table.insert(CleanupTable, v16);

            if u7 then
                v16.Parent = game.Lighting;
            end;

            dtwait(0.05);
            local v17;

            if u10 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u10 = true;
                v17 = false;
            else
                v17 = true;
            end;

            if not v17 then
                return;
            end;

            v16.TintColor = Color3.fromRGB(255, 0, 0);
            v16.Brightness = 1.667;
            dtwait(0.05);
            local v18;

            if u10 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u10 = true;
                v18 = false;
            else
                v18 = true;
            end;

            if not v18 then
                return;
            end;

            v16:Destroy();
            u13 = QuickFX({
                FX = script_vfx.LinesStuff,
                Maid = u6._maid,
                Anchor = HumanoidRootPart.CFrame * CFrame.new(4.669425964355469, -2.979383945465088, 2.005949020385742) * CFrame.Angles(-1.5707963705062866, 1.5707963705062866, 0) * CFrame.Angles(-1.5707963267948966, -1.5707963267948966, 0)
            });
            game.Debris:AddItem(u13, 2);
            table.insert(CleanupTable, u13);
            TweenService:Create(u13.M1, TweenInfo.new(0.4, Enum.EasingStyle.Sine), {
                CFrame = HumanoidRootPart.CFrame * CFrame.new(26.27595520019531, 0.2, 2.3607187271118164)
            }):Play();
            dtwait(0.4);
            local v19;

            if u10 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u10 = true;
                v19 = false;
            else
                v19 = true;
            end;

            if not v19 then
                return;
            end;

            TweenService:Create(u13.M1.Attachment.Beam, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                Width0 = 73,
                Width1 = 73
            }):Play();
            PlayTween(u13.F1.Attachment.Beam, {
                Time = 0.3,
                EasingStyle = "Standard",
                Goal = {
                    Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 0, 0)), ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 0, 0)) })
                }
            });
        else
            local v20;

            if u10 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u10 = true;
                v20 = false;
            else
                v20 = true;
            end;

            if not v20 then
                return;
            end;

            local v21 = QuickFX({
                FX = script_vfx.Glow,
                Maid = u6._maid,
                Anchor = HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.5, 0)
            });
            PlayAttachment(v21);
            table.insert(CleanupTable, v21);
            dtwait(1.1);
            local v22;

            if u10 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u10 = true;
                v22 = false;
            else
                v22 = true;
            end;

            if not v22 then
                return;
            end;
        end;

        dtwait(1.2);
        local v23;

        if u10 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u10 = true;
            v23 = false;
        else
            v23 = true;
        end;

        if not v23 then
            return;
        end;

        dtwait(0.3);
        local v24;

        if u10 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u10 = true;
            v24 = false;
        else
            v24 = true;
        end;

        if not v24 then
            return;
        end;

        local v25 = QuickFX({
            FX = script_vfx.SmokeFx,
            Maid = u6._maid,
            Anchor = HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.5, 0)
        });
        PlayAttachment(v25);
        table.insert(CleanupTable, v25);
        task.delay(1.1, function() -- Line: 242
            -- upvalues: u10 (ref), RealAnim (ref), Bind (ref), CleanupTable (ref), u7 (ref), Char (ref), EFP (ref), Able (ref), dtwait (ref), shared_sfx_ret (ref), u6 (ref), TweenService (ref), QuickFX (ref), script_vfx (ref), HumanoidRootPart (ref), LifeScale (ref), PlayAttachment (ref), u4 (ref), PlayMesh (ref), Random_new_ret (ref), PlayTween (ref)
            local v26;

            if u10 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u10 = true;
                v26 = false;
            else
                v26 = true;
            end;

            if not v26 then
                return;
            end;

            local function ad() -- Line: 247
                -- upvalues: CleanupTable (ref)
                local workspace_CurrentCamera = workspace.CurrentCamera;
                local v27 = script.vfx.RedScreen:Clone();
                v27.Parent = workspace.Thrown;
                v27.Anchored = true;
                v27.Position = Vector3.new(40000, 40000, 40000);
                table.insert(CleanupTable, v27);
                workspace.Camera:SetAttribute("paused", true);
                workspace_CurrentCamera.FieldOfView = game.Players.LocalPlayer:GetAttribute("S_FOV") or 70;
                workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
                workspace_CurrentCamera.CFrame = v27.CFrame * CFrame.new(0, 0, 7.5);

                return v27;
            end;

            local u28 = nil;
            (function() -- Line: 268, Name: EyeEvent
                -- upvalues: u7 (ref), Char (ref), ad (copy), EFP (ref), u28 (ref), Able (ref), dtwait (ref), u10 (ref), RealAnim (ref), Bind (ref), shared_sfx_ret (ref), u6 (ref), CleanupTable (ref), TweenService (ref), QuickFX (ref), script_vfx (ref), HumanoidRootPart (ref), LifeScale (ref), PlayAttachment (ref), u4 (ref), PlayMesh (ref), Random_new_ret (ref), PlayTween (ref)
                if u7 then
                    for _, child in pairs(Char:GetChildren()) do
                        if child:IsA("Accessory") and child:GetAttribute("EmoteBindThing") then
                            child:SetAttribute("ForceDestroy", true);
                        end;
                    end;

                    local v29 = ad();
                    v29.Parent = EFP;
                    u28 = v29;
                    Able({
                        On = true,
                        FX = v29
                    });

                    for _, descendant in pairs(v29:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            if descendant.Name == "Star" then
                                descendant:Emit(descendant:GetAttribute("EmitCount"));
                            elseif descendant.Name == "wavee" or descendant.Name == "Mist" then
                                task.delay(0.4, function() -- Line: 285
                                    -- upvalues: descendant (copy)
                                    descendant:Emit(descendant:GetAttribute("EmitCount"));
                                end);
                            elseif descendant.Name == "Star2" then
                                task.delay(0.9, function() -- Line: 290
                                    -- upvalues: descendant (copy)
                                    descendant:Emit(descendant:GetAttribute("EmitCount"));
                                end);
                            elseif descendant.Name == "water" or (descendant.Name == "black" or descendant.Name == "black2") then
                                task.delay(0.95, function() -- Line: 295
                                    -- upvalues: descendant (copy)
                                    descendant:Emit(descendant:GetAttribute("EmitCount"));
                                end);
                            end;
                        end;
                    end;
                end;

                dtwait(2);
                local v30;

                if u10 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                    u10 = true;
                    v30 = false;
                else
                    v30 = true;
                end;

                if not v30 then
                    return;
                end;

                if u28 then
                    Able({
                        On = false,
                        FX = u28
                    });
                end;

                if u7 then
                    shared_sfx_ret.Parent = Char.Torso;
                    workspace.Camera:SetAttribute("paused", false);
                    task.spawn(function() -- Line: 319
                        -- upvalues: u10 (ref), RealAnim (ref), Bind (ref)
                        local u31 = tick();
                        local u32 = nil;
                        u32 = shared.loop(function() -- Line: 321
                            -- upvalues: u31 (copy), u10 (ref), RealAnim (ref), Bind (ref), u32 (ref)
                            if tick() - u31 > 2 then
                                u32();
                            else
                                local v33;

                                if u10 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                                    u10 = true;
                                    v33 = false;
                                else
                                    v33 = true;
                                end;

                                if not v33 then
                                    u32();
                                end;
                            end;

                            shared.repfire({
                                Effect = "Camshake",
                                Intensity = 1
                            });
                        end, 60);
                        wait(2);
                        local v34;

                        if u10 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                            u10 = true;
                            v34 = false;
                        else
                            v34 = true;
                        end;

                        if not v34 then
                            return;
                        end;

                        local u35 = tick();
                        local u36 = nil;
                        u36 = shared.loop(function() -- Line: 335
                            -- upvalues: u35 (copy), u10 (ref), RealAnim (ref), Bind (ref), u36 (ref)
                            if tick() - u35 > 2 then
                                u36();
                            else
                                local v37;

                                if u10 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                                    u10 = true;
                                    v37 = false;
                                else
                                    v37 = true;
                                end;

                                if not v37 then
                                    u36();
                                end;
                            end;

                            shared.repfire({
                                Effect = "Camshake",
                                Intensity = 3
                            });
                        end, 60);
                    end);
                    local PrimaryPart = Char.PrimaryPart;
                    local workspace_CurrentCamera = workspace.CurrentCamera;
                    game.Players.LocalPlayer.CameraMinZoomDistance = 100;
                    local u38 = PrimaryPart.CFrame * CFrame.new(
                        0.121032715,
                        4.415802,
                        15.8661346,
                        0.999988973,
                        -0.000791892409,
                        0.00464361906,
                        -2.88034645e-8,
                        0.985767841,
                        0.168112651,
                        -0.00471064448,
                        -0.168110803,
                        0.985756874
                    );
                    workspace_CurrentCamera.CFrame = CFrame.new(u38.Position, (PrimaryPart.CFrame + PrimaryPart.CFrame.lookVector * 10).Position + Vector3.new(0, 2, 0));
                    workspace_CurrentCamera.CameraType = Enum.CameraType.Custom;
                    local u39 = tick();
                    local u40 = nil;
                    u40 = game:GetService("RunService").Heartbeat:Connect(function() -- Line: 354
                        -- upvalues: u39 (copy), u40 (ref), workspace_CurrentCamera (copy), u38 (copy), PrimaryPart (copy)
                        if tick() - u39 > 0.15 then
                            game.Players.LocalPlayer.CameraMinZoomDistance = 0.5;

                            return u40:Disconnect();
                        end;

                        workspace_CurrentCamera.CFrame = CFrame.new(u38.Position, (PrimaryPart.CFrame + PrimaryPart.CFrame.lookVector * 10).Position);
                    end);
                end;

                task.spawn(function() -- Line: 364, Name: AuraEvent
                    -- upvalues: u10 (ref), RealAnim (ref), Bind (ref), u6 (ref), CleanupTable (ref), Char (ref), TweenService (ref), QuickFX (ref), script_vfx (ref), HumanoidRootPart (ref), Able (ref), LifeScale (ref), PlayAttachment (ref), u4 (ref), PlayMesh (ref), dtwait (ref), Random_new_ret (ref), EFP (ref), PlayTween (ref)
                    local v41;

                    if u10 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                        u10 = true;
                        v41 = false;
                    else
                        v41 = true;
                    end;

                    if not v41 then
                        return;
                    end;

                    local v42 = u6._maid:give(Instance.new("Highlight"));
                    table.insert(CleanupTable, v42);
                    v42.DepthMode = Enum.HighlightDepthMode.Occluded;
                    v42.FillColor = Color3.fromRGB(0, 0, 0);
                    v42.FillTransparency = 0;
                    v42.OutlineTransparency = 1;
                    v42.Parent = Char;
                    TweenService:Create(v42, TweenInfo.new(4, Enum.EasingStyle.Sine), {
                        FillTransparency = 1
                    }):Play();
                    game.Debris:AddItem(v42, 4);
                    local v43 = QuickFX({
                        FX = script_vfx.LinesFx,
                        Maid = u6._maid,
                        Anchor = HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.5, 0)
                    });
                    Able({
                        On = true,
                        FX = v43
                    });
                    table.insert(CleanupTable, v43);
                    local v44 = QuickFX({
                        FX = script_vfx.Lightning,
                        Maid = u6._maid,
                        Anchor = HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.5, 0)
                    });
                    table.insert(CleanupTable, v44);

                    for _, descendant in pairs(v44:GetDescendants()) do
                        local v45;

                        if u10 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                            u10 = true;
                            v45 = false;
                        else
                            v45 = true;
                        end;

                        if not v45 then
                            return;
                        end;

                        if descendant:IsA("ParticleEmitter") or descendant:IsA("Beam") then
                            descendant.Enabled = true;
                        end;
                    end;

                    local v46 = nil;
                    local v47;

                    if u10 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                        u10 = true;
                        v47 = false;
                    else
                        v47 = true;
                    end;

                    if not v47 then
                        return;
                    end;

                    local v48 = QuickFX({
                        FX = script_vfx.Blast,
                        Maid = u6._maid,
                        Anchor = HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.5, 0)
                    });
                    v48:ScaleTo(3);
                    LifeScale({
                        Scale = 2.5,
                        FX = v48
                    });
                    PlayAttachment(v48);
                    local u49 = QuickFX({
                        FX = script_vfx.PreAura,
                        Maid = u6._maid,
                        Anchor = HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.5, 0)
                    });
                    u49:ScaleTo(0.5);
                    table.insert(CleanupTable, v48);
                    table.insert(CleanupTable, u49);
                    local u50 = u6._maid:give(Instance.new("NumberValue"));
                    table.insert(CleanupTable, u50);
                    u6._maid:giveTask(u50.Changed:Connect(function() -- Line: 433
                        -- upvalues: u10 (ref), RealAnim (ref), Bind (ref), u49 (copy), u50 (copy)
                        local v51;

                        if u10 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                            u10 = true;
                            v51 = false;
                        else
                            v51 = true;
                        end;

                        if not v51 then
                            return;
                        end;

                        u49:ScaleTo(u50.Value);
                    end));

                    for _, descendant in pairs(u49:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            local v52;

                            if u10 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                                u10 = true;
                                v52 = false;
                            else
                                v52 = true;
                            end;

                            if not v52 then
                                return;
                            end;

                            descendant.Lifetime = NumberRange.new(descendant.Lifetime.Min * 0.5, descendant.Lifetime.Max * 0.5);
                            descendant.Speed = NumberRange.new(descendant.Speed.Min * 2, descendant.Speed.Max * 2);
                        end;
                    end;

                    task.spawn(function() -- Line: 452
                        -- upvalues: u10 (ref), RealAnim (ref), Bind (ref), HumanoidRootPart (ref), script_vfx (ref), CleanupTable (ref), u4 (ref), PlayMesh (ref), dtwait (ref)
                        for i = 1, 28 do
                            local v53;

                            if u10 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                                u10 = true;
                                v53 = false;
                            else
                                v53 = true;
                            end;

                            if not (v53 and shared.OnScreen(HumanoidRootPart.Position)) then
                                return;
                            end;

                            local v54 = i * 0.3;
                            local v55 = script_vfx.Bright2:Clone();
                            table.insert(CleanupTable, v55);
                            local v56 = v54 / 10 * 20;

                            if u4 then
                                v56 = v56 / 1.125;
                            end;

                            v55:ScaleTo(v56);
                            local v57 = {
                                EndT = 0,
                                Model = v55
                            };
                            local v58 = HumanoidRootPart.CFrame * CFrame.new(0, v54 / 10 * 150, 0);
                            local CFrame_Angles = CFrame.Angles;
                            local math_random_ret = math.random(0, 360);
                            v57.Anchor = v58 * CFrame_Angles(0, math.rad(math_random_ret), 0);
                            v57.Info = TweenInfo.new(v54 / 50 + 0.2, Enum.EasingStyle.Quad);
                            PlayMesh(v57);
                            dtwait(0.06);
                            local _ = i;
                        end;
                    end);
                    u50.Value = u49:GetScale();
                    TweenService:Create(u50, TweenInfo.new(2.1, Enum.EasingStyle.Sine), {
                        Value = u4 and 2.5 or 4
                    }):Play();
                    Able({
                        On = true,
                        FX = u49
                    });
                    local task_delay_ret2 = task.delay(2.1, function() -- Line: 477
                        -- upvalues: Able (ref), u49 (copy)
                        Able({
                            On = false,
                            FX = u49
                        });
                    end);
                    table.insert(CleanupTable, task_delay_ret2);
                    local RaycastParams_new_ret = RaycastParams.new();
                    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
                    RaycastParams_new_ret.FilterDescendantsInstances = { workspace.Map, workspace.Built };
                    local u59 = u6._maid:give(Instance.new("NumberValue"));
                    u59.Value = 5;
                    table.insert(CleanupTable, u59);
                    TweenService:Create(u59, TweenInfo.new(2.1, Enum.EasingStyle.Sine), {
                        Value = u4 and 25 or 40
                    }):Play();
                    task.spawn(function() -- Line: 492
                        -- upvalues: HumanoidRootPart (ref), u10 (ref), RealAnim (ref), Bind (ref), Random_new_ret (ref), u59 (copy), RaycastParams_new_ret (copy), u6 (ref), script_vfx (ref), CleanupTable (ref), EFP (ref), TweenService (ref), dtwait (ref)
                        local CFrame2 = HumanoidRootPart.CFrame;
                        local v60 = tick();

                        while tick() - v60 < 2.1 do
                            local v61;

                            if u10 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                                u10 = true;
                                v61 = false;
                            else
                                v61 = true;
                            end;

                            if not v61 then
                                return;
                            end;

                            for i = 1, math.random(6, 9) do
                                local v62;

                                if u10 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                                    u10 = true;
                                    v62 = false;
                                else
                                    v62 = true;
                                end;

                                if not v62 then
                                    return;
                                end;

                                local v63 = CFrame2 * CFrame.new(Random_new_ret:NextNumber(-u59.Value, u59.Value), -HumanoidRootPart.Size.Y * 1.3, Random_new_ret:NextNumber(-u59.Value, u59.Value));
                                local v64 = game.Workspace:Raycast(v63.Position, Vector3.new(0, -30, 0), RaycastParams_new_ret);
                                local v65;

                                if v64 and shared.OnScreen(HumanoidRootPart.Position) then
                                    local u66 = u6._maid:give(script_vfx.Rock:Clone());
                                    table.insert(CleanupTable, u66);
                                    u66.Material = v64.Instance.Material;
                                    u66.Size = Vector3.new(0, 0, 0);
                                    u66.Color = v64.Instance.Color;
                                    local v67 = v63 * CFrame.new(0, Random_new_ret:NextNumber(40, 70), 0);
                                    local CFrame_Angles = CFrame.Angles;
                                    local math_random_ret = math.random(0, 360);
                                    local math_rad_ret = math.rad(math_random_ret);
                                    local math_random_ret2 = math.random(0, 360);
                                    local math_rad_ret2 = math.rad(math_random_ret2);
                                    local math_random_ret3 = math.random(0, 360);
                                    local v68 = v67 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(math_random_ret3)));
                                    table.insert(CleanupTable, v68);
                                    local CFrame_Angles2 = CFrame.Angles;
                                    local math_random_ret4 = math.random(0, 360);
                                    local math_rad_ret3 = math.rad(math_random_ret4);
                                    local math_random_ret5 = math.random(0, 360);
                                    local math_rad_ret4 = math.rad(math_random_ret5);
                                    local math_random_ret6 = math.random(0, 360);
                                    u66.CFrame = v63 * CFrame_Angles2(math_rad_ret3, math_rad_ret4, (math.rad(math_random_ret6)));
                                    u66.Parent = EFP;
                                    local TweenInfo_new_ret = TweenInfo.new(0.15, Enum.EasingStyle.Sine);
                                    local v69 = {};
                                    local v70 = Random_new_ret:NextNumber(2, 4);
                                    local v71 = Random_new_ret:NextNumber(2, 4);
                                    v69.Size = Vector3.new(v70, v71, Random_new_ret:NextNumber(2, 4));
                                    TweenService:Create(u66, TweenInfo_new_ret, v69):Play();
                                    local u72 = Random_new_ret:NextNumber(0.3, 0.5);
                                    task.delay(0.15, function() -- Line: 529
                                        -- upvalues: u10 (ref), RealAnim (ref), Bind (ref), TweenService (ref), u66 (copy), u72 (copy)
                                        local v73;

                                        if u10 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                                            u10 = true;
                                            v73 = false;
                                        else
                                            v73 = true;
                                        end;

                                        if not v73 then
                                            return;
                                        end;

                                        TweenService:Create(u66, TweenInfo.new(u72 - 0.15, Enum.EasingStyle.Sine), {
                                            Size = Vector3.new(0, 0, 0)
                                        }):Play();
                                    end);
                                    TweenService:Create(u66, TweenInfo.new(u72, Enum.EasingStyle.Sine), {
                                        CFrame = v68
                                    }):Play();
                                    game.Debris:AddItem(u66, u72 + 0.2);
                                    v65 = i;
                                else
                                    v65 = i;
                                end;
                            end;

                            local v74;

                            if u10 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                                u10 = true;
                                v74 = false;
                            else
                                v74 = true;
                            end;

                            if not v74 then
                                return;
                            end;

                            dtwait(0.06);
                        end;
                    end);
                    local v75;

                    if u10 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                        u10 = true;
                        v75 = false;
                    else
                        v75 = true;
                    end;

                    if not v75 then
                        return;
                    end;

                    dtwait(2.1);
                    local v76;

                    if u10 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                        u10 = true;
                        v76 = false;
                    else
                        v76 = true;
                    end;

                    if not v76 then
                        return;
                    end;

                    Able({
                        On = false,
                        FX = v43
                    });

                    for _, descendant in pairs(v44:GetDescendants()) do
                        if descendant:IsA("Beam") then
                            PlayTween(descendant, {
                                Time = 0.25,
                                EasingStyle = "Sine",
                                Goal = {
                                    Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                                }
                            });
                            game.Debris:AddItem(descendant, 0.25);
                        elseif descendant:IsA("ParticleEmitter") then
                            descendant.Enabled = false;
                        end;
                    end;

                    if v46 then
                        TweenService:Create(v46.partbg, TweenInfo.new(0.4, Enum.EasingStyle.Sine), {
                            Transparency = 1
                        }):Play();

                        for _, descendant in pairs(v46:GetDescendants()) do
                            local v77;

                            if u10 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                                u10 = true;
                                v77 = false;
                            else
                                v77 = true;
                            end;

                            if not v77 then
                                return;
                            end;

                            if descendant:IsA("Beam") then
                                PlayTween(descendant, {
                                    Time = 0.25,
                                    EasingStyle = "Sine",
                                    Goal = {
                                        Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                                    }
                                });
                                game.Debris:AddItem(descendant, 0.25);
                            elseif descendant:IsA("ParticleEmitter") then
                                descendant.Enabled = false;
                            end;
                        end;
                    end;

                    local v78 = QuickFX({
                        FX = u4 and script_vfx.BigAuraFx2 or script_vfx.BigAuraFx,
                        Maid = u6._maid,
                        Anchor = HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.5, 0) * CFrame.Angles(0, 0, 3.141592653589793)
                    });

                    for _, descendant in pairs(v78:GetDescendants()) do
                        local v79;

                        if u10 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                            u10 = true;
                            v79 = false;
                        else
                            v79 = true;
                        end;

                        if not v79 then
                            return;
                        end;

                        if descendant:IsA("ParticleEmitter") or descendant:IsA("Beam") then
                            descendant.Enabled = true;

                            if descendant:IsA("ParticleEmitter") then
                                descendant.Rate = descendant.Rate * 0.7;
                            end;
                        end;
                    end;

                    dtwait(1.6);
                    local v80;

                    if u10 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                        u10 = true;
                        v80 = false;
                    else
                        v80 = true;
                    end;

                    if not v80 then
                        return;
                    end;

                    for _, descendant in pairs(v78:GetDescendants()) do
                        local v81;

                        if u10 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                            u10 = true;
                            v81 = false;
                        else
                            v81 = true;
                        end;

                        if not v81 then
                            return;
                        end;

                        if descendant:IsA("Beam") then
                            PlayTween(descendant, {
                                Time = 0.25,
                                EasingStyle = "Sine",
                                Goal = {
                                    Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                                }
                            });
                            game.Debris:AddItem(descendant, 0.25);
                        elseif descendant:IsA("ParticleEmitter") then
                            descendant.Enabled = false;
                        end;
                    end;
                end);
            end)();
        end);
        dtwait(1.5);
        Able({
            On = true,
            FX = v25
        });
        dtwait(2);
        Able({
            On = false,
            FX = v25
        });
    end);
    wait(14);

    if not u9 then
        u9 = true;
        u6._maid:doCleaning();
    end;
end;

return v1;