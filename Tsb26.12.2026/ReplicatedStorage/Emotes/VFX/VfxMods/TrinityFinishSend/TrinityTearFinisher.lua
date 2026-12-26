-- ModuleScript: TrinityTearFinisher
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/TrinityFinishSend/TrinityTearFinisher

-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local TweenService = game:GetService("TweenService");
local Debris = game:GetService("Debris");
local RunService = game:GetService("RunService");
local FrameMarker = require(ReplicatedStorage.Resources.FrameMarker);

local function u2(p1) -- Line: 9
    for _, descendant in p1:GetDescendants() do
        if descendant:IsA("ParticleEmitter") then
            local Attribute = descendant:GetAttribute("EmitDelay");

            if Attribute then
                task.delay(Attribute, function() -- Line: 16
                    -- upvalues: descendant (copy)
                    descendant:Emit(descendant:GetAttribute("EmitCount"));
                end);
            else
                descendant:Emit(descendant:GetAttribute("EmitCount"));
            end;
        end;
    end;
end;

local function u4(p3) -- Line: 27
    if p3:IsA("ParticleEmitter") or (p3:IsA("Trail") or p3:IsA("Beam")) then
        p3.Enabled = true;
    end;

    for _, descendant in p3:GetDescendants() do
        if descendant:IsA("ParticleEmitter") or (descendant:IsA("Trail") or descendant:IsA("Beam")) then
            descendant.Enabled = true;
        end;
    end;
end;

local function u6(p5) -- Line: 39
    if p5:IsA("ParticleEmitter") or (p5:IsA("Trail") or p5:IsA("Beam")) then
        p5.Enabled = false;
    end;

    for _, descendant in p5:GetDescendants() do
        if descendant:IsA("ParticleEmitter") or (descendant:IsA("Trail") or descendant:IsA("Beam")) then
            descendant.Enabled = false;
        end;
    end;
end;

local function u14(p7: userdata, p8, p9: number?, p10: number?, p11: number?, p12: number?) -- Line: 51
    -- upvalues: TweenService (copy), Debris (copy)
    local v13 = p9 or 1;
    local PointLight = Instance.new("PointLight");
    PointLight.Enabled = true;
    PointLight.Color = p8 or Color3.fromRGB(105, 195, 255);
    PointLight.Range = p10 or 10;
    PointLight.Brightness = p12 or 2;
    PointLight.Parent = p7;
    TweenService:Create(PointLight, TweenInfo.new(v13, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        Brightness = 0,
        Range = p11 or (p10 or 10) * 1.5
    }):Play();
    Debris:AddItem(PointLight, v13);

    return PointLight;
end;

local function _(p15: number, p16: number, p17: number, p18, p19: number) -- Line: 76
    -- upvalues: TweenService (copy), Debris (copy)
    local v20 = p19 or 0.2;
    local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect");
    ColorCorrectionEffect.Brightness = p15;
    ColorCorrectionEffect.Saturation = p16;
    ColorCorrectionEffect.Contrast = p17;
    ColorCorrectionEffect.TintColor = p18 or Color3.fromRGB(255, 255, 255);
    ColorCorrectionEffect.Parent = Lighting;
    TweenService:Create(ColorCorrectionEffect, TweenInfo.new(v20, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        Brightness = 0,
        Saturation = 0,
        Contrast = 0,
        TintColor = Color3.fromRGB(255, 255, 255)
    }):Play();
    Debris:AddItem(ColorCorrectionEffect, v20);
end;

local function u28(p21: userdata, p22, p23, p24: number?, p25: any, p26: number?) -- Line: 101
    -- upvalues: TweenService (copy), Debris (copy)
    local v27 = p24 or 1;
    local Highlight = Instance.new("Highlight");
    Highlight.Adornee = p21;
    Highlight.DepthMode = p25 or Enum.HighlightDepthMode.Occluded;
    Highlight.FillColor = p22 or Color3.new(1, 1, 1);
    Highlight.OutlineColor = p23 or Color3.new(1, 1, 1);
    Highlight.FillTransparency = p26 or 0;
    Highlight.OutlineTransparency = 0;
    Highlight.Parent = p21;
    TweenService:Create(Highlight, TweenInfo.new(v27, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        FillTransparency = 1,
        OutlineTransparency = 1
    }):Play();
    Debris:AddItem(Highlight, v27);

    return Highlight;
