-- ModuleScript: Electric
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/Electric

-- Decompiled with Potassium's decompiler.

local v1 = {};
local library = require(game.ReplicatedStorage.library);
local _ = library.PlayAttachment;
local _ = library.Maid;
local _ = library.PlayTween;
local _ = library.CamShake;
local _ = library.PlayFlipBook;
local _ = library.dtwait;
local _ = library.EFP;
local _ = library.PlayMesh;
local _ = library.Impact;
local _ = library.GlassLight;
local _ = library.RaiseZIndex;
local _ = library.Able;
local _ = library.LifeScale;
local _ = library.QuickFX;
local _ = library.QuickWeld;
local _ = library.Yield;
local _ = library.ProcessPart;
local _ = library.WeldObject;
local _ = library.Bezier;
local _ = script.VFX;
local v2 = {};
v2.__index = v2;
Random.new();
game:GetService("TweenService");
game:GetService("PhysicsService");
local _ = game.Workspace.Camera;

function v1.FirstEvent(u3) -- Line: 47
    local Char = u3.Char;
    local _ = Char == game.Players.LocalPlayer.Character;
    shared.NerfVfx({
        Script = script,
        Char = Char
    });
    local _ = u3.CleanupTable;
    local RealAnim = u3.RealAnim;
    local targChar = u3.targChar;
    local Bind = u3.Bind;
    tick();
    local _ = Char.Humanoid;
    local _ = Char.HumanoidRootPart;
    local u4 = Char ~= game.Players.LocalPlayer.Character;

    local function GetTorsoCF() -- Line: 77
        -- upvalues: Char (copy)
        local _, v5, _ = Char.HumanoidRootPart.CFrame:ToOrientation();

        return CFrame.new(Char.Torso.Position) * CFrame.Angles(0, v5, 0);
    end;

    local u6 = false;

    local function _() -- Line: 83
        -- upvalues: u6 (ref), RealAnim (copy), Bind (copy)
        if not u6 and (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            return true;
        end;

        u6 = true;

        return false;
    end;

    local u7 = {};

    local function loadFOVKeyframes() -- Line: 94
        -- upvalues: u4 (ref), Char (copy), u7 (ref)
        if u4 then
            return;
        end;

        local eaiwsubriawu = Char:WaitForChild("CamRigWithLetterBox4"):FindFirstChild("eaiwsubriawu");

        if not eaiwsubriawu then
            return;
        end;

        u7 = {};

        for _, child in pairs(eaiwsubriawu:GetChildren()) do
            if child:IsA("Folder") then
                local v8 = tonumber(child.Name);
                local Values = child:FindFirstChild("Values");

                if Values then
                    local v9 = Values:FindFirstChild("0");

                    if v8 and (v9 and v9:IsA("NumberValue")) then
                        u7[v8] = v9.Value;
                    end;
                end;
            end;
        end;
    end;

    local u10 = game.Players.LocalPlayer:GetAttribute("S_FOV") or 70;

    local function interpolateFOV(p11) -- Line: 124
        -- upvalues: u7 (ref), u10 (copy)
        if not next(u7) then
            return u10;
        end;

        local v12 = u10;
        local v13 = u10;
        local v14 = nil;
        local v15 = nil;

        for i, v in pairs(u7) do
            if i <= p11 and (not v14 or v14 < i) then
                v12 = v;
                v14 = i;
            end;

            if p11 <= i and (not v15 or i < v15) then
                v13 = v;
                v15 = i;
            end;
        end;

        if v14 == v15 or not (v14 and v15) then
            return v12 or (v13 or u10);
        end;

        return v12 + (v13 - v12) * ((p11 - v14) / (v15 - v14));
    end;

    local u16 = nil;
    local u17 = false;
    local u18 = nil;

    local function Clean() -- Line: 164
        -- upvalues: u17 (ref), u16 (ref), u18 (ref)
        if not u17 then
            u17 = true;

            if u16 then
                u16:Disconnect();
            end;

            if u18 then
                u18();
            end;
        end;
    end;

    u16 = Bind:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 180
        -- upvalues: Bind (copy), u6 (ref), u17 (ref), u16 (ref), u18 (ref)
        if not (Bind and Bind.Parent) then
            u6 = true;

            if not u17 then
                u17 = true;

                if u16 then
                    u16:Disconnect();
                end;

                if u18 then
                    u18();
                end;
            end;

            return u16:Disconnect();
        end;
    end);
    task.delay(20, function() -- Line: 188
        -- upvalues: u16 (ref)
        if u16 then
            return u16:Disconnect();
        end;
    end);
    task.delay(20, function() -- Line: 194
        -- upvalues: u17 (ref), u16 (ref), u18 (ref)
        if not u17 then
            u17 = true;

            if u16 then
                u16:Disconnect();
            end;

            if u18 then
                u18();
            end;
        end;
    end);
    local v19;

    if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
        u6 = true;
        v19 = false;
    else
        v19 = true;
    end;

    if not v19 then
        return;
    end;

    local u20 = { {
            name = "Sword",
            attachTo = "Right Arm"
        }, {
            name = "Sheath",
            attachTo = "Torso"
        } };
    local Players = game:GetService("Players");
    local RunService = game:GetService("RunService");
    game:GetService("UserInputService");
    local Workspace = game:GetService("Workspace");
    local Lighting = game:GetService("Lighting");
    local LocalPlayer = Players.LocalPlayer;
    local CurrentCamera = Workspace.CurrentCamera;
    local FieldOfView = CurrentCamera.FieldOfView;
    local u21 = {
        Brightness = Lighting.Brightness,
        Ambient = Lighting.Ambient,
        ColorShift_Top = Lighting.ColorShift_Top,
        ColorShift_Bottom = Lighting.ColorShift_Bottom,
        ClockTime = Lighting.ClockTime
    };
    local u22 = {
        connections = {},
        animations = {},
        objects = {},
        tweens = {},
        particles = {},
        beams = {},
        trails = {},
        lights = {}
    };

    local function trackInstance(u23, p24, p25) -- Line: 240
        -- upvalues: u22 (copy)
        if not (u23 and u23:IsA("Instance")) then
            return u23;
        end;

        table.insert(p24 or u22.objects, u23);
        task.delay(p25 or 17, function() -- Line: 248
            -- upvalues: u23 (copy)
            if u23 and u23.Parent then
                pcall(function() -- Line: 250
                    -- upvalues: u23 (ref)
                    u23:Destroy();
                end);
            end;
        end);

        return u23;
    end;

    local u26 = false;
    local u27 = 0;
    local u28 = -1;
    local u29 = false;

    local function trackParticleEffect(p30) -- Line: 266
        -- upvalues: u22 (copy)
        if p30:IsA("ParticleEmitter") then
            table.insert(u22.particles, p30);

            return;
        end;

        if p30:IsA("Beam") then
            table.insert(u22.beams, p30);

            return;
        end;

        if p30:IsA("Trail") then
            table.insert(u22.trails, p30);

            return;
        end;

        if p30:IsA("PointLight") then
            table.insert(u22.lights, p30);
        end;
    end;

    local function enableParticleEffects(p31) -- Line: 278
        -- upvalues: trackParticleEffect (copy)
        if not (p31 and p31.Parent) then
            return;
        end;

        for _, descendant in pairs(p31:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
                descendant.Enabled = true;
                trackParticleEffect(descendant);
            elseif descendant:IsA("PointLight") then
                descendant.Enabled = true;
                trackParticleEffect(descendant);
            end;
        end;
    end;

    local function disableParticleEffects(p32) -- Line: 292
        for _, descendant in pairs(p32:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
                descendant.Enabled = false;
            elseif descendant:IsA("PointLight") then
                descendant.Enabled = false;
            end;
        end;
    end;

    local u33 = {
        imagelabel = {
            ImageColor3 = {
                [16] = Color3.new(0, 0, 0),
                [52] = Color3.new(0, 0, 0),
                [62] = Color3.new(0, 0, 0),
                [436] = Color3.new(0, 0, 0),
                [649] = Color3.new(0, 0, 0),
                [659] = Color3.new(0, 0, 0)
            },
            ImageTransparency = {
                [16] = 0,
                [52] = 0,
                [62] = 1,
                [436] = 1,
                [649] = 0,
                [659] = 1
            }
        }
    };

    local function impactPulse(u34, u35, u36) -- Line: 323
        -- upvalues: trackInstance (copy), u22 (copy), Lighting (copy), u26 (ref)
        local u37 = trackInstance(Instance.new("ColorCorrectionEffect"), u22.objects);

        if not u37 then
            return;
        end;

        u37.Name = "ImpactFrame";
        u37.Parent = Lighting;
        task.spawn(function() -- Line: 332
            -- upvalues: u35 (copy), u26 (ref), u34 (copy), trackInstance (ref), u22 (ref), Lighting (ref), u37 (copy), u36 (copy)
            for _, v in ipairs(u35) do
                if u26 then
                    break;
                end;

                local v38 = u34.vfx:FindFirstChild(v);

                if v38 then
                    local v39 = trackInstance(v38:Clone(), u22.objects);

                    if v39 then
                        v39.Parent = Lighting;
                        local Saturation = u37.Saturation;
                        u37.Saturation = 0;
                        task.wait(u36);

                        if u37 and u37.Parent then
                            u37.Saturation = Saturation;
                        end;

                        if v39 and v39.Parent then
                            v39:Destroy();
                        end;
                    end;
                end;
            end;
        end);
    end;

    local u40 = nil;
    local u41 = {
        victim = {
            Enabled = { true },
            OutlineTransparency = {
                [0] = 1,
                [334] = 0.6
            },
            OutlineColor = {
                [0] = Color3.new(1, 1, 1),
                [334] = Color3.new(0, 0, 0)
            },
            FillTransparency = { 1 },
            FillColor = { Color3.new(1, 0.65098, 0.0941177) }
        },
        user = {
            Enabled = {
                [0] = true,
                [443] = true,
                [448] = true,
                [479] = true,
                [726] = true
            },
            OutlineTransparency = { 1 },
            OutlineColor = { Color3.new(1, 1, 1) },
            FillTransparency = {
                [0] = 1,
                [443] = 1,
                [448] = 0.6,
                [479] = 1,
                [726] = 1
            },
            FillColor = {
                [0] = Color3.new(1, 0.65098, 0.0941177),
                [443] = Color3.new(1, 0.65098, 0.0941177),
                [448] = Color3.new(1, 0.65098, 0.0941177),
                [479] = Color3.new(1, 0.65098, 0.0941177),
                [726] = Color3.new(1, 0.65098, 0.0941177)
            }
        }
    };
    local u42 = nil;
    local u95 = {
        [19] = function(p43) -- Line: 416
            -- upvalues: enableParticleEffects (copy), u4 (ref)
            enableParticleEffects(p43.character.Sword.Attachment);

            if not u4 then
                enableParticleEffects(p43.cameraRig.camera.Beam);
            end;
        end,

        [26] = function(p44) -- Line: 423
            -- upvalues: enableParticleEffects (copy)
            enableParticleEffects(p44.character.Sheath);
        end,

        [62] = function(u45) -- Line: 427
            -- upvalues: enableParticleEffects (copy), disableParticleEffects (copy), u4 (ref), impactPulse (copy)
            enableParticleEffects(u45.vfx.Beam);
            disableParticleEffects(u45.character.Sword.Attachment);
            disableParticleEffects(u45.character.Sheath);

            if not u4 then
                disableParticleEffects(u45.cameraRig.camera.Beam);
            end;

            for _, descendant in pairs(u45.vfx.Beam:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    descendant:Emit(descendant:GetAttribute("EmitCount"));
                end;
            end;

            if not u4 then
                enableParticleEffects(u45.vfx.Rock);
                task.spawn(function() -- Line: 445
                    -- upvalues: u45 (copy)
                    task.wait(0.1);

                    for _, descendant in pairs(u45.vfx.Rock:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            task.spawn(function() -- Line: 450
                                -- upvalues: descendant (copy)
                                descendant.TimeScale = 0.02;
                            end);
                        end;
                    end;
                end);
                local Attachment = u45.cameraRig.camera:FindFirstChild("Attachment");

                if Attachment and Attachment:FindFirstChild("Flare") then
                    enableParticleEffects(Attachment.Flare);
                end;

                impactPulse(u45, { "White", "Blue", "White", "Black", "White" }, 0.022222222222222223);
            end;
        end,

        [73] = function(u46) -- Line: 465
            -- upvalues: disableParticleEffects (copy), trackParticleEffect (copy), u4 (ref), enableParticleEffects (copy)
            disableParticleEffects(u46.vfx.Beam);

            for _, descendant in pairs(u46.vfx.Hit1:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    descendant:Emit(descendant:GetAttribute("EmitCount"));
                    trackParticleEffect(descendant);
                end;
            end;

            if not u4 then
                enableParticleEffects(u46.vfx.Rock);
                task.spawn(function() -- Line: 478
                    -- upvalues: u46 (copy)
                    task.wait(0.1);
                    local vfx = u46.vfx;

                    if not vfx then
                        return;
                    end;

                    if not vfx:FindFirstChild("Rock") then
                        return;
                    end;

                    for _, descendant in pairs(u46.vfx.Rock:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            task.spawn(function() -- Line: 490
                                -- upvalues: descendant (copy)
                                descendant.TimeScale = 0.02;
                            end);
                        end;
                    end;
                end);
            end;
        end,

        [85] = function(p47) -- Line: 499
            -- upvalues: u4 (ref), impactPulse (copy)
            if not u4 then
                impactPulse(p47, { "White", "Blue", "White", "Black", "White" }, 0.025);
            end;
        end,

        [91] = function(p48) -- Line: 505
            -- upvalues: u4 (ref), enableParticleEffects (copy), disableParticleEffects (copy)
            local v49 = not u4 and p48.cameraRig.camera:FindFirstChild("Attachment");

            if v49 then
                enableParticleEffects(v49);
            end;

            if p48.vfx.MeshVFX then
                local ReplicatedStorage = game:GetService("ReplicatedStorage");
                local success, result = pcall(function() -- Line: 515
                    -- upvalues: ReplicatedStorage (copy)
                    return require(ReplicatedStorage.MeshEmitModule);
                end);

                if success and result then
                    for _, v in pairs({
                        MeshVFX = p48.vfx.MeshVFX.VFX1
                    }) do
                        if v and v:FindFirstChild("Start") then
                            result(v.Start);
                        end;
                    end;
                end;
            end;

            disableParticleEffects(p48.vfx.Beam);
        end,

        [158] = function(p50) -- Line: 535
            -- upvalues: u4 (ref), disableParticleEffects (copy)
            local v51 = not u4 and p50.cameraRig.camera:FindFirstChild("Attachment");

            if v51 then
                disableParticleEffects(v51);
                local Flare = v51:FindFirstChild("Flare");

                if Flare then
                    disableParticleEffects(Flare);
                end;
            end;
        end,

        [174] = function(p52) -- Line: 549
            -- upvalues: enableParticleEffects (copy), trackParticleEffect (copy)
            enableParticleEffects(p52.vfx.Charge);
            local Charge = p52.vfx:FindFirstChild("Charge");

            if Charge then
                local Attachment = Charge:FindFirstChild("Attachment");
                local v53 = Attachment and Attachment:FindFirstChild("PointLight");

                if v53 then
                    v53.Enabled = true;
                    trackParticleEffect(v53);
                end;
            end;
        end,

        [196] = function(p54) -- Line: 566
            -- upvalues: u40 (ref), Char (copy), u4 (ref), trackParticleEffect (copy), disableParticleEffects (copy), enableParticleEffects (copy), impactPulse (copy)
            if u40 then
                local RaycastParams_new_ret = RaycastParams.new();
                RaycastParams_new_ret.FilterDescendantsInstances = { workspace.Map, workspace.Built };
                RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
                local v55 = workspace:Raycast(Char.Torso.Position, Vector3.new(0, -15, 0), RaycastParams_new_ret);

                if v55 then
                    for _, child in pairs(u40:GetChildren()) do
                        if child:IsA("BasePart") then
                            if v55 then
                                child.Material = v55.Material;
                                child.Color = v55.Instance.Color;
                            end;

                            local v56 = child:FindFirstChildOfClass("Texture");

                            if v56 then
                                v56:Destroy();
                            end;
                        end;
                    end;
                end;
            end;

            if not u4 and p54.cameraRig:FindFirstChild("camera2") then
                for _, descendant in pairs(p54.cameraRig.camera2:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        descendant:Emit(descendant:GetAttribute("EmitCount"));
                        trackParticleEffect(descendant);
                    end;
                end;
            end;

            disableParticleEffects(p54.vfx.Charge);

            if u4 then
                for _, descendant in pairs(p54.vfx.Charge2:GetDescendants()) do
                    if descendant:IsA("Beam") or descendant:IsA("Trail") then
                        descendant.Enabled = true;
                    end;

                    if descendant:IsA("ParticleEmitter") and not descendant:GetAttribute("crep") then
                        local v57 = tostring(descendant);

                        if not v57:find("Rocks") then
                            if not v57:find("Dust") then
                                descendant.Enabled = true;
                            end;
                        end;
                    end;
                end;
            else
                enableParticleEffects(p54.vfx.Charge2);
            end;

            local Charge = p54.vfx:FindFirstChild("Charge");

            if Charge then
                local Attachment = Charge:FindFirstChild("Attachment");
                local v58 = Attachment and Attachment:FindFirstChild("PointLight");

                if v58 then
                    v58.Enabled = true;
                    trackParticleEffect(v58);
                end;
            end;

            if not u4 then
                impactPulse(p54, { "White", "Blue", "White", "Black", "White", "White", "Blue", "White", "Black", "White" }, 0.043478260869565216);
            end;
        end,

        [261] = function(p59) -- Line: 639
            -- upvalues: u4 (ref), enableParticleEffects (copy)
            if u4 then
                return;
            end;

            local Attachment = p59.cameraRig.camera:FindFirstChild("Attachment");

            if Attachment then
                enableParticleEffects(Attachment);
                local Flare = Attachment:FindFirstChild("Flare");

                if Flare then
                    enableParticleEffects(Flare);
                end;
            end;
        end,

        [317] = function(p60) -- Line: 654
            -- upvalues: enableParticleEffects (copy), u4 (ref), impactPulse (copy)
            local BeamLine = p60.vfx:FindFirstChild("BeamLine");

            if BeamLine then
                local v61 = nil;

                for _, child in pairs(BeamLine:GetChildren()) do
                    if child.Name == "Beam1" and child:IsA("Part") then
                        v61 = child;
                        break;
                    end;
                end;

                if v61 then
                    enableParticleEffects(v61);
                end;
            end;

            if not u4 then
                impactPulse(p60, { "White", "Blue", "White", "Black", "White", "White", "Blue", "White", "Black", "White" }, 0.043478260869565216);
            end;
        end,

        [329] = function(p62) -- Line: 675
            -- upvalues: disableParticleEffects (copy)
            disableParticleEffects(p62.vfx.Charge2);
            local Charge = p62.vfx:FindFirstChild("Charge");

            if Charge then
                local Attachment = Charge:FindFirstChild("Attachment");
                local v63 = Attachment and Attachment:FindFirstChild("PointLight");

                if v63 then
                    v63.Enabled = false;
                end;
            end;
        end,

        [350] = function(p64) -- Line: 690
            -- upvalues: u42 (ref), trackParticleEffect (copy), u4 (ref), disableParticleEffects (copy)
            for _, child in pairs(u42:GetChildren()) do
                if child:IsA("ParticleEmitter") then
                    child:Emit(child:GetAttribute("EmitCount"));
                    trackParticleEffect(child);
                end;
            end;

            if u4 then
                return;
            end;

            local Attachment = p64.cameraRig.camera:FindFirstChild("Attachment");

            if Attachment then
                disableParticleEffects(Attachment);
            end;
        end,

        [359] = function(p65) -- Line: 712
            -- upvalues: enableParticleEffects (copy), u42 (ref), trackParticleEffect (copy), u4 (ref), disableParticleEffects (copy)
            local BeamLine = p65.vfx:FindFirstChild("BeamLine");

            if BeamLine then
                local v66 = nil;

                for _, child in pairs(BeamLine:GetChildren()) do
                    if child.Name == "Beam2" and child:IsA("Part") then
                        v66 = child;
                        break;
                    end;
                end;

                if v66 then
                    enableParticleEffects(v66);
                end;
            end;

            for _, child in pairs(u42:GetChildren()) do
                if child:IsA("ParticleEmitter") then
                    child:Emit(child:GetAttribute("EmitCount"));
                    trackParticleEffect(child);
                end;
            end;

            if u4 then
                return;
            end;

            local Attachment = p65.cameraRig.camera:FindFirstChild("Attachment");
            local v67 = Attachment and Attachment:FindFirstChild("Flare");

            if v67 then
                disableParticleEffects(v67);
            end;
        end,

        [368] = function(p68) -- Line: 746
            -- upvalues: enableParticleEffects (copy)
            local BeamLine = p68.vfx:FindFirstChild("BeamLine");

            if BeamLine then
                local v69 = nil;

                for _, child in pairs(BeamLine:GetChildren()) do
                    if child.Name == "Beam3" and child:IsA("Part") then
                        v69 = child;
                        break;
                    end;
                end;

                if v69 then
                    enableParticleEffects(v69);
                end;
            end;
        end,

        [376] = function(p70) -- Line: 763
            -- upvalues: enableParticleEffects (copy), u42 (ref), trackParticleEffect (copy)
            local BeamLine = p70.vfx:FindFirstChild("BeamLine");

            if BeamLine then
                local v71 = nil;

                for _, child in pairs(BeamLine:GetChildren()) do
                    if child.Name == "Beam4" and child:IsA("Part") then
                        v71 = child;
                        break;
                    end;
                end;

                if v71 then
                    enableParticleEffects(v71);
                end;
            end;

            for _, child in pairs(u42:GetChildren()) do
                if child:IsA("ParticleEmitter") then
                    child:Emit(child:GetAttribute("EmitCount"));
                    trackParticleEffect(child);
                end;
            end;
        end,

        [383] = function(p72) -- Line: 787
            -- upvalues: enableParticleEffects (copy), u42 (ref), trackParticleEffect (copy)
            local BeamLine = p72.vfx:FindFirstChild("BeamLine");

            if BeamLine then
                local v73 = nil;

                for _, child in pairs(BeamLine:GetChildren()) do
                    if child.Name == "Beam5" and child:IsA("Part") then
                        v73 = child;
                        break;
                    end;
                end;

                if v73 then
                    enableParticleEffects(v73);
                end;
            end;

            for _, child in pairs(u42:GetChildren()) do
                if child:IsA("ParticleEmitter") then
                    child:Emit(child:GetAttribute("EmitCount"));
                    trackParticleEffect(child);
                end;
            end;
        end,

        [391] = function(p74) -- Line: 811
            -- upvalues: enableParticleEffects (copy)
            local BeamLine = p74.vfx:FindFirstChild("BeamLine");

            if BeamLine then
                local v75 = nil;

                for _, child in pairs(BeamLine:GetChildren()) do
                    if child.Name == "Beam6" and child:IsA("Part") then
                        v75 = child;
                        break;
                    end;
                end;

                if v75 then
                    enableParticleEffects(v75);
                end;
            end;
        end,

        [397] = function(p76) -- Line: 828
            -- upvalues: enableParticleEffects (copy)
            local BeamLine = p76.vfx:FindFirstChild("BeamLine");

            if BeamLine then
                local v77 = nil;

                for _, child in pairs(BeamLine:GetChildren()) do
                    if child.Name == "Beam7" and child:IsA("Part") then
                        v77 = child;
                        break;
                    end;
                end;

                if v77 then
                    enableParticleEffects(v77);
                end;
            end;
        end,

        [403] = function(p78) -- Line: 845
            -- upvalues: enableParticleEffects (copy)
            local BeamLine = p78.vfx:FindFirstChild("BeamLine");

            if BeamLine then
                local v79 = nil;

                for _, child in pairs(BeamLine:GetChildren()) do
                    if child.Name == "Beam8" and child:IsA("Part") then
                        v79 = child;
                        break;
                    end;
                end;

                if v79 then
                    enableParticleEffects(v79);
                end;
            end;
        end,

        [409] = function(p80) -- Line: 862
            -- upvalues: enableParticleEffects (copy), u42 (ref), trackParticleEffect (copy)
            local BeamLine = p80.vfx:FindFirstChild("BeamLine");

            if BeamLine then
                local v81 = nil;

                for _, child in pairs(BeamLine:GetChildren()) do
                    if child.Name == "Beam9" and child:IsA("Part") then
                        v81 = child;
                        break;
                    end;
                end;

                if v81 then
                    enableParticleEffects(v81);
                end;
            end;

            for _, child in pairs(u42:GetChildren()) do
                if child:IsA("ParticleEmitter") then
                    child:Emit(child:GetAttribute("EmitCount"));
                    trackParticleEffect(child);
                end;
            end;
        end,

        [436] = function(p82) -- Line: 885
            -- upvalues: disableParticleEffects (copy), enableParticleEffects (copy), trackParticleEffect (copy), u4 (ref), impactPulse (copy)
            local BeamLine = p82.vfx:FindFirstChild("BeamLine");

            if BeamLine then
                for i = 1, 9 do
                    local v83 = i;
                    local v84 = nil;

                    for _, child in pairs(BeamLine:GetChildren()) do
                        if child.Name == "Beam" .. v83 and child:IsA("Part") then
                            v84 = child;
                            break;
                        end;
                    end;

                    if v84 then
                        disableParticleEffects(v84);
                    end;
                end;
            end;

            enableParticleEffects(p82.vfx.Speed);

            for _, descendant in pairs(p82.vfx.Ground:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    descendant:Emit(descendant:GetAttribute("EmitCount"));
                    trackParticleEffect(descendant);
                end;
            end;

            local v85 = nil;

            for _, child in pairs(p82.vfx.Slash:GetChildren()) do
                if child.Name == "Slash" and child:IsA("Part") then
                    v85 = child;
                    break;
                end;
            end;

            if v85 then
                enableParticleEffects(v85);
            end;

            if u4 then
                return;
            end;

            if p82.cameraRig:FindFirstChild("camera3") then
                enableParticleEffects(p82.cameraRig.camera3);
            end;

            local Attachment = p82.cameraRig.camera:FindFirstChild("Attachment");

            if Attachment then
                enableParticleEffects(Attachment);
                local Flare = Attachment:FindFirstChild("Flare");

                if Flare then
                    enableParticleEffects(Flare);
                end;
            end;

            impactPulse(p82, { "White", "Blue", "White", "Black", "White" }, 0.041666666666666664);
        end,

        [452] = function(p86) -- Line: 955
            -- upvalues: disableParticleEffects (copy), u4 (ref)
            disableParticleEffects(p86.vfx.Speed);

            if not u4 and p86.cameraRig:FindFirstChild("camera3") then
                disableParticleEffects(p86.cameraRig.camera3);
            end;
        end,

        [591] = function(p87) -- Line: 965
            -- upvalues: enableParticleEffects (copy), u4 (ref)
            enableParticleEffects(p87.character.Sword.Attachment);

            if not u4 then
                enableParticleEffects(p87.cameraRig.camera.Beam);
            end;
        end,

        [635] = function(p88) -- Line: 972
            -- upvalues: targChar (copy), Char (copy), Char (copy), enableParticleEffects (copy), disableParticleEffects (copy), u4 (ref), impactPulse (copy)
            local Character = game.Players.LocalPlayer.Character;
            local u89 = targChar == Character and true or Char == Character;
            task.delay(0.1, function() -- Line: 977
                -- upvalues: Char (ref), u89 (copy), Char (ref)
                if game.Players.LocalPlayer.Character == Char then
                    shared.sfx({
                        SoundId = "rbxassetid://76591847117263",
                        Parent = u89 and game.Players.LocalPlayer.PlayerGui or Char.PrimaryPart,
                        Volume = u89 and 2 or 4
                    }):Play();
                end;
            end);
            enableParticleEffects(p88.vfx.HitLast);
            disableParticleEffects(p88.character.Sword.Attachment);
            local v90 = nil;

            for _, child in pairs(p88.vfx.Slash:GetChildren()) do
                if child.Name == "Slash" and child:IsA("Part") then
                    v90 = child;
                    break;
                end;
            end;

            if v90 then
                disableParticleEffects(v90);
            end;

            if u4 then
                return;
            end;

            disableParticleEffects(p88.cameraRig.camera.Beam);
            impactPulse(p88, { "White", "Blue", "White", "Black", "White" }, 0.041666666666666664);
        end,

        [697] = function(p91) -- Line: 1010
            -- upvalues: disableParticleEffects (copy)
            disableParticleEffects(p91.vfx.HitLast);
        end,

        [705] = function(p92) -- Line: 1014
            -- upvalues: enableParticleEffects (copy)
            local Flash = p92.vfx:FindFirstChild("Flash");

            if Flash then
                enableParticleEffects(Flash);
            end;
        end,

        [726] = function(p93) -- Line: 1021
            -- upvalues: disableParticleEffects (copy)
            disableParticleEffects(p93.vfx.Flash);
        end,

        [742] = function(p94) -- Line: 1025
            -- upvalues: disableParticleEffects (copy)
            disableParticleEffects(p94.vfx.Rock);

            for _, descendant in pairs(p94.vfx.Rock:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    task.spawn(function() -- Line: 1030
                        -- upvalues: descendant (copy)
                        descendant.TimeScale = 1;
                    end);
                end;
            end;
        end
    };

    local function executeFrameEvents(p96, u97) -- Line: 1038
        -- upvalues: u28 (ref), u95 (copy)
        local math_floor_ret = math.floor(p96 + 0.5);

        if u28 < 0 then
            u28 = math_floor_ret - 1;
        end;

        local v98 = u28 + 1;

        if u28 < math_floor_ret then
            u28 = math_floor_ret;
        end;

        for i = v98, math_floor_ret do
            local v99;

            if u95[i] then
                task.spawn(function() -- Line: 1052
                    -- upvalues: u95 (ref), i (copy), u97 (copy)
                    local success, result = pcall(u95[i], u97);

                    if not success then
                        warn("Frame event error at frame", i, ":", result);
                    end;
                end);
                v99 = i;
            else
                v99 = i;
            end;
        end;
    end;

    local function getCurrentFrame(p100) -- Line: 1062
        return p100 * 60;
    end;

    u18 = function() -- Line: 1067
        -- upvalues: u26 (ref), u29 (ref), u22 (copy), u4 (ref), targChar (copy), CurrentCamera (copy), FieldOfView (copy), u21 (copy), Lighting (copy)
        if u26 then
            return;
        end;

        u26 = true;
        u29 = false;
        local Character = game.Players.LocalPlayer.Character;

        for _, v in pairs(u22.connections) do
            if v then
                v:Disconnect();
            end;
        end;

        for _, v in pairs(u22.animations) do
            if v then
                v:Stop();
                v:Destroy();
            end;
        end;

        if (not u4 or targChar == Character) and (Character and Character:FindFirstChild("Humanoid")) then
            local _ = Character.Humanoid;
            local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart");

            if HumanoidRootPart then
                HumanoidRootPart.CFrame = CFrame.new(HumanoidRootPart.Position);
                HumanoidRootPart.Anchored = false;
                HumanoidRootPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
                HumanoidRootPart.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
            end;
        end;

        for _, v in pairs(u22.objects) do
            if v and v.Parent then
                v:Destroy();
            end;
        end;

        for _, v in pairs(u22.tweens) do
            if v then
                v:Cancel();
            end;
        end;

        for _, v in pairs(u22.particles) do
            if v and v.Parent then
                v.Enabled = false;
            end;
        end;

        for _, v in pairs(u22.beams) do
            if v and v.Parent then
                v.Enabled = false;
            end;
        end;

        for _, v in pairs(u22.trails) do
            if v and v.Parent then
                v.Enabled = false;
            end;
        end;

        for _, v in pairs(u22.lights) do
            if v and v.Parent then
                v.Enabled = false;
            end;
        end;

        if not u4 or targChar == Character then
            CurrentCamera.CameraType = Enum.CameraType.Custom;
            CurrentCamera.FieldOfView = FieldOfView;
        end;

        if not u4 then
            for i, v in pairs(u21) do
                Lighting[i] = v;
            end;
        end;

        local ImpactFrame = Lighting:FindFirstChild("ImpactFrame");

        if ImpactFrame then
            ImpactFrame:Destroy();
        end;

        u22.connections = {};
        u22.animations = {};
        u22.objects = {};
        u22.tweens = {};
        u22.particles = {};
        u22.beams = {};
        u22.trails = {};
        u22.lights = {};
        u26 = false;
    end;

    local function interpolateHighlightProperty(p101, p102, p103) -- Line: 1180
        if not next(p101) then
            return nil;
        end;

        local v104 = nil;
        local v105 = nil;
        local v106 = nil;
        local v107 = nil;

        for i, v in pairs(p101) do
            if i <= p102 and (not v104 or v104 < i) then
                v106 = v;
                v104 = i;
            end;

            if p102 <= i and (not v105 or i < v105) then
                v107 = v;
                v105 = i;
            end;
        end;

        if v104 == v105 or not (v104 and v105) then
            return v106 or v107;
        end;

        local v108 = (p102 - v104) / (v105 - v104);

        if p103 == "Color3" then
            return v106:lerp(v107, v108);
        end;

        if p103 == "number" then
            return v106 + (v107 - v106) * v108;
        end;

        return v107;
    end;

    local function updateHighlights(p109, p110, p111) -- Line: 1216
        -- upvalues: u41 (copy), interpolateHighlightProperty (copy)
        local Highlight = p109:FindFirstChild("Highlight");
        local Highlight2 = p110:FindFirstChild("Highlight");

        if Highlight and u41.user then
            local user = u41.user;
            Highlight.Enabled = interpolateHighlightProperty(user.Enabled, p111, "boolean") or true;
            Highlight.OutlineTransparency = interpolateHighlightProperty(user.OutlineTransparency, p111, "number") or 1;
            Highlight.OutlineColor = interpolateHighlightProperty(user.OutlineColor, p111, "Color3") or Color3.new(1, 1, 1);
            Highlight.FillTransparency = interpolateHighlightProperty(user.FillTransparency, p111, "number") or 1;
            Highlight.FillColor = interpolateHighlightProperty(user.FillColor, p111, "Color3") or Color3.new(1, 0.65098, 0.0941177);
        end;

        if Highlight2 and u41.victim then
            local victim = u41.victim;
            Highlight2.Enabled = interpolateHighlightProperty(victim.Enabled, p111, "boolean") or true;
            Highlight2.OutlineTransparency = interpolateHighlightProperty(victim.OutlineTransparency, p111, "number") or 1;
            Highlight2.OutlineColor = interpolateHighlightProperty(victim.OutlineColor, p111, "Color3") or Color3.new(1, 1, 1);
            Highlight2.FillTransparency = interpolateHighlightProperty(victim.FillTransparency, p111, "number") or 1;
            Highlight2.FillColor = interpolateHighlightProperty(victim.FillColor, p111, "Color3") or Color3.new(1, 0.65098, 0.0941177);
        end;
    end;

    local function updateImageLabel(p112, p113) -- Line: 1239
        -- upvalues: u33 (copy), interpolateHighlightProperty (copy)
        if not (p112 and u33.imagelabel) then
            return;
        end;

        local imagelabel = u33.imagelabel;

        if imagelabel.ImageColor3 then
            p112.ImageColor3 = interpolateHighlightProperty(imagelabel.ImageColor3, p113, "Color3") or Color3.new(1, 1, 1);
        end;

        if imagelabel.ImageTransparency then
            p112.ImageTransparency = interpolateHighlightProperty(imagelabel.ImageTransparency, p113, "number") or 0;
        end;
    end;

    local function loadAnimation(p114, p115, p116) -- Line: 1254
        -- upvalues: u22 (copy)
        local v117 = p114:LoadAnimation(p115);
        u22.animations[p116] = v117;

        return v117;
    end;

    local function runCutscene() -- Line: 1261
        -- upvalues: u29 (ref), targChar (copy), LocalPlayer (copy), Char (copy), u4 (ref), u3 (copy), u17 (ref), loadFOVKeyframes (copy), trackInstance (copy), u22 (copy), u42 (ref), u20 (copy), Lighting (copy), u40 (ref), Workspace (copy), RunService (copy), u26 (ref), u27 (ref), executeFrameEvents (copy), updateHighlights (copy), updateImageLabel (copy), interpolateFOV (copy)
        if u29 then
            return;
        end;

        local u118 = targChar;
        local Character = LocalPlayer.Character;
        local CamRigWithLetterBox4 = Char:FindFirstChild("CamRigWithLetterBox4");

        if not (CamRigWithLetterBox4 or u4 and (u118 ~= Character and u3.CutsceneBind ~= Character)) then
            CamRigWithLetterBox4 = Char:WaitForChild("CamRigWithLetterBox4", 3);
        end;

        if not (u4 or CamRigWithLetterBox4) then
            return warn("nah");
        end;

        if u17 then
            return;
        end;

        loadFOVKeyframes();
        local v119 = trackInstance(Instance.new("Highlight"));
        v119.OutlineTransparency = 1;
        v119.FillTransparency = 1;
        v119.Parent = Char;
        local v120 = trackInstance(Instance.new("Highlight"));
        v120.OutlineTransparency = 1;
        v120.FillTransparency = 1;
        v120.Parent = u118;
        local u121 = trackInstance(script.VFX:Clone(), u22.objects);
        task.delay(15, function() -- Line: 1298
            -- upvalues: u121 (copy)
            if u121 and u121.Parent then
                u121:Destroy();
            end;
        end);
        u121.Name = "VFX";
        u121:PivotTo(Char.HumanoidRootPart.CFrame * CFrame.new(0, -3.65, 0));

        if u4 then
            for _, descendant in pairs(u121.CloudFx:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
                    descendant.Enabled = false;
                end;
            end;
        end;

        u121.Parent = workspace.Thrown;
        local u122 = trackInstance(script.Misc.vignetteUI:Clone(), u22.objects);
        task.delay(15, function() -- Line: 1316
            -- upvalues: u122 (copy)
            if u122 and u122.Parent then
                u122:Destroy();
            end;
        end);

        if not u4 then
            u122.Parent = LocalPlayer.PlayerGui;
        end;

        local Vignette = u122:FindFirstChild("Vignette");
        u42 = trackInstance(u121.HitVictim.Attachment:Clone(), u22.objects);
        task.delay(10, function() -- Line: 1328
            -- upvalues: u42 (ref)
            if u42 and u42.Parent then
                u42:Destroy();
            end;
        end);
        game.Debris:AddItem(u42, 10);
        u42.Parent = u118.Torso;
        local v123 = {};

        for _, v in pairs(u20) do
            local v124 = trackInstance(script.Misc[v.name]:Clone(), u22.objects);
            local v125 = Char:FindFirstChild(v.attachTo);

            if v125 then
                v124.Parent = Char;
                local v126 = v124:FindFirstChildOfClass("Motor6D");

                if v126 then
                    v126.Part1 = v124;
                    v126.Part0 = v125;
                    v126.Enabled = true;
                end;

                v123[v.name] = v124;
            end;
        end;

        Char:WaitForChild("Humanoid");
        u118:WaitForChild("Humanoid");

        if not (CamRigWithLetterBox4 or u4) then
            CamRigWithLetterBox4:WaitForChild("AnimationController");
        end;

        local u127 = {};
        local u128 = {
            character = Char,
            victim = u118,
            cameraRig = CamRigWithLetterBox4,
            vfx = u121,
            equipment = v123,
            meshVFX = u121:FindFirstChild("MeshVFX"),
            vignetteImage = Vignette
        };

        if CamRigWithLetterBox4 then
            CamRigWithLetterBox4:WaitForChild("camera");
        end;

        if not u4 then
            Lighting.ClockTime = 0;
            Lighting.Brightness = 0.5;
            Lighting.Ambient = Color3.new(0.1, 0.1, 0.2);
            Lighting.ColorShift_Top = Color3.new(0.8, 0.8, 1);
            Lighting.ColorShift_Bottom = Color3.new(0.2, 0.2, 0.4);
        end;

        for _, v in pairs(u127) do
            v:Play();
        end;

        u29 = true;
        local v129 = nil;

        if CamRigWithLetterBox4 then
            for _, v in pairs(CamRigWithLetterBox4.AnimationController:GetPlayingAnimationTracks()) do
                v129 = v;
            end;
        end;

        u127.user = u3.RealAnim;
        u127.cutscene = v129;
        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.FilterDescendantsInstances = { workspace.Map, workspace.Built };
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
        u40 = trackInstance(script.Misc.Crack:Clone(), u22.objects);
        task.delay(15, function() -- Line: 1417
            -- upvalues: u40 (ref)
            if u40 and u40.Parent then
                u40:Destroy();
            end;
        end);
        u40:PivotTo(Char.PrimaryPart.CFrame * CFrame.new(0, -3, 0));
        u40.Parent = Workspace.Thrown;
        u40.AnimationController:LoadAnimation(script.Crack):Play();

        if u4 and CamRigWithLetterBox4 then
            for _, descendant in pairs(CamRigWithLetterBox4:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    descendant.Enabled = false;
                end;

                if descendant:IsA("Decal") then
                    descendant.Transparency = 1;
                end;

                if table.find({ "Beam", "BeamBack", "Attachment" }, (tostring(descendant))) then
                    descendant:Destroy();
                end;
            end;
        end;

        u22.connections.renderStepped = RunService.RenderStepped:Connect(function() -- Line: 1451
            -- upvalues: u26 (ref), u127 (copy), u27 (ref), executeFrameEvents (ref), u128 (copy), u4 (ref), updateHighlights (ref), Char (ref), u118 (copy), updateImageLabel (ref), interpolateFOV (ref)
            if u26 then
                return;
            end;

            u27 = u127.user.TimePosition * 60;
            executeFrameEvents(u27, u128);

            if not u4 then
                updateHighlights(Char, u118, u27);
                updateImageLabel(u128.vignetteImage, u27);
                workspace.CurrentCamera.FieldOfView = interpolateFOV(u27);
            end;
        end);
    end;

    u22.connections.playerRemoving = Players.PlayerRemoving:Connect(function(p130) -- Line: 1474
        -- upvalues: LocalPlayer (copy), u18 (ref)
        if p130 == LocalPlayer then
            u18();
        end;
    end);
    runCutscene();
    wait(20);

    if not u17 then
        u17 = true;

        if u16 then
            u16:Disconnect();
        end;

        if u18 then
            u18();
        end;
    end;
end;

return v1;