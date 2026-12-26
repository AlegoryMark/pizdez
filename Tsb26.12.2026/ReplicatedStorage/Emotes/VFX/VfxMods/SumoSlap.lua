-- ModuleScript: SumoSlap
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/SumoSlap

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local u1 = workspace:FindFirstChild("Duel Choice") and 37.5 or 85;
local Maid = require(game.ReplicatedStorage.library).Maid;
local Thrown = game.Workspace.Thrown;
local script_Threader = require(script.Threader);
local TweenService = game:GetService("TweenService");
local Debris = game:GetService("Debris");
local script_vfx = script.vfx;
local workspace_Thrown = workspace.Thrown;
local Lighting = game:GetService("Lighting");
local u2 = {
    Brightness = 0,
    Contrast = 0,
    Saturation = 0.2,
    Tint = Color3.fromRGB(255, 255, 255)
};
local u35 = {
    {
        Time = 0.317,
        Threaded = true,

        Fn = function(p3: table) -- Line: 46, Name: Fn
            -- upvalues: Lighting (copy), Debris (copy), u2 (copy), TweenService (copy)
            local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect");
            ColorCorrectionEffect.Parent = Lighting;
            table.insert(p3.cleanup, ColorCorrectionEffect);
            local Character = p3.Character;
            local VfxModel = p3.VfxModel;
            local v4 = VfxModel.Torso.Ignite:Clone();
            v4.Parent = Character.Torso;
            table.insert(p3.cleanup, v4);

            for _, child in v4.Emit:GetChildren() do
                child:Emit(child:GetAttribute("EmitCount"));
            end;

            Debris:AddItem(v4, 4);
            local v5 = VfxModel.Arm.Slap:Clone();
            v5.Parent = Character["Right Arm"];
            v5.Flame.Flame:Emit(1);
            Debris:AddItem(v5, 3);
            table.insert(p3.cleanup, v5);

            if not p3.isOutsider then
                Lighting.ColorCorrection.Contrast = 1;
                Lighting.ColorCorrection.Saturation = 1;
                Lighting.Bloom.Size = 120;
                Lighting.Bloom.Intensity = 5;
                task.wait(0.05);
                Lighting.ColorCorrection.Contrast = 0.3;
                Lighting.ColorCorrection.Saturation = -0.6;
                Lighting.Bloom.Size = 60;
                Lighting.Bloom.Intensity = 5;
                local v6 = {
                    Contrast = u2.Contrast,
                    Saturation = u2.Saturation
                };
                local TweenInfo_new_ret = TweenInfo.new(0.25, Enum.EasingStyle.Linear);
                TweenService:Create(Lighting.ColorCorrection, TweenInfo_new_ret, v6):Play();
                local TweenInfo_new_ret2 = TweenInfo.new(0.25, Enum.EasingStyle.Linear);
                TweenService:Create(Lighting.Bloom, TweenInfo_new_ret2, {
                    Size = 35,
                    Intensity = 2
                }):Play();
            end;
        end
    },
    {
        Time = 0.967,
        Threaded = true,

        Fn = function(p7: table) -- Line: 105, Name: Fn
            -- upvalues: TweenService (copy), Lighting (copy)
            local Character = p7.Character;
            local _ = p7.VfxModel;
            local TweenInfo_new_ret = TweenInfo.new(0.25, Enum.EasingStyle.Linear);
            TweenService:Create(Lighting.ColorCorrection, TweenInfo_new_ret, {
                Contrast = 0.3,
                Saturation = 1
            }):Play();
            local PointLight = Character["Right Arm"].Slap.SecondThing.PointLight;
            PointLight.Enabled = true;
            PointLight.Range = 0;
            TweenService:Create(PointLight, TweenInfo.new(0.25, Enum.EasingStyle.Linear), {
                Range = 6
            }):Play();

            for _, descendant in Character["Right Arm"].Slap.SecondThing:GetDescendants() do
                if descendant:IsA("ParticleEmitter") then
                    descendant.Enabled = true;
                end;
            end;
        end
    },
    {
        Time = 1.8,
        Threaded = true,

        Fn = function(p8: table) -- Line: 134, Name: Fn
            -- upvalues: Lighting (copy), TweenService (copy), workspace_Thrown (copy), Debris (copy)
            local Character = p8.Character;
            local VfxModel = p8.VfxModel;
            Character.Torso.Ignite.Constant.Fire.Enabled = false;
            Character.Torso.Ignite.Constant.FireBack.Enabled = false;

            for _, descendant in Character["Right Arm"].Slap:GetDescendants() do
                if descendant:IsA("ParticleEmitter") then
                    descendant.Enabled = false;
                end;
            end;

            Character["Right Arm"].Slap.SecondThing.PointLight.Enabled = false;

            if not p8.isOutsider then
                Lighting.ColorCorrection.Contrast = 1;
                Lighting.ColorCorrection.Saturation = 2;
                local TweenInfo_new_ret = TweenInfo.new(0.5, Enum.EasingStyle.Linear);
                TweenService:Create(Lighting.ColorCorrection, TweenInfo_new_ret, {
                    Contrast = 0.4
                }):Play();
            end;

            VfxModel.PunchUp.Star.Enabled = true;

            for _, child in ipairs(VfxModel.PunchUp.Light:GetChildren()) do
                if not child:IsA("Attachment") then
                    child.Enabled = true;
                end;
            end;

            VfxModel.PunchUp.GroundSmoke.Attachment.Beam.Enabled = true;

            for _, child in ipairs(VfxModel.PunchUp.GroundSmoke.Attachment:GetChildren()) do
                if child:IsA("ParticleEmitter") then
                    child.Enabled = true;
                end;
            end;

            VfxModel.PunchUp.Beams.Beams.Enabled = true;
            local v9 = VfxModel.PunchWind:Clone();
            v9.Parent = workspace_Thrown;
            v9.Transparency = 0;
            Debris:AddItem(v9, 0.5);
            local v10 = {
                Size = Vector3.new(3, 8, 3),
                Position = v9.Position + Vector3.new(0, -2, 0),
                Transparency = 1
            };
            TweenService:Create(v9, TweenInfo.new(0.5), v10):Play();
            local v11 = VfxModel.PunchThing2:Clone();
            v11.Parent = workspace_Thrown;
            v11.Transparency = 0;
            Debris:AddItem(v11, 0.125);
            local v12 = {
                Size = Vector3.new(1, 10, 1),
                Position = v11.Position + Vector3.new(0, -5, 0),
                Transparency = 1
            };
            TweenService:Create(v11, TweenInfo.new(0.25, Enum.EasingStyle.Linear), v12):Play();
            local v13 = VfxModel.SwirlWind:Clone();
            v13.Parent = workspace_Thrown;
            v13.Transparency = 0;
            Debris:AddItem(v13, 0.75);
            local v14 = {
                Size = Vector3.new(10, 14, 10),
                Orientation = v13.Orientation + Vector3.new(0, 180, 0),
                Position = v13.Position + Vector3.new(0, -2, 0),
                Transparency = 1
            };
            TweenService:Create(v13, TweenInfo.new(0.75, Enum.EasingStyle.Quad), v14):Play();
            local v15 = VfxModel.PunchWindBeams:Clone();
            v15.Parent = workspace_Thrown;
            Debris:AddItem(v15, 3);
            local v16 = {
                Orientation = v15.Orientation + Vector3.new(0, 180, 0)
            };
            TweenService:Create(v15, TweenInfo.new(0.75, Enum.EasingStyle.Quad), v16):Play();

            for _, descendant in ipairs(v15:GetDescendants()) do
                if descendant:IsA("Beam") then
                    descendant.Enabled = true;
                    TweenService:Create(descendant, TweenInfo.new(0.75, Enum.EasingStyle.Linear), {
                        Width0 = 0,
                        Width1 = 0
                    }):Play();
                end;
            end;

            task.wait(0.1);

            for _, descendant in ipairs(VfxModel.PunchUp.Punch:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    descendant:Emit(descendant:GetAttribute("EmitCount"));
                end;
            end;

            VfxModel.PunchUp.CameraFlickers.Click.Enabled = true;
        end
    },
    {
        Time = 2.517,
        Threaded = true,

        Fn = function(p17: table) -- Line: 242, Name: Fn
            local _ = p17.Character;
            local VfxModel = p17.VfxModel;
            VfxModel.PunchUp.CameraFlickers.Click.Enabled = false;

            for _, descendant in VfxModel.PunchUp:GetDescendants() do
                if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("SpotLight")) then
                    descendant.Enabled = false;
                end;
            end;
        end
    },
    {
        Time = 3.233,
        Threaded = true,

        Fn = function(p18) -- Line: 258, Name: Fn
            local _ = p18.Character;
            local VfxModel = p18.VfxModel;
            task.wait(0.15);

            for _, descendant in VfxModel.SecondSlap:GetDescendants() do
                if descendant:IsA("ParticleEmitter") then
                    descendant:Emit(descendant:GetAttribute("EmitCount"));
                end;
            end;
        end
    },
    {
        Time = 3.843,
        Threaded = true,

        Fn = function(p19: table) -- Line: 274, Name: Fn
            -- upvalues: Lighting (copy), TweenService (copy)
            local _ = p19.Character;
            local VfxModel = p19.VfxModel;
            local v20;

            if p19.isOutsider then
                v20 = nil;
            else
                local v21 = {
                    Contrast = Lighting.ColorCorrection.Contrast,
                    Saturation = Lighting.ColorCorrection.Saturation,
                    Brightness = Lighting.ColorCorrection.Brightness
                };
                local TweenInfo_new_ret = TweenInfo.new(0.1, Enum.EasingStyle.Linear);
                v20 = TweenService:Create(Lighting.ColorCorrection, TweenInfo_new_ret, v21);
                Lighting.ColorCorrection.Saturation = -1;
                Lighting.ColorCorrection.Contrast = 5;
                Lighting.ColorCorrection.Brightness = 0.3;
            end;

            for _, descendant in ipairs(VfxModel.Hit2:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    descendant:Emit(descendant:GetAttribute("EmitCount"));
                end;
            end;

            VfxModel.Hit2.Light.SpotLight.Enabled = true;
            task.wait(0.05);
            VfxModel.Hit2.Light.SpotLight.Enabled = false;

            if v20 then
                v20:Play();
            end;
        end
    },
    {
        Time = 3.867,
        Threaded = true,

        Fn = function(p22) -- Line: 315, Name: Fn
            local _ = p22.Character;
            local VfxModel = p22.VfxModel;
            task.wait(0.15);

            for _, descendant in VfxModel.ThirdSlap:GetDescendants() do
                if descendant:IsA("ParticleEmitter") then
                    descendant:Emit(descendant:GetAttribute("EmitCount"));
                end;
            end;
        end
    },
    {
        Time = 4.033,
        Threaded = true,

        Fn = function(p23: table) -- Line: 331, Name: Fn
            -- upvalues: Lighting (copy), TweenService (copy)
            local _ = p23.Character;
            local VfxModel = p23.VfxModel;
            local v24;

            if p23.Character == game.Players.LocalPlayer.Character or p23.targetCharacter == game.Players.LocalPlayer.Character then
                local v25 = {
                    Contrast = Lighting.ColorCorrection.Contrast,
                    Saturation = Lighting.ColorCorrection.Saturation,
                    Brightness = Lighting.ColorCorrection.Brightness
                };
                local TweenInfo_new_ret = TweenInfo.new(0.1, Enum.EasingStyle.Linear);
                v24 = TweenService:Create(Lighting.ColorCorrection, TweenInfo_new_ret, v25);
                Lighting.ColorCorrection.Saturation = -1;
                Lighting.ColorCorrection.Contrast = 5;
                Lighting.ColorCorrection.Brightness = 0.3;
            else
                v24 = nil;
            end;

            for _, descendant in ipairs(VfxModel.Hit3:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    descendant:Emit(descendant:GetAttribute("EmitCount"));
                end;
            end;

            VfxModel.Hit3.Light.SpotLight.Enabled = true;
            task.wait(0.05);
            VfxModel.Hit3.Light.SpotLight.Enabled = false;

            if v24 then
                v24:Play();
            end;
        end
    },
    {
        Time = 4.617,
        Threaded = true,

        Fn = function(p26) -- Line: 366, Name: Fn
            local _ = p26.Character;
            local VfxModel = p26.VfxModel;
            task.wait(0.22);

            for _, descendant in VfxModel.ForthSlap:GetDescendants() do
                if descendant:IsA("ParticleEmitter") then
                    descendant:Emit(descendant:GetAttribute("EmitCount"));
                end;
            end;
        end
    },
    {
        Time = 4.967,
        Threaded = true,

        Fn = function(p27: table) -- Line: 381, Name: Fn
            -- upvalues: TweenService (copy), Lighting (copy), script_vfx (copy), Debris (copy)
            local _ = p27.Character;
            local VfxModel = p27.VfxModel;
            local v28, v29;

            if p27.isOutsider then
                v28 = nil;
                v29 = nil;
            else
                local TweenInfo_new_ret = TweenInfo.new(0.1, Enum.EasingStyle.Linear);
                v28 = TweenService:Create(Lighting.ColorCorrection, TweenInfo_new_ret, {
                    Contrast = 0,
                    Saturation = 0.2,
                    Brightness = 0
                });
                v29 = TweenService:Create(Lighting, TweenInfo.new(0.4, Enum.EasingStyle.Linear), {
                    ClockTime = 14.5
                });
                Lighting.ColorCorrection.Saturation = -1;
                Lighting.ColorCorrection.Contrast = 5;
                Lighting.ColorCorrection.Brightness = 0.3;
            end;

            for _, descendant in ipairs(VfxModel.Hit4:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    descendant:Emit(descendant:GetAttribute("EmitCount"));
                end;
            end;

            VfxModel.Hit4.Light.SpotLight.Enabled = true;
            task.wait(0.05);
            VfxModel.Hit4.Light.SpotLight.Enabled = false;
            local v30 = script_vfx.SlapFace.Slap:Clone();
            v30.Parent = p27.targetCharacter.Head;
            Debris:AddItem(v30, 0.7);

            if v28 then
                v28:Play();
            end;

            if v29 then
                v29:Play();
            end;
        end
    },
    {
        Time = 5.65,
        Threaded = true,

        Fn = function(p31: table) -- Line: 432, Name: Fn
            -- upvalues: Lighting (copy), u2 (copy), TweenService (copy), workspace_Thrown (copy), Debris (copy)
            task.wait(0.05);

            if not p31.isOutsider then
                Lighting.ColorCorrection.Brightness = 0.3;
                Lighting.ColorCorrection.Contrast = 0.2;
                Lighting.ColorCorrection.Saturation = 0.6;
                local v32 = {
                    Contrast = u2.Contrast,
                    Saturation = u2.Saturation,
                    Brightness = u2.Brightness
                };
                local TweenInfo_new_ret = TweenInfo.new(0.2, Enum.EasingStyle.Linear);
                TweenService:Create(Lighting.ColorCorrection, TweenInfo_new_ret, v32):Play();
            end;

            local _ = p31.Character;
            local VfxModel = p31.VfxModel;
            local v33 = VfxModel.GroundWindMesh:Clone();
            v33.Parent = workspace_Thrown;
            v33.Transparency = 0.5;
            Debris:AddItem(v33, 0.5);
            local v34 = {
                Size = Vector3.new(20, 3, 20),
                Orientation = v33.Orientation + Vector3.new(0, 180, 0),
                Transparency = 1
            };
            TweenService:Create(v33, TweenInfo.new(0.5, Enum.EasingStyle.Quad), v34):Play();

            for _, descendant in VfxModel.SmackGround:GetDescendants() do
                if descendant:IsA("ParticleEmitter") then
                    descendant:Emit(descendant:GetAttribute("EmitCount"));
                end;
            end;
        end
    }
};
local v36 = {};
local u37 = {};
u37.__index = u37;

function v36.FirstEvent(u38) -- Line: 475
    -- upvalues: u37 (copy), Maid (copy), Thrown (copy), script_Threader (copy), u1 (ref), RunService (copy), u35 (copy)
    local Char = u38.Char;
    local _ = Char.HumanoidRootPart;
    local Bind = u38.Bind;
    local u39 = setmetatable({}, u37);
    u39._maid = Maid.new();
    shared.NerfVfx({
        Script = script,
        Char = Char
    });
    local u40 = Char ~= game.Players.LocalPlayer.Character or u38.targChar ~= game.Players.LocalPlayer.Character;
    local u41 = false;
    local CleanupTable = u38.CleanupTable;
    local RealAnim = u38.RealAnim;

    local function _() -- Line: 497
        -- upvalues: u41 (ref), RealAnim (copy), Bind (copy)
        if not u41 and (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            return true;
        end;

        u41 = true;

        return false;
    end;

    local u42 = nil;
    local u43 = false;

    local function Clean() -- Line: 512
        -- upvalues: u43 (ref), u42 (ref), u39 (copy)
        if not u43 then
            u43 = true;

            if u42 then
                u42:Disconnect();
            end;

            u39._maid:doCleaning();
        end;
    end;

    u42 = Bind:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 524
        -- upvalues: Bind (copy), u41 (ref), u43 (ref), u42 (ref), u39 (copy)
        if not (Bind and Bind.Parent) then
            u41 = true;

            if not u43 then
                u43 = true;

                if u42 then
                    u42:Disconnect();
                end;

                u39._maid:doCleaning();
            end;

            return u42:Disconnect();
        end;
    end);
    task.spawn(function() -- Line: 551, Name: FirstEvent
        -- upvalues: Char (copy), Thrown (ref), CleanupTable (copy), u41 (ref), RealAnim (copy), Bind (copy), u40 (ref), u38 (copy), script_Threader (ref), u1 (ref), RunService (ref), u35 (ref)
        local v44 = Char;
        v44:FindFirstChild("CamRig");
        local HumanoidRootPart = v44:FindFirstChild("HumanoidRootPart");
        local v45 = script.vfx:Clone();
        v45:PivotTo(HumanoidRootPart.CFrame * CFrame.new(0, -2, 0.461532593));
        v45.Parent = Thrown;
        table.insert(CleanupTable, v45);
        v44:FindFirstChild("Left Arm");
        v44:FindFirstChild("Right Arm");

        local function _(p46) -- Line: 565
            -- upvalues: CleanupTable (ref)
            game.Debris:AddItem(p46, 15);
            table.insert(CleanupTable, p46);
        end;

        game.Debris:AddItem(v45, 15);
        table.insert(CleanupTable, v45);
        local u47 = {};
        local u48 = {};

        local function parent(p49, p50) -- Line: 575
            -- upvalues: u47 (copy), u41 (ref), RealAnim (ref), Bind (ref), CleanupTable (ref), u48 (copy)
            local v51 = p50[tostring(p49)];

            if not v51 then
                return;
            end;

            if not u47[p50] then
                u47[p50] = {};
            end;

            for _, child in pairs(p49:GetChildren()) do
                local v52;

                if u41 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                    u41 = true;
                    v52 = false;
                else
                    v52 = true;
                end;

                if not v52 then
                    return;
                end;

                local v53 = child:Clone();
                game.Debris:AddItem(v53, 15);
                table.insert(CleanupTable, v53);
                v53.Parent = v51;
                table.insert(u47[p50], v53);

                for _, descendant in pairs(v53:GetDescendants()) do
                    if descendant:IsA("Trail") then
                        table.insert(u47[p50], descendant);

                        if descendant.Attachment0 and descendant.Attachment1 then
                            u48[descendant] = {
                                Attachment0 = descendant.Attachment0.CFrame,
                                Attachment1 = descendant.Attachment1.CFrame
                            };
                        end;
                    end;
                end;
            end;

            if next(u48) then
                for i, v in pairs(u48) do
                    local v54;

                    if u41 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                        u41 = true;
                        v54 = false;
                    else
                        v54 = true;
                    end;

                    if not v54 then
                        return;
                    end;

                    local Attachment0 = v.Attachment0;
                    local Attachment1 = v.Attachment1;

                    if i.Parent and i.Parent.Parent then
                        local v55 = i;

                        for _, descendant in pairs(p50:GetDescendants()) do
                            if descendant:IsA("Attachment") then
                                local CFrame2 = descendant.CFrame;

                                if CFrame2 == Attachment0 then
                                    v55.Attachment0 = descendant;
                                elseif CFrame2 == Attachment1 then
                                    v55.Attachment1 = descendant;
                                end;
                            end;
                        end;
                    end;
                end;
            end;
        end;

        local u56 = {};
        local u58 = Char.DescendantAdded:Connect(function(p57) -- Line: 629
            -- upvalues: u56 (copy), CleanupTable (ref)
            if p57:IsA("ParticleEmitter") or (p57:IsA("Trail") or p57:IsA("Beam")) then
                if not p57:GetAttribute("Made") then
                    return;
                end;

                table.insert(u56, p57);
                game.Debris:AddItem(p57, 15);
                table.insert(CleanupTable, p57);
            end;
        end);
        table.insert(CleanupTable, u58);
        task.delay(5, function() -- Line: 641
            -- upvalues: u58 (ref)
            if u58 then
                u58:Disconnect();
            end;
        end);
        local u59 = {
            Character = v44,
            isOutsider = u40,
            VfxModel = v45,
            EffectsContainer = {},
            targetCharacter = u38.targChar,
            cleanup = CleanupTable
        };
        table.insert(CleanupTable, u59);
        local u60 = 1;
        local u61 = 0;
        local u62 = script_Threader();

        if u40 then
            local shared_sfx_ret = shared.sfx({
                SoundId = "rbxassetid://130615527450500",
                Volume = 1.2,
                Parent = Char.PrimaryPart,
                RollOffMaxDistance = u1
            });
            local shared_sfx_ret2 = shared.sfx({
                SoundId = "rbxassetid://73486330434629",
                Volume = 1.2,
                Parent = u38.targChar.PrimaryPart,
                RollOffMaxDistance = u1
            });
            table.insert(CleanupTable, shared_sfx_ret);
            table.insert(CleanupTable, shared_sfx_ret2);
            shared_sfx_ret:Play();
            shared_sfx_ret2:Play();
        else
            local shared_sfx_ret = shared.sfx({
                SoundId = "rbxassetid://130615527450500",
                Volume = 1.2,
                Parent = workspace,
                RollOffMaxDistance = u1
            });
            local shared_sfx_ret2 = shared.sfx({
                SoundId = "rbxassetid://73486330434629",
                Volume = 1.2,
                Parent = workspace,
                RollOffMaxDistance = u1
            });
            table.insert(CleanupTable, shared_sfx_ret);
            table.insert(CleanupTable, shared_sfx_ret2);
            shared_sfx_ret:Play();
            shared_sfx_ret2:Play();
        end;

        local u63 = nil;
        u63 = RunService.Heartbeat:Connect(function(p64: number) -- Line: 704
            -- upvalues: u35 (ref), u60 (ref), u61 (ref), u41 (ref), RealAnim (ref), Bind (ref), u63 (ref), u62 (copy), u59 (copy)
            local v65 = u35[u60];
            u61 = u61 + p64;

            if v65 then
                local Fn = v65.Fn;

                if v65.Time and u61 > v65.Time then
                    local v66;

                    if u41 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                        u41 = true;
                        v66 = false;
                    else
                        v66 = true;
                    end;

                    if not v66 then
                        u63:Disconnect();

                        return;
                    end;

                    if v65.Threaded then
                        u62.RunFunction(Fn, u59);
                    else
                        pcall(Fn, u59);
                    end;

                    u60 = u60 + 1;
                end;
            else
                u63:Disconnect();
            end;
        end);
    end);
    wait(15);

    if not u43 then
        u43 = true;

        if u42 then
            u42:Disconnect();
        end;

        u39._maid:doCleaning();
    end;
end;

return v36;