end;

local function _(p29: userdata, u30: any, p31: any) -- Line: 127
    -- upvalues: TweenService (copy), RunService (copy), Debris (copy)
    local u32 = p29:Clone();
    u32.Parent = Effects;
    local v33 = p31 or u32.CFrame;

    for _, descendant in u32:GetDescendants() do
        if descendant:IsA("Beam") then
            descendant.Enabled = true;
            local u34 = {
                Width0 = descendant.Width0,
                Width1 = descendant.Width1,
                TextureSpeed = descendant.TextureSpeed,
                Brightness = descendant.Brightness,
                LightEmission = descendant.LightEmission
            };
            local v35 = TweenService:Create(descendant, TweenInfo.new(u30.Duration, Enum.EasingStyle[u30.Easing], Enum.EasingDirection[u30.EasingDirection]), u30.Properties);
            v35:Play();
            v35.Completed:Once(function() -- Line: 155
                -- upvalues: descendant (copy), u34 (copy)
                descendant.Enabled = false;

                for i, v in u34 do
                    descendant[i] = v;
                end;
            end);
        end;
    end;

    TweenService:Create(u32, TweenInfo.new(u30.Duration, Enum.EasingStyle[u30.Easing], Enum.EasingDirection[u30.EasingDirection]), {
        Position = (v33 * u30.Offset).Position
    }):Play();
    local u36 = 0;
    local u37 = nil;
    u37 = RunService.Heartbeat:Connect(function(p38) -- Line: 174
        -- upvalues: u32 (copy), u30 (copy), u36 (ref), u37 (ref)
        local v39 = u32;
        v39.CFrame = v39.CFrame * CFrame.Angles(0, 0, (math.rad(u30.RotationSpeed)));
        u36 = u36 + p38;

        if u36 > 5 and u37 then
            u37:Disconnect();
        end;
    end);
    Debris:AddItem(u32, 5);
end;

local function u43(p40, p41, p42) -- Line: 189
    -- upvalues: TweenService (copy)
    for _, descendant in p40:GetDescendants() do
        if descendant:IsA("ParticleEmitter") then
            descendant:SetAttribute("TimeScale", descendant.TimeScale);
            TweenService:Create(descendant, p41, {
                TimeScale = p42
            }):Play();
        end;
    end;
end;

local function u45(p44) -- Line: 201
    for _, descendant in p44:GetDescendants() do
        if descendant:IsA("ParticleEmitter") then
            descendant.TimeScale = descendant:GetAttribute("TimeScale") or 1;
        end;
    end;
end;

local Debris2 = game:GetService("Debris");
local TweenService2 = game:GetService("TweenService");
local workspace_Thrown = workspace.Thrown;
local MeshEmitNew = require(ReplicatedStorage.Resources.MeshEmitNew);
local script_PreloadedTextures = script.PreloadedTextures;
local Random_new_ret = Random.new();

local function InterpolateSequences(p46, p47, p48) -- Line: 223
    local v49 = {};

    if #p46.Keypoints == #p47.Keypoints then
        for i, v in ipairs(p46.Keypoints) do
            local v50 = p47.Keypoints[i];

            if v50 then
                table.insert(v49, NumberSequenceKeypoint.new(v.Time, v.Value + (v50.Value - v.Value) * p48));
            end;
        end;

        return NumberSequence.new(v49);
    end;

    warn("Mismatch in keypoint counts between sequences");

    return p46;
end;

