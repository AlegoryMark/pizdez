-- ModuleScript: LifeformVfx
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/LifeformVfx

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
local v2 = {};
v2.__index = v2;
Random.new();
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local TweenService = game:GetService("TweenService");
game:GetService("PhysicsService");
local Players = game:GetService("Players");
local Lighting = game:GetService("Lighting");
local RunService = game:GetService("RunService");
game:GetService("Debris");
local _ = game.Workspace.CurrentCamera;
local MeshControl = require(ReplicatedStorage.Emotes.VFX.VfxMods.MeshControl);
local VfxUtils = require(ReplicatedStorage.VfxUtils);
local workspace_Thrown = workspace.Thrown;
local script_vfx = script.vfx;

local function scheduleDestroy(u3) -- Line: 46
    task.delay(9, function() -- Line: 47
        -- upvalues: u3 (copy)
        if u3 and u3.Parent then
            u3:Destroy();
        end;
    end);
end;

function v1.FirstEvent(p4) -- Line: 55
    -- upvalues: Players (copy), Lighting (copy), TweenService (copy), RunService (copy), MeshControl (copy), script_vfx (copy), workspace_Thrown (copy), VfxUtils (copy)
    local Char = p4.Char;
    local PlayerFromCharacter = Players:GetPlayerFromCharacter(Char);
    local u5 = {};
    local u6 = {};
    local u7 = {};
    local u8 = {};
    local u9 = {};
    local ExposureCompensation = Lighting.ExposureCompensation;
    local u10 = {};
    local u11 = {};
    local u12 = {
        ["Lighting|E"] = { {
                ExposureCompensation = 0
            }, {
                ExposureCompensation = 13
            }, {
                ExposureCompensation = 0
            }, {
                ExposureCompensation = 0
            }, {
                ExposureCompensation = 13
            }, {
                ExposureCompensation = 0
            } }
    };
    local u13 = {
        ["Lighting|G"] = { TweenInfo.new(0, Enum.EasingStyle.Linear), TweenInfo.new(13.35, Enum.EasingStyle.Linear), TweenInfo.new(15.05, Enum.EasingStyle.Linear) },
        ["Lighting|E"] = {
            TweenInfo.new(13.016, Enum.EasingStyle.Linear),
            TweenInfo.new(13.283, Enum.EasingStyle.Linear),
            TweenInfo.new(13.733, Enum.EasingStyle.Linear),
            TweenInfo.new(14.93, Enum.EasingStyle.Linear),
            TweenInfo.new(15.133, Enum.EasingStyle.Linear),
            TweenInfo.new(15.5, Enum.EasingStyle.Linear)
        }
    };
    local CleanupTable = p4.CleanupTable;
    local RealAnim = p4.RealAnim;
    local Bind = p4.Bind;
    local u14 = false;

    local function _() -- Line: 112
        -- upvalues: u14 (ref), RealAnim (copy), Bind (copy)
        if not u14 and (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            return true;
        end;

        u14 = true;

        return false;
    end;

    shared.NerfVfx({
        Script = script,
        Char = Char
    });

    local function CreateTweenLoop(u15, u16, p17) -- Line: 125
        -- upvalues: u10 (copy), u12 (copy), u13 (copy), u14 (ref), RealAnim (copy), Bind (copy), u11 (copy), u6 (copy), TweenService (ref), u9 (copy), CreateTweenLoop (copy)
        if not u10[u16] then
            u10[u16] = 1;
        end;

        local v18 = p17 or 0;
        local u19 = u10[u16];
        local v20 = u12[u16] and u12[u16][u19];
        local v21 = u13[u16] and u13[u16][u19];

        if v21 and v20 then
            local v22;

            if u14 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u14 = true;
                v22 = false;
            else
                v22 = true;
            end;

            if v22 then
                if u6[u16] then
                    u6[u16]:Disconnect();
                end;

                local Time = v21.Time;
                local math_max_ret = math.max(0, Time - v18);
                local v23 = TweenService:Create(u15, TweenInfo.new(math_max_ret, v21.EasingStyle, v21.EasingDirection or Enum.EasingDirection.In), v20);
                v23:Play();
                u9[u16] = v23;
                u6[u16] = v23.Completed:Connect(function() -- Line: 165
                    -- upvalues: u6 (ref), u16 (copy), u10 (ref), u19 (copy), u12 (ref), u11 (ref), CreateTweenLoop (ref), u15 (copy), Time (copy)
                    u6[u16]:Disconnect();
                    u6[u16] = nil;
                    u10[u16] = u19 + 1;

                    if u10[u16] > #u12[u16] then
                        u10[u16] = 1;
                        u11[u16] = false;
                    end;

                    if u11[u16] then
                        CreateTweenLoop(u15, u16, Time);
                    end;
                end);

                return;
            end;
        end;

        u10[u16] = 1;
        u11[u16] = false;

        if u6[u16] then
            u6[u16]:Disconnect();
            u6[u16] = nil;
        end;
    end;

    local function StartTweenLoop(p24, p25) -- Line: 182
        -- upvalues: u6 (copy), u11 (copy), u10 (copy), CreateTweenLoop (copy)
        if u6[p25] then
            u6[p25]:Disconnect();
            u6[p25] = nil;
        end;

        u11[p25] = true;
        u10[p25] = 1;
        CreateTweenLoop(p24, p25, 0);
    end;

    local function LerpColor3(p26, p27, p28) -- Line: 193
        return Color3.new(p26.R + (p27.R - p26.R) * p28, p26.G + (p27.G - p26.G) * p28, p26.B + (p27.B - p26.B) * p28);
    end;

    local function TweenScale(u29: number, u30: number, u31: userdata, u32: userdata) -- Line: 201
        -- upvalues: TweenService (ref), u14 (ref), RealAnim (copy), Bind (copy), u7 (copy), RunService (ref)
        local u33 = 0;
        local u34 = 0;

        local function onStep(p35: number) -- Line: 205
            -- upvalues: u33 (ref), u31 (copy), TweenService (ref), u34 (ref), u29 (copy), u30 (copy), u32 (copy), u14 (ref), RealAnim (ref), Bind (ref), u7 (ref)
            u33 = math.min(u33 + p35, u31.Time);
            u34 = u29 + TweenService:GetValue(u33 / u31.Time, u31.EasingStyle, u31.EasingDirection) * (u30 - u29);

            if u34 <= 0 then
                u34 = 0.00001;
            end;

            u32:ScaleTo(u34);

            if u33 == u31.Time then
                u7.TweenScaleConnection:Disconnect();
            else
                local v36;

                if u14 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                    u14 = true;
                    v36 = false;
                else
                    v36 = true;
                end;

                if not v36 then
                    u7.TweenScaleConnection:Disconnect();
                end;
            end;
        end;

        if u7.TweenScaleConnection then
            u7.TweenScaleConnection:Disconnect();
        end;

        u7.TweenScaleConnection = RunService.Heartbeat:Connect(onStep);
    end;

    local function TweenBeamColor(u37, u38, u39, p40, u41) -- Line: 227
        -- upvalues: u14 (ref), RealAnim (copy), Bind (copy)
        local u42 = p40 / u41;
        task.spawn(function() -- Line: 229
            -- upvalues: u41 (copy), u14 (ref), RealAnim (ref), Bind (ref), u38 (copy), u39 (copy), u37 (copy), u42 (copy)
            for i = 1, u41 do
                local v43;

                if u14 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                    u14 = true;
                    v43 = false;
                else
                    v43 = true;
                end;

                if not v43 then
                    return;
                end;

                local v44 = i / u41;
                local v45 = u38;
                local v46 = u39;
                local Color3_new_ret = Color3.new(v45.R + (v46.R - v45.R) * v44, v45.G + (v46.G - v45.G) * v44, v45.B + (v46.B - v45.B) * v44);
                u37.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3_new_ret), ColorSequenceKeypoint.new(1, Color3_new_ret) });
                task.wait(u42);
                local _ = i;
            end;
        end);
    end;

    local function TweenBeamColors(p47, u48, u49) -- Line: 245
        -- upvalues: u14 (ref), RealAnim (copy), Bind (copy)
        for _, descendant in p47:GetDescendants() do
            if descendant:IsA("Beam") then
                local v50;

                if u14 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                    u14 = true;
                    v50 = false;
                else
                    v50 = true;
                end;

                if not v50 then
                    return;
                end;

                descendant.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, u48), ColorSequenceKeypoint.new(1, u48) });
                local u51 = 2;
                local u52 = 0.5;
                task.spawn(function() -- Line: 229
                    -- upvalues: u51 (copy), u14 (ref), RealAnim (ref), Bind (ref), u48 (copy), u49 (copy), descendant (copy), u52 (copy)
                    for i = 1, u51 do
                        local v53;

                        if u14 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                            u14 = true;
                            v53 = false;
                        else
                            v53 = true;
                        end;

                        if not v53 then
                            return;
                        end;

                        local v54 = i / u51;
                        local v55 = u48;
                        local v56 = u49;
                        local Color3_new_ret = Color3.new(v55.R + (v56.R - v55.R) * v54, v55.G + (v56.G - v55.G) * v54, v55.B + (v56.B - v55.B) * v54);
                        descendant.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3_new_ret), ColorSequenceKeypoint.new(1, Color3_new_ret) });
                        task.wait(u52);
                        local _ = i;
                    end;
                end);
            end;
        end;
    end;

    local function ToggleVisiblity(p57, p58, p59) -- Line: 261
        -- upvalues: u14 (ref), RealAnim (copy), Bind (copy)
        local v60 = p59 == nil and {} or p59;
        local v61 = p58 == false and 1 or 0;

        for _, descendant in p57:GetDescendants() do
            if not table.find(v60, descendant.Name) and (descendant:IsA("MeshPart") or descendant:IsA("BasePart")) then
                local v62;

                if u14 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                    u14 = true;
                    v62 = false;
                else
                    v62 = true;
                end;

                if not v62 then
                    return;
                end;

                descendant.Transparency = v61;
            end;
        end;
    end;

    local function ApplySkinColor(p63, p64) -- Line: 277
        -- upvalues: u14 (ref), RealAnim (copy), Bind (copy)
        for _, descendant in p63:GetDescendants() do
            if (descendant:IsA("MeshPart") or descendant:IsA("BasePart")) and descendant:GetAttribute("SkinColor") then
                local v65;

                if u14 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                    u14 = true;
                    v65 = false;
                else
                    v65 = true;
                end;

                if not v65 then
                    return;
                end;

                descendant.Color = p64;
            end;
        end;
    end;

    local function ApplyMeshEffects(p66) -- Line: 288
        -- upvalues: MeshControl (ref)
        for _, descendant in p66:GetDescendants() do
            if descendant:IsA("Model") then
                MeshControl(descendant);
            end;
        end;
    end;

    local function EmitEffects(p67) -- Line: 296
        -- upvalues: u14 (ref), RealAnim (copy), Bind (copy)
        for _, descendant in p67:GetDescendants() do
            if descendant:IsA("ParticleEmitter") then
                task.delay(descendant:GetAttribute("EmitDelay"), function() -- Line: 299
                    -- upvalues: u14 (ref), RealAnim (ref), Bind (ref), descendant (copy)
                    local v68;

                    if u14 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                        u14 = true;
                        v68 = false;
                    else
                        v68 = true;
                    end;

                    if not v68 then
                        return;
                    end;

                    descendant:Emit(descendant:GetAttribute("EmitCount"));
                end);
            end;
        end;
    end;

    local function ToggleEffects(p69, p70) -- Line: 310
        -- upvalues: u14 (ref), RealAnim (copy), Bind (copy)
        for _, descendant in p69:GetDescendants() do
            if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or (descendant:IsA("Light") or descendant:IsA("Trail"))) then
                local v71;

                if u14 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                    u14 = true;
                    v71 = false;
                else
                    v71 = true;
                end;

                if not v71 then
                    return;
                end;

                descendant.Enabled = p70;
            end;
        end;
    end;

    local u72 = false;
    local u73 = tick();

    local function CleanUp(p74, p75) -- Line: 324
        -- upvalues: u72 (ref), u6 (copy), u9 (copy), PlayerFromCharacter (copy), Players (ref), Lighting (ref), ExposureCompensation (copy), u8 (copy), u7 (copy), u5 (copy), u11 (copy), u10 (copy)
        if u72 then
            return;
        end;

        u72 = true;

        for i, v in u6 do
            if v then
                v:Disconnect();
            end;

            u6[i] = nil;
        end;

        for i, v in u9 do
            pcall(function() -- Line: 334
                -- upvalues: v (copy)
                v:Cancel();
                v:Destroy();
            end);
            u9[i] = nil;
        end;

        if PlayerFromCharacter == Players.LocalPlayer then
            Lighting.ExposureCompensation = ExposureCompensation;
        end;

        for i, v in u8 do
            pcall(task.cancel, v);
            u8[i] = nil;
        end;

        for i, v in u7 do
            if v then
                v:Disconnect();
            end;

            u7[i] = nil;
        end;

        for i, v in u5 do
            if v and v.Parent then
                pcall(function() -- Line: 356
                    -- upvalues: v (copy)
                    v:Destroy();
                end);
            end;

            u5[i] = nil;
        end;

        table.clear(u11);
        table.clear(u10);
    end;

    local v76;

    if u14 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
        u14 = true;
        v76 = false;
    else
        v76 = true;
    end;

    if not v76 then
        return;
    end;

    u7.cleanup = Bind:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 371
        -- upvalues: Bind (copy), u14 (ref), CleanUp (copy), Char (copy)
        if not (Bind and Bind.Parent) then
            u14 = true;
            CleanUp(Char);
        end;
    end);
    u7.cleanup2 = RealAnim.Stopped:Connect(function() -- Line: 379
        -- upvalues: RealAnim (copy), u73 (copy), u14 (ref), CleanUp (copy), Char (copy)
        if not RealAnim.IsPlaying and tick() - u73 <= 12 then
            u14 = true;
            CleanUp(Char);
        end;
    end);
    task.delay(25, function() -- Line: 386
        -- upvalues: CleanUp (copy), Char (copy), CleanupTable (copy)
        CleanUp(Char);

        if CleanupTable then
            for _, v in CleanupTable do
                if typeof(v) == "Instance" and v.Parent then
                    pcall(function() -- Line: 393
                        -- upvalues: v (copy)
                        v:Destroy();
                    end);
                end;
            end;
        end;
    end);
    local u77 = PlayerFromCharacter == Players.LocalPlayer;
    local _ = workspace.CurrentCamera;
    local u78 = PlayerFromCharacter:FindFirstChildOfClass("PlayerGui");

    local function firstEvent() -- Line: 404
        -- upvalues: u14 (ref), RealAnim (copy), Bind (copy), Char (copy), u77 (copy), script_vfx (ref), u78 (copy), u5 (copy), u11 (copy), Lighting (ref), u6 (copy), u10 (copy), CreateTweenLoop (copy), workspace_Thrown (ref), u8 (copy), VfxUtils (ref)
        local v79;

        if u14 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u14 = true;
            v79 = false;
        else
            v79 = true;
        end;

        if not v79 then
            return;
        end;

        local HumanoidRootPart = Char:FindFirstChild("HumanoidRootPart");
        Char:FindFirstChildOfClass("Humanoid"):FindFirstChildOfClass("Animator");
        Char:FindFirstChild("Left Arm");
        Char:FindFirstChild("Right Arm");
        Char:FindFirstChild("Left Leg");
        Char:FindFirstChild("Right Leg");
        Char:FindFirstChild("Head");
        local Torso = Char:FindFirstChild("Torso");
        local u80;

        if u77 then
            u80 = script_vfx.Screen:Clone();
            task.delay(4, function() -- Line: 426
                -- upvalues: u80 (ref)
                if u80 and u80.Parent then
                    u80:Destroy();
                end;
            end);
            local u81 = u80;
            task.delay(9, function() -- Line: 47
                -- upvalues: u81 (copy)
                if u81 and u81.Parent then
                    u81:Destroy();
                end;
            end);
            u80.Parent = u78.MobileJunk;
            game:GetService("TweenService"):Create(u80.Vignette, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                ImageTransparency = 0.43
            }):Play();
            table.insert(u5, u80);
            u11["Lighting|G"] = true;

            if u6["Lighting|G"] then
                u6["Lighting|G"]:Disconnect();
                u6["Lighting|G"] = nil;
            end;

            u11["Lighting|G"] = true;
            u10["Lighting|G"] = 1;
            CreateTweenLoop(Lighting, "Lighting|G", 0);
            u11["Lighting|E"] = true;

            if u6["Lighting|E"] then
                u6["Lighting|E"]:Disconnect();
                u6["Lighting|E"] = nil;
            end;

            u11["Lighting|E"] = true;
            u10["Lighting|E"] = 1;
            CreateTweenLoop(Lighting, "Lighting|E", 0);
        else
            u80 = nil;
        end;

        local Mask = Char:WaitForChild("Mask", 2);
        Char:FindFirstChild("Blades");
        local u82 = script_vfx.Handler:Clone();
        u82:PivotTo(HumanoidRootPart.CFrame);
        u82.Parent = workspace_Thrown;
        table.insert(u5, u82);
        local u83 = script_vfx.Meshes:Clone();
        task.delay(9, function() -- Line: 47
            -- upvalues: u83 (copy)
            if u83 and u83.Parent then
                u83:Destroy();
            end;
        end);
        u83:PivotTo(HumanoidRootPart.CFrame * (CFrame.new(0, -14, -1.808) * CFrame.Angles(0, -1.5707963267948966, 1.5707963267948966)));
        u83.Parent = workspace_Thrown;
        table.insert(u5, u83);

        for _, child in script_vfx.TorsoEffects:GetChildren() do
            local u84 = child:Clone();
            task.delay(9, function() -- Line: 47
                -- upvalues: u84 (copy)
                if u84 and u84.Parent then
                    u84:Destroy();
                end;
            end);
            u84.Parent = Torso;
            table.insert(u5, u84);
        end;

        u8.EffectEmit1 = task.delay(3.683, function() -- Line: 479
            -- upvalues: u14 (ref), RealAnim (ref), Bind (ref), VfxUtils (ref), Mask (copy), Char (ref), Torso (copy), u77 (ref)
            local v85;

            if u14 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u14 = true;
                v85 = false;
            else
                v85 = true;
            end;

            if not v85 then
                return;
            end;

            VfxUtils.Emit(Mask, "blood");
            VfxUtils.Highlight(Char, {
                fadeOut = 1,
                delay = 0.3,
                easingStyle = "Smoother",
                easingDirection = "Out",
                fillTransparency = 0.85,
                outlineTransparency = 0.85,
                fillColor = Color3.fromRGB(131, 31, 31),
                outlineColor = Color3.fromRGB(227, 0, 0)
            });
            VfxUtils.Emit(Torso.heart);

            if u77 then
                VfxUtils.ColorCorrection({
                    fadeOut = 1,
                    easingStyle = "Smoother",
                    easingDirection = "Out",
                    brightness = 0.2,
                    saturation = 0.05,
                    contrast = 0.3,
                    tint = Color3.fromRGB(255, 255, 255)
                });
            end;

            VfxUtils.Emit(Mask.Jewel);
        end);
        u8.EffectEmit2 = task.delay(4.5, function() -- Line: 509
            -- upvalues: u14 (ref), RealAnim (ref), Bind (ref), VfxUtils (ref), u82 (copy)
            local v86;

            if u14 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u14 = true;
                v86 = false;
            else
                v86 = true;
            end;

            if not v86 then
                return;
            end;

            VfxUtils.Emit(u82.arm);
        end);
        u8.EffectEmit3 = task.delay(5.55, function() -- Line: 516
            -- upvalues: u14 (ref), RealAnim (ref), Bind (ref), VfxUtils (ref), u82 (copy)
            local v87;

            if u14 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u14 = true;
                v87 = false;
            else
                v87 = true;
            end;

            if not v87 then
                return;
            end;

            VfxUtils.Emit(u82.fall);
        end);
        u8.EffectEmit4 = task.delay(8.683, function() -- Line: 523
            -- upvalues: u14 (ref), RealAnim (ref), Bind (ref), VfxUtils (ref), u82 (copy)
            local v88;

            if u14 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u14 = true;
                v88 = false;
            else
                v88 = true;
            end;

            if not v88 then
                return;
            end;

            VfxUtils.Emit(u82.flash);
        end);
        u8.EffectEmit5 = task.delay(8.783, function() -- Line: 530
            -- upvalues: u14 (ref), RealAnim (ref), Bind (ref), VfxUtils (ref), u82 (copy), Mask (copy)
            local v89;

            if u14 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u14 = true;
                v89 = false;
            else
                v89 = true;
            end;

            if not v89 then
                return;
            end;

            VfxUtils.Emit(u82.kanji);
            VfxUtils.Emit(Mask.Mask);
        end);
        u8.EffectEmit6 = task.delay(9.8833, function() -- Line: 538
            -- upvalues: u14 (ref), RealAnim (ref), Bind (ref), VfxUtils (ref), u82 (copy), u77 (ref), Char (ref), u83 (copy)
            local v90;

            if u14 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u14 = true;
                v90 = false;
            else
                v90 = true;
            end;

            if not v90 then
                return;
            end;

            VfxUtils.Emit(u82.rgb);

            if u77 then
                local CameraRigK = Char:FindFirstChild("CameraRigK");
                VfxUtils.Emit(CameraRigK.Camera.CLIENTONLY);
                VfxUtils.RGBGradient(CameraRigK.Camera.CLIENTONLY, {
                    duration = 3.3,
                    speed = 0.25,
                    saturation = 0.65
                });
            end;

            for _, child in pairs(u83:GetChildren()) do
                local v91;

                if u14 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                    u14 = true;
                    v91 = false;
                else
                    v91 = true;
                end;

                if not v91 then
                    return;
                end;

                VfxUtils.MeshEmit(child);
            end;

            local v92;

            if u14 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u14 = true;
                v92 = false;
            else
                v92 = true;
            end;

            if not v92 then
                return;
            end;

            VfxUtils.RGBGradient(u82.rgb, {
                duration = 3.4,
                speed = 0.2,
                saturation = 0.55
            });
            VfxUtils.BeamFade(u82.bms, {
                fadeOut = 0.65,
                easingStyle = "Smoother",
                easingDirection = "Out",
                delayTime = 3
            });
            VfxUtils.BeamFade(u82.windBeams, {
                fadeOut = 0.6,
                easingStyle = "Smoother",
                easingDirection = "Out",
                delayTime = 3
            });
            local v93;

            if u14 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u14 = true;
                v93 = false;
            else
                v93 = true;
            end;

            if not v93 then
                return;
            end;

            u82.rgb.PointLight.Enabled = true;
            task.wait(3);
            local v94;

            if u14 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u14 = true;
                v94 = false;
            else
                v94 = true;
            end;

            if not v94 then
                return;
            end;

            u82.rgb.PointLight.Enabled = false;
        end);

        if u77 then
            u8.EffectEmit7 = task.delay(10, function() -- Line: 599
                -- upvalues: u14 (ref), RealAnim (ref), Bind (ref), u77 (ref), Char (ref), VfxUtils (ref), u80 (ref)
                local v95;

                if u14 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                    u14 = true;
                    v95 = false;
                else
                    v95 = true;
                end;

                if not v95 then
                    return;
                end;

                if not u77 then
                    return;
                end;

                Char:FindFirstChild("CameraRigK");
                task.wait(3);
                local v96;

                if u14 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                    u14 = true;
                    v96 = false;
                else
                    v96 = true;
                end;

                if not v96 then
                    return;
                end;

                local CameraRigK = Char:FindFirstChild("CameraRigK");
                VfxUtils.Emit(CameraRigK.Camera.CLIENTGALAXY);
                task.delay(2.25, function() -- Line: 618
                    -- upvalues: CameraRigK (copy), u80 (ref)
                    if not (CameraRigK and CameraRigK.Parent) then
                        return;
                    end;

                    if u80 and u80.Parent then
                        game:GetService("TweenService"):Create(u80.Vignette, TweenInfo.new(0.35), {
                            ImageTransparency = 1
                        }):Play();
                    end;

                    for _, v in pairs(CameraRigK.AnimationController:GetPlayingAnimationTracks()) do
                        v:Stop(0);
                    end;
                end);
            end);
        end;

        u8.EffectEmit8 = task.delay(14.85, function() -- Line: 645
            -- upvalues: u14 (ref), RealAnim (ref), Bind (ref), u82 (copy), VfxUtils (ref)
            local v97;

            if u14 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u14 = true;
                v97 = false;
            else
                v97 = true;
            end;

            if not v97 then
                return;
            end;

            if not (u82 and u82.Parent) then
                return;
            end;

            VfxUtils.Emit(u82.aura);
        end);
    end;

    local v98;

    if u14 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
        u14 = true;
        v98 = false;
    else
        v98 = true;
    end;

    if not v98 then
        return;
    end;

    task.spawn(firstEvent);
end;

return v1;