-- ModuleScript: Transform
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/OverHeaven/Part_Icles/Transform

-- Decompiled with Potassium's decompiler.

local TypeRegistry = require(script.Parent.TypeRegistry);
require(script.Parent.PartConstants);
local DragModel = require(script.Parent.DragModel);

return function(u1) -- Line: 11
    -- upvalues: TypeRegistry (copy), DragModel (copy)
    if not u1.TransformCompleted then
        u1.TransformCompleted = Instance.new("BindableEvent");
    end;

    local function isWithin(p2, p3) -- Line: 19
        return p2 == p3 and true or p2:IsDescendantOf(p3);
    end;

    local function isNestedContent(p4, p5) -- Line: 26
        if p4:GetAttribute("Transformed") or p4:IsA("Attachment") then
            return true;
        end;

        if p4:IsA("ParticleEmitter") or p4:IsA("Light") then
            return true;
        end;

        if not (p4:IsA("Beam") or p4:IsA("Trail")) then
            return false;
        end;

        local Attachment0 = p4.Attachment0;
        local Attachment1 = p4.Attachment1;
        local v6 = (Attachment0 == nil or (Attachment0 == p5 and true or Attachment0:IsDescendantOf(p5))) and (Attachment1 == nil and true or (Attachment1 == p5 and true or Attachment1:IsDescendantOf(p5)));

        return v6;
    end;

    local u7 = {
        EmitParent = true,
        Link = true,
        AccelTarget = true,
        [TypeRegistry.CONFIG_NAME] = true
    };

    function u1.Transform(p8, u9) -- Line: 43
        -- upvalues: TypeRegistry (ref), DragModel (ref), isNestedContent (copy), u1 (copy)
        if u9:GetAttribute("Transformed") then
            return;
        end;

        local TypeFor = TypeRegistry.getTypeFor(u9);

        if not TypeFor and (u9:IsA("Model") or u9:IsA("BasePart")) and (u9:GetAttribute("IsReactor") and TypeRegistry.Types.Reactor) then
            return p8:TransformReactor(u9, TypeRegistry.Types.Reactor);
        end;

        if not TypeFor then
            if u9:IsA("BasePart") and (u9:GetAttribute("IsLightning") and TypeRegistry.Types.Lightning) then
                TypeFor = TypeRegistry.Types.Lightning;
            elseif u9:IsA("BasePart") and (u9:GetAttribute("IsCameraShake") and TypeRegistry.Types.CameraShake) then
                TypeFor = TypeRegistry.Types.CameraShake;
            elseif u9:IsA("BasePart") and (u9:GetAttribute("IsRocks") and TypeRegistry.Types.Rocks) then
                TypeFor = TypeRegistry.Types.Rocks;
            elseif u9:IsA("BasePart") and (u9:GetAttribute("IsRope") and TypeRegistry.Types.Rope) then
                TypeFor = TypeRegistry.Types.Rope;
            elseif u9:IsA("BasePart") and (u9:GetAttribute("IsDistortion") and TypeRegistry.Types.Distortion) then
                TypeFor = TypeRegistry.Types.Distortion;
            elseif (u9:IsA("BasePart") or u9:IsA("Attachment")) and (u9:GetAttribute("IsContainer") and TypeRegistry.Types.Container) then
                TypeFor = TypeRegistry.Types.Container;
            else
                if not ((u9:IsA("BasePart") or u9:IsA("Attachment")) and (u9:GetAttribute("IsForce") and TypeRegistry.Types.Force)) then
                    return;
                end;

                TypeFor = TypeRegistry.Types.Force;
            end;
        end;

        local v10 = TypeFor == TypeRegistry.Types.Lightning;
        local v11 = TypeFor == TypeRegistry.Types.CameraShake;
        local v12 = TypeFor == TypeRegistry.Types.Rocks;
        local v13 = TypeFor == TypeRegistry.Types.Rope;
        local v14 = TypeFor == TypeRegistry.Types.Distortion;
        local v15 = TypeFor == TypeRegistry.Types.Container;
        local v16 = TypeFor == TypeRegistry.Types.Force;

        if TypeFor.directAccess then
            if u9:IsA("Trail") and TypeRegistry.Types.TrailEmitter then
                TypeFor = TypeRegistry.Types.TrailEmitter;
            else
                if not (u9:IsA("Beam") and TypeRegistry.Types.Beam) then
                    return;
                end;

                TypeFor = TypeRegistry.Types.Beam;
            end;
        end;

        if u9:IsA("Model") then
            return p8:TransformModel(u9, TypeFor);
        end;

        local v17 = TypeRegistry.createConfig(u9, TypeFor);
        DragModel.mark(v17);
        local v18 = {};

        if not (v11 or (v14 or v16)) and (u9:IsA("BasePart") or u9:IsA("Attachment")) then
            for _, child in ipairs(u9:GetChildren()) do
                if isNestedContent(child, u9) then
                    table.insert(v18, child);
                end;
            end;

            for _, v in ipairs(v18) do
                v.Parent = nil;
            end;
        end;

        local v19 = u9:Clone();
        v19.Name = "RenderTemplate";

        for _, child in v19:GetChildren() do
            if not (child:GetAttribute("Transformed") or child:IsA("Attachment")) then
                if child.Name == TypeRegistry.CONFIG_NAME or (child.Name == "EmitParent" or (child.Name == "Link" or (child.Name == "AccelTarget" or (child.Name == "Target" or child.Name == "ImageFlipbooks")))) then
                    child:Destroy();
                elseif u9:IsA("Light") or (u9:IsA("Highlight") or u9:IsA("Sound")) then
                    child:Destroy();
                elseif u9:IsA("Attachment") then
                    if child.Name == "MeshFlipbooks" or (child.Name == "BeamFlipbooks" or child.Name == "GraphBlender") then
                        child:Destroy();
                    end;
                elseif u9:IsA("ImageLabel") then
                    if not child:IsA("UIComponent") then
                        child:Destroy();
                    end;
                elseif not (child:IsA("SpecialMesh") or (child:IsA("Decal") or (child:IsA("Texture") or child:IsA("SurfaceAppearance")))) then
                    child:Destroy();
                end;
            end;
        end;

        for _, v in ipairs(v18) do
            v.Parent = v19;
        end;

        for _, v in ipairs({ "Transformed", "Qwinkle", "IsEmitter", "EmitCount", "EmitDuration", "EmitDelay", "EmissionMode", "AnimateLoop", "PreloadTexture", "LinkMode", "LinkSource" }) do
            v19:SetAttribute(v, nil);
        end;

        if v19:IsA("BasePart") then
            v19.Anchored = true;
            v19.CanCollide = false;
            v19.CanQuery = false;
            v19.CanTouch = false;
            v19.CastShadow = false;
            v19.Massless = true;
            v19.Locked = true;
            v19.Transparency = 1;

            for _, child in ipairs(v19:GetChildren()) do
                if child:IsA("Decal") or child:IsA("Texture") then
                    child.Transparency = 1;
                end;
            end;
        end;

        if v19:IsA("Attachment") then
            v19.CFrame = CFrame.new();
        end;

        for _, descendant in ipairs(v19:GetDescendants()) do
            if (descendant:IsA("ParticleEmitter") or descendant:IsA("Trail")) and not descendant:GetAttribute("Transformed") then
                descendant.Enabled = false;
            end;
        end;

        v19.Parent = u9;

        if u9:IsA("BasePart") and not (u9:IsA("Terrain") or (v11 or (v14 or (v15 or v16)))) then
            local Size = u9.Size;
            local v20 = u9:FindFirstChildWhichIsA("SpecialMesh");

            if v20 then
                Size = v20.Scale;
            end;

            local Color = u9.Color;
            local Transparency = u9.Transparency;

            if v10 or v13 then
                local NumberSequence_new = NumberSequence.new;
                local math_min_ret = math.min(u9.Size.X, u9.Size.Y);
                v17:SetAttribute("Thickness", NumberSequence_new((math.max(0.05, math_min_ret))));
            elseif not v12 then
                v17:SetAttribute("SizeX", NumberSequence.new(Size.X));
                v17:SetAttribute("SizeY", NumberSequence.new(Size.Y));
                v17:SetAttribute("SizeZ", NumberSequence.new(Size.Z));
                v17:SetAttribute("DecalLayers", true);
            end;

            v17:SetAttribute("Color", ColorSequence.new(Color));
            v17:SetAttribute("Transparency", NumberSequence.new(Transparency));
        end;

        if u9:IsA("BasePart") and not v15 then
            for _, child in ipairs(u9:GetChildren()) do
                if child ~= v19 and (child:IsA("SpecialMesh") or (child:IsA("Decal") or child:IsA("Texture"))) then
                    child:Destroy();
                end;
            end;

            u9.Transparency = 1;

            if v12 then
                u9.CanCollide = false;
            end;
        elseif u9:IsA("Light") then
            u9.Enabled = false;
        elseif u9:IsA("Sound") then
            u9:Stop();
            u9.Playing = false;
        elseif u9:IsA("Highlight") then
            u9.Enabled = false;
        elseif u9:IsA("PostProcessEffect") then
            u9.Enabled = false;
        elseif u9:IsA("ImageLabel") then
            u9.Visible = false;
        end;

        if u9:IsA("Light") then
            v17:SetAttribute("PLRange", NumberSequence.new(u9.Range));
            v17:SetAttribute("PLBrightness", NumberSequence.new(u9.Brightness));
            v17:SetAttribute("PLColor", ColorSequence.new(u9.Color));
            v17:SetAttribute("Shadows", u9.Shadows);

            if u9:IsA("SpotLight") or u9:IsA("SurfaceLight") then
                v17:SetAttribute("PLAngle", NumberSequence.new(u9.Angle));
                v17:SetAttribute("PLFace", u9.Face.Name);
            end;
        end;

        if u9:IsA("Sound") then
            v17:SetAttribute("SndVolume", NumberSequence.new(u9.Volume));
            v17:SetAttribute("SndPlaybackSpeed", NumberSequence.new(u9.PlaybackSpeed));
            v17:SetAttribute("RollOffMin", u9.RollOffMinDistance);
            v17:SetAttribute("RollOffMax", u9.RollOffMaxDistance);
            v17:SetAttribute("Looped", u9.Looped);
            v19.Playing = false;
        end;

        if u9:IsA("BlurEffect") then
            v17:SetAttribute("BlurSize", NumberSequence.new(u9.Size));
        elseif u9:IsA("BloomEffect") then
            v17:SetAttribute("BloomIntensity", NumberSequence.new(u9.Intensity));
            v17:SetAttribute("BloomSize", NumberSequence.new(u9.Size));
            v17:SetAttribute("BloomThreshold", NumberSequence.new(u9.Threshold));
        elseif u9:IsA("ColorCorrectionEffect") then
            v17:SetAttribute("CCBrightness", NumberSequence.new(u9.Brightness));
            v17:SetAttribute("CCContrast", NumberSequence.new(u9.Contrast));
            v17:SetAttribute("CCSaturation", NumberSequence.new(u9.Saturation));
            v17:SetAttribute("CCTintColor", ColorSequence.new(u9.TintColor));
        elseif u9:IsA("Atmosphere") then
            v17:SetAttribute("AtmDensity", NumberSequence.new(u9.Density));
            v17:SetAttribute("AtmOffset", NumberSequence.new(u9.Offset));
            v17:SetAttribute("AtmGlare", NumberSequence.new(u9.Glare));
            v17:SetAttribute("AtmHaze", NumberSequence.new(u9.Haze));
            v17:SetAttribute("AtmColor", ColorSequence.new(u9.Color));
            v17:SetAttribute("AtmDecay", ColorSequence.new(u9.Decay));
        elseif u9:IsA("Highlight") then
            v17:SetAttribute("HLFillColor", ColorSequence.new(u9.FillColor));
            v17:SetAttribute("HLFillTransparency", NumberSequence.new(u9.FillTransparency));
            v17:SetAttribute("HLOutlineColor", ColorSequence.new(u9.OutlineColor));
            v17:SetAttribute("HLOutlineTransparency", NumberSequence.new(u9.OutlineTransparency));
            v17:SetAttribute("HLDepthMode", u9.DepthMode.Name);

            if not u9:FindFirstChild("Adornee") then
                local ObjectValue = Instance.new("ObjectValue");
                ObjectValue.Name = "Adornee";
                ObjectValue.Value = nil;
                ObjectValue.Parent = u9;
            end;
        end;

        if v19:IsA("PostProcessEffect") then
            v19.Enabled = false;
        end;

        if u9:IsA("ImageLabel") then
            if v19:IsA("ImageLabel") then
                v19.Visible = false;
            end;

            if u9.BackgroundTransparency == 0 then
                u9.BackgroundTransparency = 1;
            end;

            v17:SetAttribute("Image", u9.Image);
            v17:SetAttribute("Position", u9.Position);
            v17:SetAttribute("ImgSize", u9.Size);
            v17:SetAttribute("AnchorPoint", u9.AnchorPoint);
            v17:SetAttribute("ZIndex", u9.ZIndex);
            v17:SetAttribute("ScaleType", u9.ScaleType.Name);
            v17:SetAttribute("ResampleMode", u9.ResampleMode.Name);

            if not u9:FindFirstChild("ImageFlipbooks") then
                local Folder = Instance.new("Folder");
                Folder.Name = "ImageFlipbooks";
                Folder.Parent = u9;
            end;
        end;

        if u9:IsA("BasePart") and not (u9:IsA("Terrain") or (v10 or (v11 or (v12 or (v13 or (v14 or (v15 or (v16 or u9:FindFirstChild("MeshFlipbooks"))))))))) then
            local Folder = Instance.new("Folder");
            Folder.Name = "MeshFlipbooks";
            Folder.Parent = u9;
        end;

        if u9:IsA("Trail") then
            u9.Enabled = false;

            if v19:IsA("Trail") then
                v19.Enabled = false;
            end;

            v17:SetAttribute("TEmitBrightness", NumberSequence.new(u9.Brightness));
            v17:SetAttribute("TEmitLightEmission", NumberSequence.new(u9.LightEmission));
            v17:SetAttribute("TEmitLightInfluence", NumberSequence.new(u9.LightInfluence));
            v17:SetAttribute("TEmitTextureLength", NumberSequence.new(u9.TextureLength));
            v17:SetAttribute("TEmitMinLength", NumberSequence.new(u9.MinLength));
            v17:SetAttribute("TEmitMaxLength", NumberSequence.new(u9.MaxLength));
            v17:SetAttribute("TEmitTrailLife", NumberRange.new(u9.Lifetime));

            if not u9:FindFirstChild("GraphBlender") then
                local Folder = Instance.new("Folder");
                Folder.Name = "GraphBlender";
                local Configuration = Instance.new("Configuration");
                Configuration.Name = "1";
                Configuration:SetAttribute("Time", 0);
                Configuration:SetAttribute("Width", u9.WidthScale or NumberSequence.new(1));
                Configuration:SetAttribute("Transparency", u9.Transparency or NumberSequence.new(0));
                Configuration:SetAttribute("Color", u9.Color or ColorSequence.new(Color3.new(1, 1, 1)));
                Configuration:SetAttribute("_AutoTime", true);
                Configuration.Parent = Folder;
                Folder.Parent = u9;
            end;

            if not u9:FindFirstChild("TrailFlipbooks") then
                local Folder = Instance.new("Folder");
                Folder.Name = "TrailFlipbooks";
                Folder.Parent = u9;
            end;
        end;

        if u9:IsA("Beam") then
            u9.Enabled = false;
            u9.LightInfluence = 0;

            if v19:IsA("Beam") then
                v19.Enabled = false;
                v19.LightInfluence = 0;
            end;

            if not u9:FindFirstChild("BeamFlipbooks") then
                local Folder = Instance.new("Folder");
                Folder.Name = "BeamFlipbooks";
                Folder.Parent = u9;
            end;

            v17:SetAttribute("BeamBrightness", NumberSequence.new(u9.Brightness));
            v17:SetAttribute("CurveSize0", NumberSequence.new(u9.CurveSize0));
            v17:SetAttribute("CurveSize1", NumberSequence.new(u9.CurveSize1));
            v17:SetAttribute("Width0", NumberSequence.new(u9.Width0));
            v17:SetAttribute("Width1", NumberSequence.new(u9.Width1));
            v17:SetAttribute("LightEmission", NumberSequence.new(u9.LightEmission));
            v17:SetAttribute("BeamLightInfluence", NumberSequence.new(0));
            v17:SetAttribute("Segments", NumberSequence.new(u9.Segments));
            v17:SetAttribute("TextureLength", NumberSequence.new(u9.TextureLength));
            v17:SetAttribute("TextureSpeed", NumberSequence.new(u9.TextureSpeed));
            v17:SetAttribute("FaceCamera", u9.FaceCamera);
            v17:SetAttribute("ZOffset", u9.ZOffset);
            v17:SetAttribute("BeamTextureMode", u9.TextureMode.Name);
            local Folder = Instance.new("Folder");
            Folder.Name = "GraphBlender";
            local Configuration = Instance.new("Configuration");
            Configuration.Name = "1";
            Configuration:SetAttribute("Time", 0);
            Configuration:SetAttribute("Transparency", u9.Transparency);
            Configuration:SetAttribute("Color", u9.Color);
            Configuration:SetAttribute("_AutoTime", true);
            Configuration.Parent = Folder;
            Folder.Parent = u9;
        end;

        if not u9:FindFirstChild("EmitParent") then
            local ObjectValue = Instance.new("ObjectValue");
            ObjectValue.Name = "EmitParent";
            ObjectValue.Value = nil;
            ObjectValue.Parent = u9;
        end;

        if (u9:IsA("BasePart") or u9:IsA("Attachment")) and not (v11 or (v12 or (v13 or (v14 or (v15 or u9:FindFirstChild("Link")))))) then
            local ObjectValue = Instance.new("ObjectValue");
            ObjectValue.Name = "Link";
            ObjectValue.Parent = u9;
        end;

        if (u9:IsA("BasePart") or v16) and not (v10 or (v11 or (v12 or (v13 or (v14 or (v15 or u9:FindFirstChild("AccelTarget"))))))) then
            local ObjectValue = Instance.new("ObjectValue");
            ObjectValue.Name = "AccelTarget";
            ObjectValue.Value = nil;
            ObjectValue.Parent = u9;
        end;

        if u9:IsA("BasePart") and not (v11 or (v12 or (v13 or (v14 or (v15 or (v16 or u9:FindFirstChild("ShapePart"))))))) then
            local ObjectValue = Instance.new("ObjectValue");
            ObjectValue.Name = "ShapePart";
            ObjectValue.Value = u9;
            ObjectValue.Parent = u9;
        end;

        if (v10 or v13) and not u9:FindFirstChild("Target") then
            local ObjectValue = Instance.new("ObjectValue");
            ObjectValue.Name = "Target";
            ObjectValue.Value = nil;
            ObjectValue.Parent = u9;
        end;

        u9:SetAttribute("Transformed", true);
        u9:SetAttribute("Qwinkle", true);
        u9:SetAttribute("_EvenCycleId", game:GetService("HttpService"):GenerateGUID(false));
        u9:SetAttribute("EmitCount", 1);
        u9:SetAttribute("EmitDuration", 0);
        u9:SetAttribute("EmitDelay", 0);
        u9:SetAttribute("IsEmitter", true);

        if u9:IsA("BasePart") or (u9:IsA("Beam") or (u9:IsA("Trail") or u9:IsA("ImageLabel"))) then
            u9:SetAttribute("PreloadTexture", false);
        end;

        u9:SetAttribute("EmissionMode", u9:IsA("Atmosphere") and "Animate" or "Emit");
        u9:SetAttribute("AnimateLoop", false);

        if not v15 and (u9:IsA("BasePart") and not (v11 or (v12 or (v13 or v14))) or (u9:IsA("Beam") or (u9:IsA("Attachment") or u9:IsA("Model")))) then
            u9:SetAttribute("LinkMode", "Follow");
            u9:SetAttribute("LinkSource", "None");
        end;

        pcall(function() -- Line: 421
            -- upvalues: u1 (ref), u9 (copy)
            u1.TransformCompleted:Fire(u9);
        end);
    end;

    function u1.TransformModel(p21, u22, p23) -- Line: 428
        -- upvalues: DragModel (ref), TypeRegistry (ref), u7 (copy), u1 (copy)
        if u22:GetAttribute("Transformed") then
            return;
        end;

        DragModel.mark(TypeRegistry.createConfig(u22, p23));
        local Pivot = u22:GetPivot();
        local PrimaryPart = u22.PrimaryPart;
        local v24 = {};

        for _, child in ipairs(u22:GetChildren()) do
            if not u7[child.Name] then
                table.insert(v24, child);
            end;
        end;

        for _, v in ipairs(v24) do
            v.Parent = nil;
        end;

        local v25 = u22:Clone();
        v25.Name = "RenderTemplate";

        for _, child in v25:GetChildren() do
            child:Destroy();
        end;

        for _, v in ipairs(v24) do
            v.Parent = v25;
        end;

        v25.PrimaryPart = PrimaryPart;
        v25.WorldPivot = Pivot;
        u22.WorldPivot = Pivot;

        for _, v in ipairs({ "Transformed", "Qwinkle", "IsEmitter", "EmitCount", "EmitDuration", "EmitDelay", "EmissionMode", "AnimateLoop" }) do
            v25:SetAttribute(v, nil);
        end;

        for _, descendant in v25:GetDescendants() do
            if descendant:IsA("BasePart") then
                descendant.Anchored = true;
                descendant.CanCollide = false;
                descendant.CanQuery = false;
                descendant.CanTouch = false;
                descendant.CastShadow = false;
                descendant.Massless = true;
            elseif (descendant:IsA("ParticleEmitter") or descendant:IsA("Trail")) and not descendant:GetAttribute("Transformed") then
                descendant.Enabled = false;
            end;
        end;

        v25.Parent = u22;

        if not u22:FindFirstChild("EmitParent") then
            local ObjectValue = Instance.new("ObjectValue");
            ObjectValue.Name = "EmitParent";
            ObjectValue.Value = nil;
            ObjectValue.Parent = u22;
        end;

        if not u22:FindFirstChild("Link") then
            local ObjectValue = Instance.new("ObjectValue");
            ObjectValue.Name = "Link";
            ObjectValue.Parent = u22;
        end;

        u22:SetAttribute("Transformed", true);
        u22:SetAttribute("Qwinkle", true);
        u22:SetAttribute("EmitCount", 1);
        u22:SetAttribute("EmitDuration", 0);
        u22:SetAttribute("EmitDelay", 0);
        u22:SetAttribute("IsEmitter", true);
        u22:SetAttribute("PreloadTexture", false);
        u22:SetAttribute("EmissionMode", "Emit");
        u22:SetAttribute("AnimateLoop", false);
        u22:SetAttribute("LinkMode", "Follow");
        u22:SetAttribute("LinkSource", "None");
        pcall(function() -- Line: 500
            -- upvalues: u1 (ref), u22 (copy)
            u1.TransformCompleted:Fire(u22);
        end);
    end;
end;