local function TweenNumberSequence(u51: any, u52: number, u53: string, u54: userdata) -- Line: 245
    -- upvalues: InterpolateSequences (copy)
    if not (u51 and (u51[u53] and u54)) then
        warn("Invalid parameters provided to TweenNumberSequence");

        return;
    end;

    local u55 = tick();
    local u56 = u51[u53];

    if #u56.Keypoints ~= #u54.Keypoints then
        warn("Start and target sequences have different keypoint counts");

        return;
    end;

    local u57 = nil;
    u57 = game:GetService("RunService").Heartbeat:Connect(function() -- Line: 260
        -- upvalues: u55 (copy), u52 (copy), u51 (copy), u53 (copy), InterpolateSequences (ref), u56 (copy), u54 (copy), u57 (ref)
        local v58 = (tick() - u55) / u52;
        local math_clamp_ret = math.clamp(v58, 0, 1);
        u51[u53] = InterpolateSequences(u56, u54, math_clamp_ret);

        if math_clamp_ret >= 1 then
            u57:Disconnect();

            return;
        end;

        if not (u51 and u51[u53]) then
            warn("Tween interrupted: Property or instance became nil");
            u57:Disconnect();
        end;
    end);
end;

local function Flipbook(u59: any, p60: string, p61: any, p62: number, u63: any) -- Line: 276
    -- upvalues: script_PreloadedTextures (copy)
    local u64 = p62 or nil;
    local u65 = require(script_PreloadedTextures[p60]);
    local u66 = type(p61) == "number" and p61 and p61 or (p61 and (1 / 0) or 1);
    local u67 = true;
    task.spawn(function() -- Line: 282
        -- upvalues: u65 (copy), u66 (copy), u67 (ref), u59 (copy), u64 (ref), u63 (copy)
        if u65 then
            for i = 1, u66 do
                local _ = i;

                for i2 = 1, #u65 do
                    if not u67 then
                        return;
                    end;

                    local v68 = u65[i2];

                    if u59:IsA("ImageLabel") then
                        u59.Image = v68;
                    elseif u59:IsA("BasePart") then
                        u59.Decal.Texture = v68;
                    elseif u59:IsA("MeshPart") then
                        u59.TextureID = v68;
                    elseif u59:IsA("ParticleEmitter") then
                        u59.Texture = v68;
                    elseif u59:IsA("Decal") then
                        u59.Texture = v68;
                    elseif u59:IsA("Beam") then
                        u59.Texture = v68;
                    elseif u59:IsA("SpecialMesh") then
                        u59.MeshId = v68;
                    else
                        print("not supported flipbookformat");
                    end;

                    task.wait(u64);
                    local _ = i2;
                end;

                if not u59.Parent then
                    break;
                end;
            end;

            if u67 and u63 then
                u63();
            end;
        end;
    end);

    return {
        forcestop = function() -- Line: 320, Name: forcestop
            -- upvalues: u67 (ref)
            u67 = false;
        end,

        updatespeed = function(p69) -- Line: 324, Name: updatespeed
            -- upvalues: u64 (ref)
            u64 = p69;
        end
    };
end;

