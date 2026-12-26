-- ModuleScript: Candy Bowl
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Candy Bowl

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local script = p1.script;
    local Players = game:GetService("Players");
    local RunService = game:GetService("RunService");
    local TweenService = game:GetService("TweenService");
    local SoundService = game:GetService("SoundService");
    local Debris = game:GetService("Debris");
    local u2 = script.RealAssets["Candy Bowl"];
    local CloneGlow = script.Parent.CloneGlow;
    local u3 = {
        [76122647507041] = {
            Sound = 135389414686014
        },
        [80376871997973] = {
            Sound = 101300058957631
        }
    };
    local u4 = {
        SoundVolume = 1,
        ScreenFlash = 0.5,
        SoundFadeOut = 0.3,
        SpinSpeed = 3.141592653589793,
        GhostColor = Color3.new(1, 1, 1),
        GhostTransparency = 0.5,
        RainbowSpeed = 0.25,
        RainbowSpread = 0.08,
        RainbowSaturation = 0.85,
        RainbowBrightness = 0.6,
        RainbowRate = 4,
        RainbowLiteRate = 2,
        RainbowRange = 80,
        GlassFov = 15,
        GlassPixelsPerStud = 60,
        GlassLitePixelsPerStud = 30,
        GlassPictureRaise = 0.3,
        GlassSound = 94070747050357,
        GlassBreakSound = 98865944658395,
        GlassSoundSkip = 0.1,
        GlassBreakSkip = 0.06,
        GlassSoundVolume = 1,
        GlassShards = 24,
        GlassLiteShards = 12,
        ShardScale = { 2.8, 4.8 },
        ShardSpeed = { 16, 30 },
        ShardOut = 10,
        ShardUp = { 6, 14 },
        ShardSpin = 15,
        ShardTrail = 0.12,
        ShardTrailWidth = 0.1,
        ShardRest = 1.6,
        ShardShrink = 0.6
    };
    local u5 = { "Head", "Torso", "Left Arm", "Right Arm", "Left Leg", "Right Leg" };

    local function lite() -- Line: 54
        -- upvalues: Players (copy)
        local LocalPlayer = Players.LocalPlayer;

        return LocalPlayer and (LocalPlayer:GetAttribute("S_FastMode") or LocalPlayer:GetAttribute("S_PotatoMode")) and true or false;
    end;

    local function looks(p6) -- Line: 59
        -- upvalues: u5 (copy)
        local v7 = {};

        for _, v in u5 do
            local v8 = p6:FindFirstChild(v);

            if v8 then
                table.insert(v7, v8);

                for _, child in v8:GetChildren() do
                    if child:IsA("Decal") then
                        table.insert(v7, child);
                    end;
                end;
            end;
        end;

        for _, descendant in p6:GetDescendants() do
            if descendant:IsA("Accessory") and not descendant:GetAttribute("Cfoldered") then
                for _, descendant2 in descendant:GetDescendants() do
                    table.insert(v7, descendant2);
                end;
            end;
        end;

        return v7;
    end;

    local u9 = {};

    local function newSound(p10) -- Line: 83
        -- upvalues: SoundService (copy)
        local Sound = Instance.new("Sound");
        Sound.SoundId = "rbxassetid://" .. p10;
        Sound.Parent = SoundService;

        return Sound;
    end;

    local function take(p11) -- Line: 89
        -- upvalues: u9 (copy), SoundService (copy)
        local v12 = u9[p11];

        if not v12 then
            v12 = Instance.new("Sound");
            v12.SoundId = "rbxassetid://" .. p11;
            v12.Parent = SoundService;
        end;

        local Sound = Instance.new("Sound");
        Sound.SoundId = "rbxassetid://" .. p11;
        Sound.Parent = SoundService;
        u9[p11] = Sound;

        return v12;
    end;

    local function glow(p13, p14) -- Line: 95
        -- upvalues: CloneGlow (copy), Debris (copy)
        local v15 = CloneGlow:Clone();
        v15.Color = ColorSequence.new(p14);
        v15.Parent = p13;
        v15:Emit(5);
        Debris:AddItem(v15, v15.Lifetime.Max + 1);
    end;

    local function screenFlash() -- Line: 103
        -- upvalues: Players (copy), TweenService (copy), u4 (copy)
        local ScreenGui = Instance.new("ScreenGui");
        ScreenGui.Name = "CandyFlash";
        ScreenGui.IgnoreGuiInset = true;
        ScreenGui.DisplayOrder = 100;
        ScreenGui.ResetOnSpawn = false;
        local Frame = Instance.new("Frame");
        Frame.Size = UDim2.fromScale(1, 1);
        Frame.BackgroundColor3 = Color3.new(1, 1, 1);
        Frame.BorderSizePixel = 0;
        Frame.Parent = ScreenGui;
        ScreenGui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui");
        local v16 = TweenService:Create(Frame, TweenInfo.new(u4.ScreenFlash, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            BackgroundTransparency = 1
        });
        v16.Completed:Once(function() -- Line: 116
            -- upvalues: ScreenGui (copy)
            ScreenGui:Destroy();
        end);
        v16:Play();
    end;

    local u17 = {};

    local function strip(p18) -- Line: 151
        -- upvalues: u17 (copy), looks (copy)
        local u19 = {};
        local u20 = {};

        local function set(p21, p22, p23) -- Line: 153
            -- upvalues: u19 (copy), u20 (copy), u17 (ref)
            local v24 = u19[p21];

            if not v24 then
                v24 = {};
                u19[p21] = v24;
                u20[p21] = {};
            end;

            if v24[p22] == nil then
                v24[p22] = p21[p22];
            end;

            p21[p22] = p23;
            local v25 = p21[p22];

            if v25 == nil then
                v25 = u17;
            end;

            u20[p21][p22] = v25;
        end;

        local v26 = looks(p18);

        for _, v in v26 do
            if v:IsA("MeshPart") then
                set(v, "TextureID", "");
            elseif v:IsA("SpecialMesh") then
                set(v, "TextureId", "");
            elseif v:IsA("SurfaceAppearance") then
                set(v, "Parent", nil);
            end;
        end;

        for _, child in p18:GetChildren() do
            if child:IsA("Shirt") then
                set(child, "ShirtTemplate", "");
            elseif child:IsA("Pants") then
                set(child, "PantsTemplate", "");
            elseif child:IsA("ShirtGraphic") then
                set(child, "Graphic", "");
            end;
        end;

        return set, v26, function() -- Line: 186
            -- upvalues: u19 (copy), u20 (copy), u17 (ref)
            for i, v in u19 do
                local v27 = i;

                for i2, v2 in v do
                    local v28 = v27[i2];
                    local v29 = u20[v27][i2];

                    if v28 == nil and v29 == u17 or v28 == v29 then
                        if i2 == "Parent" then
                            if v2 and v2.Parent then
                                v27.Parent = v2;
                            end;
                        elseif v27.Parent then
                            v27[i2] = v2;
                        end;
                    end;
                end;
            end;
        end;
    end;

    local u30 = {
        Humanoid = true,
        Shirt = true,
        Pants = true,
        ShirtGraphic = true,
        BodyColors = true,
        CharacterMesh = true
    };

    local function snapshot(p31) -- Line: 273
        -- upvalues: u30 (copy), u5 (copy)
        local Archivable = p31.Archivable;
        p31.Archivable = true;
        local v32 = p31:Clone();
        p31.Archivable = Archivable;

        if not v32 then
            return;
        end;

        for _, child in v32:GetChildren() do
            local v33 = u30[child.ClassName];

            if not v33 then
                if child:IsA("BasePart") then
                    v33 = table.find(u5, child.Name);

                    if not v33 then
                        if child.Name == "HumanoidRootPart" or child.Name == "FakeHead" then
                            v33 = true;
                        else
                            v33 = child:IsA("Accessory") and not child:GetAttribute("Cfoldered");
                        end;
                    end;
                else
                    v33 = child:IsA("Accessory") and not child:GetAttribute("Cfoldered");
                end;
            end;

            if not v33 then
                child:Destroy();
            end;
        end;

        for _, descendant in v32:GetDescendants() do
            if descendant:IsA("LuaSourceContainer") or (descendant:IsA("Sound") or (descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or (descendant:IsA("Trail") or (descendant:IsA("Light") or (descendant:IsA("GuiBase") or descendant:IsA("Accessory") and descendant:GetAttribute("Cfoldered"))))))) then
                descendant:Destroy();
            elseif (descendant:IsA("BasePart") or descendant:IsA("Decal")) and descendant:GetAttribute("HiddenTransparency") ~= nil then
                descendant.Transparency = descendant:GetAttribute("HiddenTransparency");
            end;
        end;

        local HumanoidRootPart = v32:FindFirstChild("HumanoidRootPart");

        if HumanoidRootPart then
            local v34 = {};

            for _, descendant in v32:GetDescendants() do
                if descendant:IsA("BasePart") then
                    descendant.Anchored = true;
                elseif descendant:IsA("JointInstance") and (descendant.Part0 and (descendant.Part1 and (descendant.Part0:IsDescendantOf(v32) and descendant.Part1:IsDescendantOf(v32)))) then
                    table.insert(v34, descendant);
                end;
            end;

            local v35 = true;
            local v36 = {
                [HumanoidRootPart] = true
            };

            while v35 do
                v35 = false;

                for _, v in v34 do
                    local Part0 = v.Part0;
                    local Part1 = v.Part1;

                    if v36[Part0] and not v36[Part1] then
                        Part1.CFrame = Part0.CFrame * v.C0 * v.C1:Inverse();
                        v36[Part1] = true;
                        v35 = true;
                    elseif v36[Part1] and not v36[Part0] then
                        Part0.CFrame = Part1.CFrame * v.C1 * v.C0:Inverse();
                        v36[Part0] = true;
                        v35 = true;
                    end;
                end;
            end;

            local v37 = v32:FindFirstChildOfClass("Humanoid");

            if v37 then
                v37.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;
            end;

            return v32;
        end;

        v32:Destroy();
    end;

    local function paint(p38, p39, p40, p41, p42) -- Line: 331
        -- upvalues: Players (copy), u4 (copy)
        local SurfaceGui = Instance.new("SurfaceGui");
        SurfaceGui.Name = "CandyGlassPicture" .. p39.Name;
        SurfaceGui.Face = p39;
        SurfaceGui.Adornee = p38;
        SurfaceGui.ResetOnSpawn = false;
        SurfaceGui.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud;
        local LocalPlayer = Players.LocalPlayer;
        SurfaceGui.PixelsPerStud = (LocalPlayer and (LocalPlayer:GetAttribute("S_FastMode") or LocalPlayer:GetAttribute("S_PotatoMode")) and true or false) and u4.GlassLitePixelsPerStud or u4.GlassPixelsPerStud;
        SurfaceGui.LightInfluence = 0;
        local ViewportFrame = Instance.new("ViewportFrame");
        ViewportFrame.Size = UDim2.fromScale(1, 1);
        ViewportFrame.BackgroundTransparency = 1;
        ViewportFrame.Ambient = Color3.fromRGB(170, 170, 170);
        ViewportFrame.LightColor = Color3.new(1, 1, 1);
        ViewportFrame.LightDirection = p42;
        ViewportFrame.Parent = SurfaceGui;
        local Camera = Instance.new("Camera");
        Camera.FieldOfView = u4.GlassFov;
        Camera.CFrame = p41;
        Camera.Parent = ViewportFrame;
        ViewportFrame.CurrentCamera = Camera;
        p40.Parent = ViewportFrame;
        SurfaceGui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui");

        return SurfaceGui;
    end;

    local function shatter(p43) -- Line: 357
        -- upvalues: u2 (copy), Players (copy), u4 (copy), TweenService (copy), Debris (copy)
        local GlassPane = u2.GlassPane;
        local Random_new_ret = Random.new();
        local Children = u2.Shards:GetChildren();
        local Size = GlassPane.Size;
        local v44 = workspace:FindFirstChild("Thrown") or workspace;
        local ColorSequence_new_ret = ColorSequence.new(GlassPane.Color);
        local NumberSequence_new_ret = NumberSequence.new(GlassPane.Transparency, 1);
        local LocalPlayer = Players.LocalPlayer;
        local v45 = LocalPlayer and (LocalPlayer:GetAttribute("S_FastMode") or LocalPlayer:GetAttribute("S_PotatoMode")) and true or false;

        for i = 1, v45 and u4.GlassLiteShards or u4.GlassShards do
            local u46 = Children[Random_new_ret:NextInteger(1, #Children)]:Clone();
            u46:ScaleTo(Random_new_ret:NextNumber(u4.ShardScale[1], u4.ShardScale[2]));
            local v47 = Random_new_ret:NextNumber(-0.5, 0.5) * Size.X;
            local v48 = Random_new_ret:NextNumber(-0.5, 0.5) * Size.Y;
            u46:PivotTo(p43 * CFrame.new(v47, v48, 0) * CFrame.Angles(0, 0, Random_new_ret:NextNumber(0, 6.283185307179586)));
            local _ = i;

            for _, descendant in u46:GetDescendants() do
                if descendant:IsA("BasePart") then
                    local MaterialVariant = GlassPane.MaterialVariant;
                    descendant.Material = GlassPane.Material;
                    descendant.MaterialVariant = MaterialVariant;
                    local Transparency = GlassPane.Transparency;
                    local Reflectance = GlassPane.Reflectance;
                    descendant.Color = GlassPane.Color;
                    descendant.Transparency = Transparency;
                    descendant.Reflectance = Reflectance;
                    descendant.CastShadow = GlassPane.CastShadow;
                    descendant.CanCollide = true;
                    descendant.CollisionGroup = "untouchable";
                    descendant.CustomPhysicalProperties = PhysicalProperties.new(2.4, 0.4, 0.15);
                    descendant.Anchored = false;
                end;
            end;

            local PrimaryPart = u46.PrimaryPart;
            local Attachment = Instance.new("Attachment");
            local Attachment2 = Instance.new("Attachment");
            local Vector3_new_ret = Vector3.new(0, u4.ShardTrailWidth / 2, 0);
            local Vector3_new_ret2 = Vector3.new(0, -u4.ShardTrailWidth / 2, 0);
            Attachment.Position = Vector3_new_ret;
            Attachment2.Position = Vector3_new_ret2;
            Attachment.Parent = PrimaryPart;
            Attachment2.Parent = PrimaryPart;
            local Trail = Instance.new("Trail");
            Trail.Attachment0 = Attachment;
            Trail.Attachment1 = Attachment2;
            Trail.Lifetime = u4.ShardTrail;
            Trail.Color = ColorSequence_new_ret;
            Trail.Transparency = NumberSequence_new_ret;
            Trail.WidthScale = NumberSequence.new(1, 0);
            Trail.FaceCamera = true;
            Trail.LightEmission = 0.3;
            Trail.Enabled = not v45;
            Trail.Parent = PrimaryPart;
            local v49 = p43:VectorToWorldSpace((Vector3.new(v47, v48, 0)));
            local v50 = v49.Magnitude > 0.05 and v49.Unit or Vector3.new(0, 1, 0);
            u46.Parent = v44;
            PrimaryPart.AssemblyLinearVelocity = v50 * Random_new_ret:NextNumber(u4.ShardSpeed[1], u4.ShardSpeed[2]) + p43.LookVector * Random_new_ret:NextNumber(-u4.ShardOut, u4.ShardOut) + Vector3.new(0, 1, 0) * Random_new_ret:NextNumber(u4.ShardUp[1], u4.ShardUp[2]);
            local v51 = Random_new_ret:NextNumber(-1, 1);
            local v52 = Random_new_ret:NextNumber(-1, 1);
            PrimaryPart.AssemblyAngularVelocity = Vector3.new(v51, v52, Random_new_ret:NextNumber(-1, 1)) * u4.ShardSpin;
            task.delay(u4.ShardRest + Random_new_ret:NextNumber(0, 0.4), function() -- Line: 404
                -- upvalues: u46 (copy), Trail (copy), u4 (ref), TweenService (ref), Debris (ref)
                if not u46.Parent then
                    return;
                end;

                Trail.Enabled = false;
                local TweenInfo_new_ret = TweenInfo.new(u4.ShardShrink, Enum.EasingStyle.Quad, Enum.EasingDirection.In);

                for _, descendant in u46:GetDescendants() do
                    if descendant:IsA("BasePart") then
                        descendant.Anchored = true;
                        TweenService:Create(descendant, TweenInfo_new_ret, {
                            Size = descendant.Size * 0.01
                        }):Play();
                    end;
                end;

                Debris:AddItem(u46, u4.ShardShrink + 0.1);
            end);
        end;
    end;

    local u84 = {
        SpinHead = function(p53) -- Line: 122, Name: spinHead
            -- upvalues: RunService (copy), u4 (copy)
            local Torso = p53:FindFirstChild("Torso");
            local u54;

            if Torso then
                u54 = Torso:FindFirstChild("Neck");
            else
                u54 = Torso;
            end;

            local u55 = p53:FindFirstChildOfClass("Humanoid");

            if u54 and u55 then
                local C0 = u54.C0;
                local u56 = 0;
                local u58 = RunService.RenderStepped:Connect(function(p57) -- Line: 131
                    -- upvalues: Torso (copy), u54 (copy), u55 (copy), u56 (ref), u4 (ref), C0 (copy)
                    local workspace_CurrentCamera = workspace.CurrentCamera;

                    if workspace_CurrentCamera and (workspace_CurrentCamera.CFrame.Position - Torso.Position).Magnitude > 120 then
                        return;
                    end;

                    if u54.Parent ~= Torso or u55.Health <= 0 then
                        return;
                    end;

                    u56 = (u56 + u4.SpinSpeed * p57) % 6.283185307179586;
                    u54.C0 = CFrame.Angles(0, u56, 0) * C0;
                end);

                return function() -- Line: 142
                    -- upvalues: u58 (copy), u54 (copy), C0 (copy)
                    u58:Disconnect();

                    if u54.Parent then
                        u54.C0 = C0;
                    end;
                end;
            end;
        end,

        Ghost = function(p59) -- Line: 204, Name: ghost
            -- upvalues: strip (copy), u4 (copy)
            local u60, v61, v62 = strip(p59);

            local function see(p63) -- Line: 206
                -- upvalues: u60 (copy), u4 (ref)
                if p63.Transparency < 1 then
                    u60(p63, "Transparency", (math.max(p63.Transparency, u4.GhostTransparency)));
                end;
            end;

            for _, v in v61 do
                if v:IsA("BasePart") then
                    if v.Transparency < 1 then
                        u60(v, "Transparency", (math.max(v.Transparency, u4.GhostTransparency)));
                    end;

                    u60(v, "Color", u4.GhostColor);
                    u60(v, "Material", Enum.Material.SmoothPlastic);
                elseif v:IsA("Decal") and v.Transparency < 1 then
                    u60(v, "Transparency", (math.max(v.Transparency, u4.GhostTransparency)));
                end;
            end;

            local v64 = p59:FindFirstChildOfClass("BodyColors");

            if v64 then
                for _, v in { "HeadColor3", "TorsoColor3", "LeftArmColor3", "RightArmColor3", "LeftLegColor3", "RightLegColor3" } do
                    u60(v64, v, u4.GhostColor);
                end;
            end;

            return v62;
        end,

        Rainbow = function(p65) -- Line: 229, Name: rainbow
            -- upvalues: strip (copy), RunService (copy), Players (copy), u4 (copy)
            local HumanoidRootPart = p65:FindFirstChild("HumanoidRootPart");
            local u66, v67, u68 = strip(p65);
            local u69 = {};

            for _, v in v67 do
                if v:IsA("BasePart") and v.Transparency < 1 then
                    u66(v, "Material", Enum.Material.Neon);
                    u66(v, "Color", v.Color);
                    table.insert(u69, v);
                end;
            end;

            local u70 = 0;
            local u71 = 0;
            local u75 = RunService.RenderStepped:Connect(function(p72) -- Line: 241
                -- upvalues: u70 (ref), u71 (ref), Players (ref), u4 (ref), HumanoidRootPart (copy), u69 (copy), u66 (copy)
                u70 = u70 + p72;
                u71 = u71 - p72;

                if u71 > 0 then
                    return;
                end;

                local LocalPlayer = Players.LocalPlayer;
                u71 = 1 / ((LocalPlayer and (LocalPlayer:GetAttribute("S_FastMode") or LocalPlayer:GetAttribute("S_PotatoMode")) and true or false) and u4.RainbowLiteRate or u4.RainbowRate);
                local workspace_CurrentCamera = workspace.CurrentCamera;

                if HumanoidRootPart and workspace_CurrentCamera then
                    if (workspace_CurrentCamera.CFrame.Position - HumanoidRootPart.Position).Magnitude > u4.RainbowRange then
                        return;
                    end;

                    local _, v73 = workspace_CurrentCamera:WorldToViewportPoint(HumanoidRootPart.Position);

                    if not v73 then
                        return;
                    end;
                end;

                local v74 = HumanoidRootPart and HumanoidRootPart.Position.Y or 0;

                for _, v in u69 do
                    if v.Parent then
                        u66(v, "Color", Color3.fromHSV((u70 * u4.RainbowSpeed + (v.Position.Y - v74) * u4.RainbowSpread) % 1, u4.RainbowSaturation, u4.RainbowBrightness));
                    end;
                end;
            end);

            return function() -- Line: 266
                -- upvalues: u75 (copy), u68 (copy)
                u75:Disconnect();
                u68();
            end;
        end,

        Glass = function(p76) -- Line: 421, Name: glass
            -- upvalues: snapshot (copy), u4 (copy), paint (copy), u9 (copy), SoundService (copy), Debris (copy), TweenService (copy)
            local CandyGlass = p76:FindFirstChild("CandyGlass");

            if CandyGlass then
                CandyGlass = CandyGlass:FindFirstChild("GlassPane");
            end;

            if not CandyGlass then
                return;
            end;

            local v77 = snapshot(p76);

            if v77 then
                local v78 = CandyGlass.Position - Vector3.new(0, 1, 0) * u4.GlassPictureRaise;
                local LookVector = CandyGlass.CFrame.LookVector;
                local Y = CandyGlass.Size.Y;
                local math_rad_ret = math.rad(u4.GlassFov / 2);
                local v79 = Y / (math.tan(math_rad_ret) * 2);
                local u80 = { paint(CandyGlass, Enum.NormalId.Back, v77:Clone(), CFrame.lookAt(v78 - LookVector * v79, v78), (LookVector - Vector3.new(0, 0.4, 0)).Unit), (paint(CandyGlass, Enum.NormalId.Front, v77, CFrame.lookAt(v78 + LookVector * v79, v78), (-LookVector - Vector3.new(0, 0.4, 0)).Unit)) };
                local GlassSound = u4.GlassSound;
                local u81 = u9[GlassSound];

                if not u81 then
                    u81 = Instance.new("Sound");
                    u81.SoundId = "rbxassetid://" .. GlassSound;
                    u81.Parent = SoundService;
                end;

                local Sound = Instance.new("Sound");
                Sound.SoundId = "rbxassetid://" .. GlassSound;
                Sound.Parent = SoundService;
                u9[GlassSound] = Sound;
                u81.Volume = u4.GlassSoundVolume;
                u81.RollOffMaxDistance = 85;
                u81.SoundGroup = SoundService:FindFirstChild("Sounds");
                u81.Parent = p76:FindFirstChild("HumanoidRootPart") or CandyGlass;
                u81.TimePosition = u4.GlassSoundSkip;
                u81:Play();
                u81.Ended:Once(function() -- Line: 447
                    -- upvalues: u81 (copy)
                    u81:Destroy();
                end);
                local Attachment = Instance.new("Attachment");
                Attachment.WorldPosition = CandyGlass.Position;
                Attachment.Parent = workspace.Terrain;
                local GlassBreakSound = u4.GlassBreakSound;
                local u82 = u9[GlassBreakSound];

                if not u82 then
                    u82 = Instance.new("Sound");
                    u82.SoundId = "rbxassetid://" .. GlassBreakSound;
                    u82.Parent = SoundService;
                end;

                local Sound2 = Instance.new("Sound");
                Sound2.SoundId = "rbxassetid://" .. GlassBreakSound;
                Sound2.Parent = SoundService;
                u9[GlassBreakSound] = Sound2;
                u82.Volume = u4.GlassSoundVolume;
                u82.RollOffMaxDistance = 85;
                u82.SoundGroup = SoundService:FindFirstChild("Sounds");
                u82.Parent = Attachment;

                return function() -- Line: 460
                    -- upvalues: CandyGlass (copy), Attachment (copy), u82 (copy), u4 (ref), Debris (ref), u80 (copy), u81 (copy), TweenService (ref)
                    if CandyGlass.Parent then
                        Attachment.WorldPosition = CandyGlass.Position;
                    end;

                    u82.TimePosition = u4.GlassBreakSkip;
                    u82:Play();
                    Debris:AddItem(Attachment, 3);

                    for _, v in u80 do
                        v:Destroy();
                    end;

                    if u81.Parent then
                        local v83 = TweenService:Create(u81, TweenInfo.new(0.3), {
                            Volume = 0
                        });
                        v83.Completed:Once(function() -- Line: 472
                            -- upvalues: u81 (ref)
                            u81:Destroy();
                        end);
                        v83:Play();
                    end;
                end;
            end;
        end
    };
    local u85 = setmetatable({}, {
        __mode = "k"
    });
    local u86 = false;

    local function watch() -- Line: 489
        -- upvalues: u86 (ref), RunService (copy), u4 (copy), u9 (copy), SoundService (copy), u2 (copy), CloneGlow (copy), u3 (copy), u85 (copy), u84 (copy), shatter (copy)
        if u86 or not RunService:IsClient() then
            return;
        end;

        u86 = true;

        for _, v in { u4.GlassSound, u4.GlassBreakSound } do
            local v87 = u9[v];

            if not v87 then
                v87 = Instance.new("Sound");
                v87.SoundId = "rbxassetid://" .. v;
                v87.Parent = SoundService;
            end;

            u9[v] = v87;
        end;

        task.spawn(function() -- Line: 497
            -- upvalues: u2 (ref), CloneGlow (ref), u4 (ref), u3 (ref)
            local u88 = { u2, CloneGlow };
            local v89 = { u4.GlassSound, u4.GlassBreakSound };

            for _, v in u3 do
                table.insert(v89, v.Sound);
            end;

            for _, v in v89 do
                local Sound = Instance.new("Sound");
                Sound.SoundId = "rbxassetid://" .. v;
                table.insert(u88, Sound);
            end;

            pcall(function() -- Line: 508
                -- upvalues: u88 (copy)
                game:GetService("ContentProvider"):PreloadAsync(u88);
            end);
        end);

        local function watchChar(u90) -- Line: 512
            -- upvalues: u85 (ref), u84 (ref), shatter (ref)
            if u85[u90] or not u90:IsA("Model") then
                return;
            end;

            local u91 = {};
            u85[u90] = u91;

            local function refresh(p92) -- Line: 518
                -- upvalues: u90 (copy), u91 (copy), u84 (ref)
                local v93 = u90:GetAttribute("Candy" .. p92) and u90:IsDescendantOf(workspace);

                if v93 and not u91[p92] then
                    u91[p92] = u84[p92](u90) or function() -- Line: 521
                    end;

                    return;
                end;

                if not v93 and u91[p92] then
                    local v94 = u91[p92];
                    u91[p92] = nil;
                    v94();
                end;
            end;

            for i in u84 do
                u90:GetAttributeChangedSignal("Candy" .. i):Connect(function() -- Line: 529
                    -- upvalues: refresh (copy), i (copy)
                    refresh(i);
                end);
                refresh(i);
            end;

            u90.AncestryChanged:Connect(function() -- Line: 534
                -- upvalues: u84 (ref), refresh (copy)
                for i in u84 do
                    refresh(i);
                end;
            end);
            u90:GetAttributeChangedSignal("CandyGlassBreak"):Connect(function() -- Line: 539
                -- upvalues: u90 (copy), shatter (ref)
                local Attribute = u90:GetAttribute("CandyGlassBreak");

                if typeof(Attribute) == "CFrame" then
                    shatter(Attribute);
                end;
            end);
            local u95 = {};

            local function holding() -- Line: 546
                -- upvalues: u90 (copy)
                return u90:GetAttribute("CandyGlass") or (u90:GetAttribute("CandyEpicHead") or u90:GetAttribute("CandySkeletonCandy"));
            end;

            local function release() -- Line: 549
                -- upvalues: u95 (copy)
                for i, v in u95 do
                    v.con:Disconnect();

                    if i.Parent and i.LocalTransparencyModifier == 1 then
                        i.LocalTransparencyModifier = v.prev;
                    end;
                end;

                table.clear(u95);
            end;

            local function hold() -- Line: 558
                -- upvalues: u90 (copy), release (copy), u95 (copy)
                if u90:GetAttribute("CandyGlass") or (u90:GetAttribute("CandyEpicHead") or u90:GetAttribute("CandySkeletonCandy")) then
                    for _, descendant in u90:GetDescendants() do
                        if not u95[descendant] and (descendant:IsA("BasePart") or descendant:IsA("Decal")) and descendant:GetAttribute("HiddenTransparency") ~= nil then
                            local u96 = {
                                prev = descendant.LocalTransparencyModifier
                            };
                            u96.con = descendant:GetPropertyChangedSignal("LocalTransparencyModifier"):Connect(function() -- Line: 566
                                -- upvalues: u95 (ref), descendant (copy), u96 (copy)
                                if u95[descendant] == u96 and descendant.LocalTransparencyModifier < 1 then
                                    descendant.LocalTransparencyModifier = 1;
                                end;
                            end);
                            u95[descendant] = u96;
                            descendant.LocalTransparencyModifier = 1;
                        end;
                    end;

                    return;
                end;

                release();
            end;

            for _, v in { "CandyGlass", "CandyEpicHead", "CandySkeletonCandy" } do
                u90:GetAttributeChangedSignal(v):Connect(function() -- Line: 577
                    -- upvalues: hold (copy)
                    hold();
                    task.delay(0.25, hold);
                end);
            end;

            hold();
        end;

        local Live = workspace:WaitForChild("Live");
        Live.ChildAdded:Connect(watchChar);

        for _, child in Live:GetChildren() do
            watchChar(child);
        end;
    end;

    local u97 = setmetatable({}, {
        __mode = "k"
    });

    return {
        CanRotate = true,
        Watch = watch,

        StartupFunction = function(p98) -- Line: 596, Name: StartupFunction
            -- upvalues: u97 (copy), watch (copy), u3 (copy), u4 (copy), SoundService (copy), CloneGlow (copy), Debris (copy), Players (copy), screenFlash (copy), TweenService (copy)
            local Char = p98.Char;
            local Bind = p98.Bind;
            local RealAnim = p98.RealAnim;
            local u99;

            if Char then
                u99 = Char:FindFirstChild("HumanoidRootPart");
            else
                u99 = Char;
            end;

            local v100;

            if Char then
                v100 = Char:FindFirstChildOfClass("Humanoid");
            else
                v100 = Char;
            end;

            if not (u99 and (v100 and (Bind and (Bind:IsDescendantOf(game) and not u97[Bind])))) then
                return;
            end;

            u97[Bind] = true;
            watch();
            local v101 = RealAnim and RealAnim.Animation and tonumber(string.match(RealAnim.Animation.AnimationId, "%d+"));
            local v102 = u3[v101];
            local u103;

            if v102 then
                u103 = Instance.new("Sound");
                u103.Name = "CandySound";
                u103.SoundId = "rbxassetid://" .. v102.Sound;
                u103.Volume = u4.SoundVolume;
                u103.RollOffMaxDistance = 85;
                u103.SoundGroup = SoundService:FindFirstChild("Sounds");
                u103.Parent = u99;

                if RealAnim.TimePosition > 0.05 then
                    u103.TimePosition = RealAnim.TimePosition;
                end;

                u103:Play();
                u103.Ended:Once(function() -- Line: 621
                    -- upvalues: u103 (ref)
                    u103:Destroy();
                end);
            else
                u103 = nil;
            end;

            local u106 = Bind:GetAttributeChangedSignal("Eats"):Connect(function() -- Line: 626
                -- upvalues: u99 (copy), Bind (copy), CloneGlow (ref), Debris (ref), Char (copy), Players (ref), screenFlash (ref)
                local v104 = Bind:GetAttribute("EatColor") or Color3.new(1, 1, 1);
                local v105 = CloneGlow:Clone();
                v105.Color = ColorSequence.new(v104);
                v105.Parent = u99;
                v105:Emit(5);
                Debris:AddItem(v105, v105.Lifetime.Max + 1);

                if Char == Players.LocalPlayer.Character then
                    screenFlash();
                end;
            end);
            local u107 = nil;
            u107 = Bind.AncestryChanged:Connect(function() -- Line: 633
                -- upvalues: Bind (copy), u106 (copy), u107 (ref), u103 (ref), TweenService (ref), u4 (ref)
                if Bind:IsDescendantOf(game) then
                    return;
                end;

                u106:Disconnect();
                u107:Disconnect();

                if u103 and (u103.Parent and (u103.IsPlaying and u103.TimeLength - u103.TimePosition > 0.5)) then
                    local v108 = TweenService:Create(u103, TweenInfo.new(u4.SoundFadeOut), {
                        Volume = 0
                    });
                    v108.Completed:Once(function() -- Line: 641
                        -- upvalues: u103 (ref)
                        u103:Destroy();
                    end);
                    v108:Play();
                end;
            end);
        end
    };
end;