return function(p70, p71, u72) -- Line: 331, Name: TrinityTearFinisher
    -- upvalues: FrameMarker (copy), workspace_Thrown (copy), u2 (copy), Debris2 (copy), u14 (copy), u28 (copy), MeshEmitNew (copy), u4 (copy), Random_new_ret (copy), Flipbook (copy), TweenService2 (copy), u6 (copy), u43 (copy), u45 (copy)
    local HumanoidRootPart = p70.HumanoidRootPart;
    local HumanoidRootPart2 = p71.HumanoidRootPart;

    return FrameMarker.new({
        Framerate = 60
    }):Chain({
        [0] = function() -- Line: 341
            -- upvalues: u72 (copy), workspace_Thrown (ref), HumanoidRootPart (copy), u2 (ref), Debris2 (ref), u14 (ref), u28 (ref), HumanoidRootPart2 (copy), MeshEmitNew (ref)
            if not (u72 and u72.IsPlaying) then
                return;
            end;

            local v73 = script.StartSlam.PartFx:Clone();
            v73.Parent = workspace_Thrown;
            v73.CFrame = HumanoidRootPart.CFrame;
            u2(v73.SlamVFX);
            Debris2:AddItem(v73, 15);
            u14(v73.SlamVFX, Color3.fromRGB(255, 81, 0), 0.4, 13, 21, 3);
            u28(HumanoidRootPart2.Parent, Color3.fromRGB(255, 255, 255), Color3.fromRGB(255, 255, 255), 0.7, Enum.HighlightDepthMode.Occluded, 0.3);
            script.StartSlam.Mesh.WindBeams.CFrame = HumanoidRootPart.CFrame * CFrame.new(0, 0, -5) * CFrame.Angles(-0.6108652381980153, 0, 0);
            local v74 = script.StartSlam.Mesh.ImpactShockwave:Clone();
            MeshEmitNew.new(v74):Emit(HumanoidRootPart.CFrame * CFrame.new(v74:GetAttribute("Offset")));
            local v75 = script.StartSlam.Mesh.WindDecal1:Clone();
            MeshEmitNew.new(v75):Emit(HumanoidRootPart.CFrame * CFrame.new(v75:GetAttribute("Offset")));
            local v76 = script.StartSlam.Mesh.WindDecal2:Clone();
            MeshEmitNew.new(v76):Emit(HumanoidRootPart.CFrame * CFrame.new(v76:GetAttribute("Offset")));
        end,

        [36] = function() -- Line: 389
            -- upvalues: u72 (copy), workspace_Thrown (ref), HumanoidRootPart (copy), u2 (ref), Debris2 (ref), MeshEmitNew (ref), u28 (ref), HumanoidRootPart2 (copy)
            if not (u72 and u72.IsPlaying) then
                return;
            end;

            local v77 = script.ArmRipper.PartFx:Clone();
            v77.Parent = workspace_Thrown;
            v77.CFrame = HumanoidRootPart.CFrame;
            v77.Anchored = false;
            v77.Massless = true;
            local Weld = Instance.new("Weld");
            Weld.Parent = v77;
            Weld.Part0 = HumanoidRootPart;
            Weld.Part1 = v77;
            u2(v77.SpiderLegs);
            u2(v77.ArmRip);
            Debris2:AddItem(v77, 15);
            task.wait(0.3);
            script.ArmRipper.Mesh.WindBeams.CFrame = HumanoidRootPart.CFrame * CFrame.new(0, 6, -3) * CFrame.Angles(-0.4363323129985824, 0, 0);
            local v78 = script.ArmRipper.Mesh.ImpactShockwave:Clone();
            MeshEmitNew.new(v78):Emit(HumanoidRootPart.CFrame * CFrame.new(v78:GetAttribute("Offset")));
            local Color3_fromRGB_ret = Color3.fromRGB(255, 193, 69);
            u28(HumanoidRootPart.Parent.LeftClaw, Color3_fromRGB_ret, Color3_fromRGB_ret, 0.3, Enum.HighlightDepthMode.Occluded, 0.2);
            u28(HumanoidRootPart2.Parent, Color3.fromRGB(255, 255, 255), Color3.fromRGB(255, 255, 255), 0.1, Enum.HighlightDepthMode.Occluded, 0);
            local v79 = script.ArmRipper.Mesh.PlayerWind:Clone();
            local v80 = MeshEmitNew.new(v79);
            v80:Emit(HumanoidRootPart2.Parent.Torso);
            task.wait(0.05);
            u28(HumanoidRootPart.Parent.RightClaw, Color3_fromRGB_ret, Color3_fromRGB_ret, 0.3, Enum.HighlightDepthMode.Occluded, 0.2);
            u28(HumanoidRootPart2.Parent, Color3.fromRGB(255, 255, 255), Color3.fromRGB(255, 255, 255), 0.5, Enum.HighlightDepthMode.Occluded, 0);
            v80:Emit(HumanoidRootPart2.Parent.Torso);
            task.wait(0.1);
            local v81 = script.ArmRipper.Mesh.ImpactShockwave2:Clone();
            MeshEmitNew.new(v81):Emit(HumanoidRootPart.CFrame * CFrame.new(v81:GetAttribute("Offset")));
            task.wait(0.4);
            local v82 = script.ArmRipper.Mesh.PlayerWind2End:Clone();
            MeshEmitNew.new(v82):Emit(HumanoidRootPart2.Parent.Torso);
            script.ArmRipper.Mesh.WindBeams2.CFrame = HumanoidRootPart.CFrame * CFrame.new(0, 4, -3) * CFrame.Angles(3.141592653589793, 0, 0);
            local v83 = script.ArmRipper.Mesh.ImpactShockwave3:Clone();
            MeshEmitNew.new(v83):Emit(HumanoidRootPart.CFrame * CFrame.new(v83:GetAttribute("Offset")));
        end,

        [113] = function() -- Line: 461
            -- upvalues: u72 (copy), workspace_Thrown (ref), HumanoidRootPart (copy), u2 (ref), Debris2 (ref), MeshEmitNew (ref), HumanoidRootPart2 (copy)
            if not (u72 and u72.IsPlaying) then
                return;
            end;

            local v84 = script.Throw.PartFx:Clone();
            v84.Parent = workspace_Thrown;
            v84.CFrame = HumanoidRootPart.CFrame;
            u2(v84.ThrowFx);
            Debris2:AddItem(v84, 15);
            script.Throw.Mesh.WindBeams.CFrame = HumanoidRootPart.CFrame * CFrame.new(0, 7, -6) * CFrame.Angles(1.4835298641951802, 0, 0);
            local v85 = script.Throw.Mesh.WindThroweey:Clone();
            MeshEmitNew.new(v85):Emit(HumanoidRootPart.CFrame * CFrame.new(v85:GetAttribute("Offset")));
            local v86 = script.Throw.Mesh.RingMesh:Clone();
            MeshEmitNew.new(v86):Emit(HumanoidRootPart.CFrame * CFrame.new(v86:GetAttribute("Offset")));
            local v87 = script.Throw.Mesh.RingMesh2:Clone();
            MeshEmitNew.new(v87):Emit(HumanoidRootPart.CFrame * CFrame.new(v87:GetAttribute("Offset")));
            local v88 = script.Throw.Mesh.RingMesh3:Clone();
            MeshEmitNew.new(v88):Emit(HumanoidRootPart.CFrame * CFrame.new(v88:GetAttribute("Offset")));
            local v89 = script.Throw.Mesh.ImpactShockwave:Clone();
            MeshEmitNew.new(v89):Emit(HumanoidRootPart.CFrame * CFrame.new(v89:GetAttribute("Offset")));
            local v90 = script.Throw.Mesh.WindThroweey2:Clone();
            MeshEmitNew.new(v90):Emit(HumanoidRootPart.CFrame * CFrame.new(v90:GetAttribute("Offset")));
            local v91 = script.Throw.Mesh.PlayerWind:Clone();
            MeshEmitNew.new(v91):EmitRate(3, 0.8, HumanoidRootPart2.Parent.Torso);
            local v92 = script.Throw.Mesh.PlayerRing:Clone();
            MeshEmitNew.new(v92):EmitRate(7, 0.8, HumanoidRootPart2.Parent.Torso);
        end,

        [134] = function() -- Line: 510
            -- upvalues: u72 (copy), workspace_Thrown (ref), HumanoidRootPart (copy), u2 (ref), Debris2 (ref), MeshEmitNew (ref)
            if not (u72 and u72.IsPlaying) then
                return;
            end;

            local v93 = script.Landing.PartFx:Clone();
            v93.Parent = workspace_Thrown;
            v93.CFrame = HumanoidRootPart.CFrame;
            u2(v93.LandFx);
            Debris2:AddItem(v93, 15);
            local v94 = script.Landing.Mesh.ImpactShockwave:Clone();
            MeshEmitNew.new(v94):Emit(HumanoidRootPart.CFrame * CFrame.new(v94:GetAttribute("Offset")));
            local v95 = script.Landing.Mesh.WindDecal1:Clone();
            MeshEmitNew.new(v95):Emit(HumanoidRootPart.CFrame * CFrame.new(v95:GetAttribute("Offset")));
            local v96 = script.Landing.Mesh.WindDecal2:Clone();
            MeshEmitNew.new(v96):Emit(HumanoidRootPart.CFrame * CFrame.new(v96:GetAttribute("Offset")));
        end,

        [156] = function() -- Line: 535
            -- upvalues: u72 (copy), workspace_Thrown (ref), HumanoidRootPart (copy), u2 (ref), Debris2 (ref), u28 (ref), HumanoidRootPart2 (copy), MeshEmitNew (ref)
            if not (u72 and u72.IsPlaying) then
                return;
            end;

            local v97 = script.FourStabs.PartFx:Clone();
            v97.Parent = workspace_Thrown;
            v97.CFrame = HumanoidRootPart.CFrame;
            u2(v97.Stabs);
            Debris2:AddItem(v97, 15);
            u28(HumanoidRootPart2.Parent, Color3.fromRGB(255, 255, 255), Color3.fromRGB(255, 255, 255), 0.25, Enum.HighlightDepthMode.Occluded, 0);
            local v98 = script.FourStabs.Mesh.PlayerWind:Clone();
            local v99 = MeshEmitNew.new(v98);
            v99:Emit(HumanoidRootPart2.Parent.Torso);
            local v100 = script.FourStabs.Mesh.ImpactShockwaveTuff:Clone();
            local v101 = MeshEmitNew.new(v100);
            v101:Emit(HumanoidRootPart.CFrame * CFrame.new(v100:GetAttribute("Offset")));
            task.wait(0.2);
            u28(HumanoidRootPart2.Parent, Color3.fromRGB(255, 255, 255), Color3.fromRGB(255, 255, 255), 0.25, Enum.HighlightDepthMode.Occluded, 0);
            v99:Emit(HumanoidRootPart2.Parent.Torso);
            v101:Emit(HumanoidRootPart.CFrame * CFrame.new(v100:GetAttribute("Offset")));
            task.wait(0.2);
            u28(HumanoidRootPart2.Parent, Color3.fromRGB(255, 255, 255), Color3.fromRGB(255, 255, 255), 0.25, Enum.HighlightDepthMode.Occluded, 0);
            v99:Emit(HumanoidRootPart2.Parent.Torso);
            v101:Emit(HumanoidRootPart.CFrame * CFrame.new(v100:GetAttribute("Offset")));
            task.wait(0.3);
            u28(HumanoidRootPart2.Parent, Color3.fromRGB(255, 255, 255), Color3.fromRGB(255, 255, 255), 0.8, Enum.HighlightDepthMode.Occluded, 0);
            local v102 = script.FourStabs.Mesh.PlayerWind2End:Clone();
            local v103 = MeshEmitNew.new(v102);
            v103:Emit(HumanoidRootPart2.Parent.Torso);
            v103:Emit(HumanoidRootPart2.Parent.Torso);
            local v104 = script.FourStabs.Mesh.SphereMesh:Clone();
            MeshEmitNew.new(v104):Emit(HumanoidRootPart2.Parent.Torso);
            v101:Emit(HumanoidRootPart.CFrame * CFrame.new(v100:GetAttribute("Offset")));
        end,

        [192] = function() -- Line: 638
            -- upvalues: u72 (copy), workspace_Thrown (ref), HumanoidRootPart (copy), u4 (ref), Debris2 (ref), Random_new_ret (ref), Flipbook (ref), TweenService2 (ref), u6 (ref)
            if not (u72 and u72.IsPlaying) then
                return;
            end;

            local v105 = script.Charging.PartFx:Clone();
            v105.Parent = workspace_Thrown;
            v105.CFrame = HumanoidRootPart.CFrame;
            u4(v105.ChargeFx.Charge.PartFx);
            Debris2:AddItem(v105, 15);
            task.spawn(function() -- Line: 668
                -- upvalues: HumanoidRootPart (ref), Random_new_ret (ref), workspace_Thrown (ref), Flipbook (ref), TweenService2 (ref)
                local u106 = 4;

                for i = 1, 4 do
                    task.spawn(function() -- Line: 675
                        -- upvalues: HumanoidRootPart (ref), Random_new_ret (ref), workspace_Thrown (ref), u106 (ref), Flipbook (ref), TweenService2 (ref)
                        for i2 = 1, 1 do
                            local v107 = script.Charging.Mesh.SwirlFlipbook:Clone();
                            local v108 = HumanoidRootPart.CFrame * CFrame.new(0, 0, 5);
                            local CFrame_Angles = CFrame.Angles;
                            local v109 = Random_new_ret:NextNumber(0, 360, 0);
                            local math_rad_ret = math.rad(v109);
                            local v110 = Random_new_ret:NextNumber(0, 360, 0);
                            local math_rad_ret2 = math.rad(v110);
                            local v111 = Random_new_ret:NextNumber(0, 360, 0);
                            v107:PivotTo(v108 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v111))));
                            v107.Parent = workspace_Thrown;
                            game.Debris:AddItem(v107, 1);
                            local Root = v107.Root;
                            local meshflip = v107.meshflip;
                            local Decal = meshflip.Decal;
                            local Mesh = meshflip.Mesh;
                            Decal.ZIndex = u106;
                            u106 = u106 - 1;
                            local v112 = Random_new_ret:NextNumber(5, 12);
                            local u113 = Random_new_ret:NextNumber(0.75, 6);
                            Flipbook(Decal, "Childemperorstylizedmeshflip", false, (Random_new_ret:NextNumber(0.01, 0.015)));
                            TweenService2:Create(Mesh, TweenInfo.new(u113, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                Scale = Mesh.Scale * v112
                            }):Play();
                            local TweenInfo_new_ret = TweenInfo.new(u113, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
                            local v114 = {};
                            local CFrame2 = Root.CFrame;
                            local CFrame_Angles2 = CFrame.Angles;
                            local v115 = Random_new_ret:NextNumber(90, 180);
                            v114.CFrame = CFrame2 * CFrame_Angles2(0, math.rad(v115), 0);
                            TweenService2:Create(Root, TweenInfo_new_ret, v114):Play();
                            task.delay(u113 * 0.15, function() -- Line: 722
                                -- upvalues: TweenService2 (ref), Decal (copy), u113 (copy)
                                TweenService2:Create(Decal, TweenInfo.new(u113 * 0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                    Color3 = Color3.fromRGB(1255, 80, 0)
                                }):Play();
                            end);
                            task.delay(u113 * 0.4, function() -- Line: 728
                                -- upvalues: TweenService2 (ref), Decal (copy), u113 (copy)
                                TweenService2:Create(Decal, TweenInfo.new(u113 * 0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                    Color3 = Color3.fromRGB(0, 0, 0)
                                }):Play();
                            end);
                            task.wait(0.025);
                            local _ = i2;
                        end;
                    end);
                    local _ = i;
                end;
            end);
            task.wait(0.5);
            u6(v105.ChargeFx.Charge.PartFx);
        end,

        [234] = function() -- Line: 749
            -- upvalues: u72 (copy), workspace_Thrown (ref), HumanoidRootPart (copy), u2 (ref), u43 (ref), Debris2 (ref), u45 (ref), MeshEmitNew (ref), u28 (ref)
            if not (u72 and u72.IsPlaying) then
                return;
            end;

            local v116 = script.Uppercut.PartFx:Clone();
            v116.Parent = workspace_Thrown;
            v116.CFrame = HumanoidRootPart.CFrame;
            u2(v116.UppercutFx.Impact);
            u43(v116.UppercutFx, TweenInfo.new(0.09, Enum.EasingStyle.Circular, Enum.EasingDirection.In), 0.01);
            Debris2:AddItem(v116, 15);
            task.wait(0.425);
            u45(v116.UppercutFx);
            script.Uppercut.Mesh.WindBeams2.CFrame = HumanoidRootPart.CFrame * CFrame.new(0, 4, 0) * CFrame.Angles(1.5707963267948966, 0, 0);
            local v117 = script.Uppercut.Mesh.ImpactShockwave:Clone();
            MeshEmitNew.new(v117):Emit(HumanoidRootPart.CFrame * CFrame.new(v117:GetAttribute("Offset")));
            local v118 = script.Uppercut.Mesh.RingMesh:Clone();
            MeshEmitNew.new(v118):Emit(HumanoidRootPart.CFrame * CFrame.new(v118:GetAttribute("Offset")));
            local v119 = script.Uppercut.Mesh.WindThroweey:Clone();
            local v120 = MeshEmitNew.new(v119);
            v120:Emit(HumanoidRootPart.CFrame * CFrame.new(v119:GetAttribute("Offset")));
            v120:Emit(HumanoidRootPart.CFrame * CFrame.new(v119:GetAttribute("Offset")));
            local v121 = script.Uppercut.Mesh.ImpactShockwave2:Clone();
            MeshEmitNew.new(v121):Emit(HumanoidRootPart.CFrame * CFrame.new(v121:GetAttribute("Offset")));
            local v122 = script.Uppercut.Mesh.WindDecal2:Clone();
            MeshEmitNew.new(v122):Emit(HumanoidRootPart.CFrame * CFrame.new(v122:GetAttribute("Offset")));
            local v123 = script.Uppercut.Mesh.RingMesh2:Clone();
            MeshEmitNew.new(v123):Emit(HumanoidRootPart.CFrame * CFrame.new(v123:GetAttribute("Offset")));
            u28(HumanoidRootPart.Parent, Color3.fromRGB(255, 255, 255), Color3.fromRGB(255, 255, 255), 0.8, Enum.HighlightDepthMode.Occluded, 0.3);
        end,

        [289] = function() -- Line: 818
            -- upvalues: u72 (copy), workspace_Thrown (ref), HumanoidRootPart (copy), u2 (ref), Debris2 (ref), MeshEmitNew (ref)
            if not (u72 and u72.IsPlaying) then
                return;
            end;

            local v124 = script.EndLanding.PartFx:Clone();
            v124.Parent = workspace_Thrown;
            v124.CFrame = HumanoidRootPart.CFrame;
            u2(v124.LandFx);
            Debris2:AddItem(v124, 15);
            local v125 = script.EndLanding.Mesh.ImpactShockwave:Clone();
            MeshEmitNew.new(v125):Emit(HumanoidRootPart.CFrame * CFrame.new(v125:GetAttribute("Offset")));
            local v126 = script.EndLanding.Mesh.WindDecal1:Clone();
            MeshEmitNew.new(v126):Emit(HumanoidRootPart.CFrame * CFrame.new(v126:GetAttribute("Offset")));
            local v127 = script.EndLanding.Mesh.WindDecal2:Clone();
            MeshEmitNew.new(v127):Emit(HumanoidRootPart.CFrame * CFrame.new(v127:GetAttribute("Offset")));
            local v128 = script.EndLanding.Mesh.RingMesh:Clone();
            MeshEmitNew.new(v128):Emit(HumanoidRootPart.CFrame * CFrame.new(v128:GetAttribute("Offset")));
        end,

        [500] = function(p129) -- Line: 848
            p129:Destroy();
        end
    });
end;