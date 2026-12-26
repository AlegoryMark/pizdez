-- ModuleScript: SpartanWarrior
-- Path: ReplicatedStorage/Resources/SpartanWarrior

-- Decompiled with Potassium's decompiler.

local ContentProvider = game:GetService("ContentProvider");
local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
CFrame.new(0, -2.9, 0);
local Color3_fromRGB_ret = Color3.fromRGB(157, 255, 252);
Color3.fromRGB(161, 222, 255);
Color3.fromRGB(146, 240, 255);
Color3.fromRGB(255, 95, 32);
Color3.fromRGB(62, 63, 70);
Color3.fromRGB(255, 73, 41);
local u1 = {
    ["80086208836441"] = true,
    ["117869062503783"] = true,
    ["127001266634941"] = true,
    ["77539142565741"] = true,
    ["85403020583447"] = true,
    ["15740276373"] = true,
    ["104366780293196"] = true
};
local u2 = {
    ["Rampage Fury"] = 134496304667555,
    ["Mist of Hell"] = 91948724012963,
    ["Mist Grab"] = 72082399006387,
    ["Mist Victim"] = 132970474311730,
    ["Ivaldi\'s Anvil"] = 79698616711549,
    Retribution = 115600392315671,
    ["Titans Rage"] = 80346102677395,
    ["Huldra Charge"] = 120515783869145
};
local u3 = {
    ["Rampage Fury"] = {
        Cast = { 112708898039087, 3.9 },
        Hit = { { 102255818331743, 3 }, { 74242586654154, 3 }, { 96524270279840, 3 }, { 82699769897906, 3 } },
        Floor = { { 80860842541073, 3 }, { 76707644063590, 3 }, { 86300746162792, 3 }, { 96465167314075, 3 }, { 112336971279452, 3 } }
    },
    ["Mist of Hell"] = {
        Cast = { 107026819774658, 5 },
        CastVoice = { 91774065814312, 5.5 },
        Crater = { 73459076938487, 7 },
        Grab = { 92996822316942, 5 },
        GrabVoice = { 123688035205337, 5.5 },
        GrabCrater = { 107036482739432, 7 }
    },
    ["Ivaldi\'s Anvil"] = {
        Cast = { 93343403091658, 5 },
        Crater = { 73459076938487, 7 }
    },
    Retribution = {
        Cast = { 93352134519517, 3.9 },
        Hit = { { 78310585441889, 3 }, { 83656599127606, 3 }, { 126787956305352, 3 }, { 87082515597961, 3 } }
    },
    ["Titans Rage"] = {
        Cast = { 86406665710344, 3.9, 0.11 },
        Hit = { { 98400403878184, 3.2 }, { 121127685076433, 3.2 }, { 134370078918181, 3.2 }, { 125338648906948, 3.2 }, { 94463778743488, 3.2 }, { 115571563173007, 3.2 } },
        Slam = { 136624133108336, 4.9 }
    },
    ["Huldra Charge"] = {
        Impact = { { 133133661566701, 3.5 }, { 115730551030611, 3.5 } }
    }
};
local u4 = { 9117970193, 9117969584, 9117969687, 9117969892 };
local v5 = {};
local LocalPlayer = Players.LocalPlayer;
local Kit = script:WaitForChild("Kit");
local Random_new_ret = Random.new();
local u6 = {};
local u7 = {};
local u8 = nil;

local function dropRocks(p9) -- Line: 78
    -- upvalues: RunService (copy), u1 (copy)
    if not RunService:IsClient() then
        return;
    end;

    for _, descendant in ipairs(p9:GetDescendants()) do
        local v10 = descendant:IsA("ParticleEmitter") and descendant.Texture:match("(%d+)%s*$");

        if v10 and u1[v10] then
            descendant:Destroy();
        end;
    end;
end;

dropRocks(Kit);

local function cf(...) -- Line: 92
    return CFrame.new(...);
end;

local function mapRay(p11, p12) -- Line: 117
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterDescendantsInstances = { workspace.Live, workspace.Thrown };
    RaycastParams_new_ret.RespectCanCollide = true;

    return workspace:Raycast(p11, p12, RaycastParams_new_ret);
end;

local function groundColour(p13) -- Line: 124
    if p13 then
        if p13.Material == Enum.Material.Grass then
            return ColorSequence.new(Color3.fromRGB(136, 120, 98));
        end;

        if p13.Material == Enum.Material.Fabric then
            return ColorSequence.new(Color3.fromRGB(95, 78, 67));
        end;

        return ColorSequence.new(p13.Instance:GetAttribute("CraterColor") or p13.Instance.Color);
    end;
end;

local function reduced() -- Line: 140
    -- upvalues: LocalPlayer (copy)
    return LocalPlayer:GetAttribute("S_FastMode") or LocalPlayer:GetAttribute("S_PotatoMode");
end;

local function emitOne(u14, u15, u16, p17) -- Line: 144
    task.delay(p17 or 0, function() -- Line: 145
        -- upvalues: u14 (copy), u15 (copy), u16 (copy)
        if not u14.Parent then
            return;
        end;

        if u15 and u14:IsA("ParticleEmitter") then
            u14:Emit(u15);
        end;

        if u16 and u16 > 0 then
            u14.Enabled = true;
            task.delay(u16, function() -- Line: 154
                -- upvalues: u14 (ref)
                u14.Enabled = false;
            end);
        end;
    end);
end;

local function emit(p18, p19) -- Line: 161
    for _, descendant in ipairs(p18:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") or descendant:IsA("Beam") then
            local v20;

            if descendant:HasTag("MatchGround") then
                v20 = not p19;

                if p19 then
                    descendant.Color = p19;
                end;
            else
                v20 = false;
            end;

            if not v20 then
                local Attribute = descendant:GetAttribute("EmitCount");
                local Attribute2 = descendant:GetAttribute("EmitDuration");
                local Attribute3 = descendant:GetAttribute("EmitDelay");
                task.delay(Attribute3 or 0, function() -- Line: 145
                    -- upvalues: descendant (copy), Attribute (copy), Attribute2 (copy)
                    if not descendant.Parent then
                        return;
                    end;

                    if Attribute and descendant:IsA("ParticleEmitter") then
                        descendant:Emit(Attribute);
                    end;

                    if Attribute2 and Attribute2 > 0 then
                        descendant.Enabled = true;
                        task.delay(Attribute2, function() -- Line: 154
                            -- upvalues: descendant (ref)
                            descendant.Enabled = false;
                        end);
                    end;
                end);
            end;
        end;
    end;
end;

local function switch(p21, p22, ...) -- Line: 178
    for _, descendant in ipairs(p21:GetDescendants()) do
        local v23 = descendant;

        for _, v in ipairs({ ... }) do
            if v23:IsA(v) then
                v23.Enabled = p22;
            end;
        end;
    end;
end;

local function letGo(u24, p25) -- Line: 212
    -- upvalues: switch (copy)
    for _, descendant in ipairs(u24:GetDescendants()) do
        if descendant:IsA("JointInstance") then
            descendant:Destroy();
        end;
    end;

    u24.Anchored = true;
    switch(u24, false, "ParticleEmitter", "Trail");
    task.delay(p25, function() -- Line: 103
        -- upvalues: u24 (copy)
        u24:Destroy();
    end);
end;

local function sound(p26, p27, p28, p29) -- Line: 223
    -- upvalues: u3 (copy), Random_new_ret (copy), u4 (copy)
    local v30 = u3[p26][p27];

    if type(v30[1]) == "table" then
        v30 = v30[Random_new_ret:NextInteger(1, #v30)];
    end;

    local v31 = v30[1];
    local v32 = v30[2];

    if v31 == 0 then
        if p27 ~= "Hit" then
            return;
        end;

        v31 = u4[Random_new_ret:NextInteger(1, #u4)];
        v32 = 1;
    end;

    local v33 = {
        SoundId = "rbxassetid://" .. v31,
        Volume = v32,
        TimePosition = v30[3] or 0
    };

    if p29 then
        v33.Parent = game:GetService("SoundService");
        v33.Volume = v32 * 0.5;
    elseif typeof(p28) == "Instance" then
        v33.Parent = p28;
    else
        v33.CFrame = typeof(p28) == "CFrame" and p28 and p28 or CFrame.new(p28);
    end;

    local shared_sfx_ret = shared.sfx(v33);
    shared_sfx_ret:Play();

    return shared_sfx_ret;
end;

local function shake(p34, p35, p36, p37) -- Line: 253
    -- upvalues: LocalPlayer (copy)
    if not shared.addshake then
        return;
    end;

    if p34.char == LocalPlayer.Character then
        shared.addshake(p35);

        return;
    end;

    local v38 = LocalPlayer.Character and LocalPlayer.Character.PrimaryPart;

    if v38 and (v38.Position - p36).Magnitude <= p37 then
        shared.addshake(p35 * 0.6);
    end;
end;

local function screenEffect(p39, p40) -- Line: 282
    -- upvalues: LocalPlayer (copy), Kit (copy), emit (copy), RunService (copy)
    if p39.char ~= LocalPlayer.Character then
        return;
    end;

    local u41 = Kit.Screen[p40]:Clone();
    u41.Parent = workspace.Terrain;
    local Attribute = u41:GetAttribute("Offset");
    u41.WorldCFrame = workspace.CurrentCamera.CFrame * Attribute;
    emit(u41);
    local u42 = RunService.PreRender:Connect(function() -- Line: 289, Name: follow
        -- upvalues: u41 (copy), Attribute (copy)
        u41.WorldCFrame = workspace.CurrentCamera.CFrame * Attribute;
    end);
    task.delay(1, function() -- Line: 295
        -- upvalues: u42 (copy), u41 (copy)
        u42:Disconnect();
        u41:Destroy();
    end);
end;

local function highlight(p43, p44, p45, p46, p47) -- Line: 311
    -- upvalues: TweenService (copy)
    local Highlight = Instance.new("Highlight");
    Highlight.Adornee = p43;
    Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
    Highlight.FillColor = p45;
    Highlight.OutlineColor = p46 or p45;
    Highlight.FillTransparency = p47 or 0.35;
    Highlight.OutlineTransparency = p47 or 0.35;
    Highlight.Parent = p43;
    TweenService:Create(Highlight, TweenInfo.new(p44, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        FillTransparency = 1,
        OutlineTransparency = 1
    }):Play();
    task.delay(p44, function() -- Line: 103
        -- upvalues: Highlight (copy)
        Highlight:Destroy();
    end);
end;

local function rocks(p48, p49, p50, p51, p52, p53) -- Line: 324
    -- upvalues: mapRay (copy), u8 (ref), Random_new_ret (copy), Color3_fromRGB_ret (copy)
    local v54 = mapRay(p48.Position + Vector3.new(0, 0.5, 0), Vector3.new(0, -20, 0));

    if not (v54 and u8) then
        return;
    end;

    local v55 = u8.grounddebris({
        nosound = true,
        silenttiles = true,
        nodebris = true,
        ground = v54.Instance,
        cframe = CFrame.new(v54.Position),
        normal = v54.Normal,
        amount = p49,
        sizemult = p51,
        new = { p50 - 0.25, p50 + 0.25 },
        add = {
            sounds = true
        },
        notiles = not p53,
        Seed = Random_new_ret:NextInteger(1, 2000000000)
    });

    if p52 and v55 then
        for _, v in ipairs(v55) do
            if Random_new_ret:NextInteger(1, 3) == 1 and v.Transparency < 1 then
                v.Material = Enum.Material.Ice;
                v.Color = Color3_fromRGB_ret;
                v.Transparency = 0.55;
            end;
        end;
    end;
end;

local function flyingRocks(p56, p57, p58, p59, p60, p61, p62, p63, p64) -- Line: 354
    -- upvalues: mapRay (copy), groundColour (copy), LocalPlayer (copy), Random_new_ret (copy), Color3_fromRGB_ret (copy), TweenService (copy)
    local v65 = mapRay(p56.Position + Vector3.new(0, 6, 0), Vector3.new(0, -26, 0));

    if not v65 then
        return;
    end;

    local Value = groundColour(v65).Keypoints[1].Value;

    if LocalPlayer:GetAttribute("S_FastMode") or LocalPlayer:GetAttribute("S_PotatoMode") then
        p57 = math.ceil(p57 / 2);
    end;

    for i = 1, p57 do
        local Part = Instance.new("Part");
        local v66 = Random_new_ret:NextNumber(p58, p59);
        local v67 = Random_new_ret:NextNumber(p58, p59);
        Part.Size = Vector3.new(v66, v67, Random_new_ret:NextNumber(p58, p59));
        Part.CFrame = CFrame.new(v65.Position + Vector3.new(0, Part.Size.Y / 2 + 0.2, 0)) * CFrame.Angles(Random_new_ret:NextNumber(-3, 3), Random_new_ret:NextNumber(-3, 3), Random_new_ret:NextNumber(-3, 3));
        Part.Material = v65.Material == Enum.Material.Grass and Enum.Material.Slate or (v65.Instance:IsA("BasePart") and v65.Instance ~= workspace.Terrain and v65.Material or Enum.Material.Slate);
        Part.Color = Value;
        Part.CollisionGroup = "nocol";
        Part.CanQuery = false;
        Part.CanTouch = false;

        if p64 == "all" or p64 and Random_new_ret:NextInteger(1, 3) > 1 then
            Part.Material = Enum.Material.Ice;
            Part.Color = Color3_fromRGB_ret;
            Part.Transparency = p64 == "all" and 0.35 or 0.55;
        end;

        Part.Parent = workspace.Thrown;
        local math_rad_ret = math.rad(p62 / 2);
        Part.AssemblyLinearVelocity = CFrame.Angles(Random_new_ret:NextNumber(-math_rad_ret, math_rad_ret), 0, Random_new_ret:NextNumber(-math_rad_ret, math_rad_ret)).UpVector * Random_new_ret:NextNumber(p60, p61);
        local v68 = Random_new_ret:NextNumber(-5, 5);
        local v69 = Random_new_ret:NextNumber(-5, 5);
        Part.AssemblyAngularVelocity = Vector3.new(v68, v69, Random_new_ret:NextNumber(-5, 5));
        task.delay(p63 + Random_new_ret:NextNumber(-1, 1), function() -- Line: 382
            -- upvalues: Part (copy), TweenService (ref)
            local v70 = {
                Transparency = 1,
                Size = Part.Size / 2
            };
            TweenService:Create(Part, TweenInfo.new(0.75, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), v70):Play();
            local u71 = Part;
            task.delay(0.75, function() -- Line: 103
                -- upvalues: u71 (copy)
                u71:Destroy();
            end);
        end);
        local _ = i;
    end;
end;

local function sweep(p72, p73, p74, p75, p76, p77, p78, p79, p80) -- Line: 389
    -- upvalues: TweenService (copy)
    local u81 = p72:Clone();
    u81:PivotTo(p73);
    u81.Parent = workspace.Thrown;
    local Start = u81.Start;
    local v82 = {
        Transparency = 1,
        Size = p74,
        CFrame = u81.End.CFrame
    };
    TweenService:Create(Start, TweenInfo.new(p75, Enum.EasingStyle[p76], Enum.EasingDirection.Out), v82):Play();

    if p78 then
        TweenService:Create(Start.Mesh, TweenInfo.new(p75, Enum.EasingStyle[p79], Enum.EasingDirection.Out), {
            Scale = p78
        }):Play();
        TweenService:Create(Start.Decal, TweenInfo.new(p75, Enum.EasingStyle[p80 or p76], Enum.EasingDirection.Out), {
            Transparency = 1
        }):Play();
    end;

    task.delay(p77 or p75, function() -- Line: 103
        -- upvalues: u81 (copy)
        u81:Destroy();
    end);
end;

local function meshBurst(p83, u84) -- Line: 423
    -- upvalues: Random_new_ret (copy), TweenService (copy), RunService (copy)
    for _, child in ipairs(p83:GetChildren()) do
        local function attribute(p85) -- Line: 425
            -- upvalues: child (copy)
            return child:GetAttribute(p85);
        end;

        local function info(p86, p87) -- Line: 428
            -- upvalues: child (copy)
            return TweenInfo.new(p87, Enum.EasingStyle[child:GetAttribute(p86 .. "EasingStyle") or "Linear"], Enum.EasingDirection[child:GetAttribute(p86 .. "EasingDirection") or "Out"]);
        end;

        task.delay(child:GetAttribute("EmitDelay") or 0, function() -- Line: 431
            -- upvalues: child (copy), Random_new_ret (ref), u84 (copy), TweenService (ref), RunService (ref)
            local v88 = child.Start.CFrame:ToObjectSpace(child.End.CFrame);

            for i = 1, child:GetAttribute("EmitCount") or 1 do
                local Attribute = child:GetAttribute("Lifetime");
                local v89 = typeof(Attribute) ~= "NumberRange" and (Attribute or 0) or Random_new_ret:NextNumber(Attribute.Min, Attribute.Max);
                local math_max_ret = math.max(v89, 0.05);
                local u90 = child.Start:Clone();
                local v91 = u84 * CFrame.new(child:GetAttribute("Offset") or Vector3.new(0, 0, 0));
                local CFrame_Angles = CFrame.Angles;
                local Attribute2 = child:GetAttribute("RotationX");
                local v92 = typeof(Attribute2) ~= "NumberRange" and (Attribute2 or 0) or Random_new_ret:NextNumber(Attribute2.Min, Attribute2.Max);
                local math_rad_ret = math.rad(v92);
                local Attribute3 = child:GetAttribute("RotationY");
                local v93 = typeof(Attribute3) ~= "NumberRange" and (Attribute3 or 0) or Random_new_ret:NextNumber(Attribute3.Min, Attribute3.Max);
                local math_rad_ret2 = math.rad(v93);
                local Attribute4 = child:GetAttribute("RotationZ");
                local v94 = typeof(Attribute4) ~= "NumberRange" and (Attribute4 or 0) or Random_new_ret:NextNumber(Attribute4.Min, Attribute4.Max);
                u90.CFrame = v91 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v94)));
                u90.Anchored = true;
                u90.CastShadow = false;
                local v95 = u90:FindFirstChildOfClass("SpecialMesh");
                local u96 = u90:FindFirstChildOfClass("Decal");
                local v97 = {};

                if v95 or child:GetAttribute("Movement") then
                    v97.CFrame = u90.CFrame * v88;
                end;

                if v95 then
                    TweenService:Create(v95, TweenInfo.new(math_max_ret, Enum.EasingStyle[child:GetAttribute("EasingStyle") or "Linear"], Enum.EasingDirection[child:GetAttribute("EasingDirection") or "Out"]), {
                        Scale = child.End:FindFirstChildOfClass("SpecialMesh").Scale
                    }):Play();

                    if u96 then
                        local v98 = child.End:FindFirstChildOfClass("Decal");
                        u96.Transparency = child:GetAttribute("StartTransparency") or 0;
                        TweenService:Create(u96, TweenInfo.new(math_max_ret, Enum.EasingStyle[child:GetAttribute("TransparencyEasingStyle") or "Linear"], Enum.EasingDirection[child:GetAttribute("TransparencyEasingDirection") or "Out"]), {
                            Transparency = child:GetAttribute("Transparency") or 1,
                            Color3 = v98 and v98.Color3 or u96.Color3
                        }):Play();
                    end;
                else
                    u90.Transparency = child:GetAttribute("StartTransparency") or 0;
                    v97.Transparency = child:GetAttribute("Transparency") or 1;
                    v97.Size = child.End.Size;
                    v97.Color = child.End.Color;
                end;

                u90.Parent = workspace.Thrown;
                TweenService:Create(u90, TweenInfo.new(math_max_ret, Enum.EasingStyle[child:GetAttribute("EasingStyle") or "Linear"], Enum.EasingDirection[child:GetAttribute("EasingDirection") or "Out"]), v97):Play();
                local Flipbook = child:FindFirstChild("Flipbook", true);

                if Flipbook and u96 then
                    local u99 = require(Flipbook);
                    local os_clock_ret = os.clock();
                    local u100 = nil;
                    u100 = RunService.PreRender:Connect(function() -- Line: 413
                        -- upvalues: os_clock_ret (copy), math_max_ret (copy), u96 (copy), u100 (ref), u99 (copy)
                        local v101 = (os.clock() - os_clock_ret) / math_max_ret;

                        if v101 >= 1 or not u96:IsDescendantOf(workspace) then
                            u100:Disconnect();

                            return;
                        end;

                        u96.Texture = u99[math.round(1 + (#u99 - 1) * v101)];
                    end);
                end;

                task.delay(math_max_ret, function() -- Line: 103
                    -- upvalues: u90 (copy)
                    u90:Destroy();
                end);
                local _ = i;
            end;
        end);
    end;
end;

local function dash(u102, u103, u104) -- Line: 469
    -- upvalues: LocalPlayer (copy), RunService (copy)
    if u102.char ~= LocalPlayer.Character then
        return;
    end;

    if u102.stopDash then
        u102.stopDash();
    end;

    local root = u102.root;
    local BodyVelocity = Instance.new("BodyVelocity");
    BodyVelocity.Name = "SpartanDash";
    BodyVelocity.MaxForce = Vector3.new(150000, 0, 150000);
    local v105 = root.CFrame.LookVector * Vector3.new(1, 0, 1);
    BodyVelocity.Velocity = (v105.Magnitude > 0.01 and v105.Unit or Vector3.new(0, 0, 1)) * u103(0);
    BodyVelocity.Parent = root;
    local u106 = 0;
    local u107 = nil;

    local function stop() -- Line: 484
        -- upvalues: u107 (ref), BodyVelocity (copy), u102 (copy), stop (copy)
        u107:Disconnect();
        BodyVelocity:Destroy();

        if u102.stopDash == stop then
            u102.stopDash = nil;
        end;
    end;

    u102.stopDash = stop;
    u107 = RunService.PreSimulation:Connect(function(p108) -- Line: 492
        -- upvalues: u106 (ref), u104 (copy), u102 (copy), root (copy), u107 (ref), BodyVelocity (copy), stop (copy), u103 (copy)
        u106 = u106 + p108;

        if u104 <= u106 or not (u102.alive and (u102.bind.Parent and root.Parent)) then
            u107:Disconnect();
            BodyVelocity:Destroy();

            if u102.stopDash == stop then
                u102.stopDash = nil;
            end;

            return;
        end;

        local v109 = root.CFrame.LookVector * Vector3.new(1, 0, 1);
        BodyVelocity.Velocity = (v109.Magnitude > 0.01 and v109.Unit or Vector3.new(0, 0, 1)) * u103(u106);
    end);
end;

local function wearBlades(p110) -- Line: 502
    -- upvalues: Kit (copy), cf (copy)
    local char = p110.char;
    local v111 = {
        joints = Instance.new("Folder"),
        motors = {}
    };
    v111.joints.Name = "SpartanChains";

    for _, v in ipairs({ "Right", "Left" }) do
        local v112 = char:FindFirstChild(v .. " Arm");

        if v112 then
            local v113 = Kit.Weapons["Blades" .. v]:Clone();
            local v114 = v .. "-Chain.001";
            local v115 = v;

            for _, descendant in ipairs(v113:GetDescendants()) do
                if descendant:IsA("Motor6D") then
                    descendant.Parent = v111.joints;
                end;
            end;

            local Motor6D = Instance.new("Motor6D");
            Motor6D.Name = v114;
            Motor6D.C0 = cf(0, -1, 0);
            Motor6D.Part0 = v112;
            Motor6D.Part1 = v113[v114];
            v113:PivotTo(v112.CFrame);
            v113.Parent = workspace.Thrown;
            Motor6D.Parent = v112;
            table.insert(v111.motors, Motor6D);
            v111[v115] = v113;
            v111[v115 .. "Blade"] = v113[v115 .. "-Blade"];
            v111[v115 .. "Letter"] = string.sub(v115, 1, 1);
        end;
    end;

    v111.joints.Parent = char;
    p110.blades = v111;
end;

local function eachBlade(p116, p117) -- Line: 535
    local blades = p116.blades;

    if not blades then
        return;
    end;

    for _, v in ipairs({ "Right", "Left" }) do
        if blades[v] then
            p117(blades[v], blades[v .. "Blade"], blades[v .. "Letter"] .. "_B_", v);
        end;
    end;
end;

local function dropBlades(p118, p119) -- Line: 547
    -- upvalues: TweenService (copy)
    local blades = p118.blades;

    if not blades then
        return;
    end;

    p118.blades = nil;

    for _, v in ipairs({ "Right", "Left" }) do
        local u120 = blades[v];

        if u120 then
            local v121 = v;

            for _, descendant in ipairs(u120:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    if v121 == "Right" and not p119 then
                        TweenService:Create(descendant, TweenInfo.new(0.09, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                            Transparency = 1
                        }):Play();
                    else
                        descendant.Transparency = 1;
                    end;
                elseif descendant:IsA("PointLight") then
                    TweenService:Create(descendant, TweenInfo.new(0.35, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                        Brightness = 0
                    }):Play();
                elseif descendant:IsA("ParticleEmitter") or (descendant:IsA("Trail") or descendant:IsA("Beam")) then
                    descendant.Enabled = false;
                end;
            end;

            task.delay(p119 and 0.05 or 3, function() -- Line: 103
                -- upvalues: u120 (copy)
                u120:Destroy();
            end);
        end;
    end;

    local function clear() -- Line: 572
        -- upvalues: blades (copy)
        blades.joints:Destroy();

        for _, v in ipairs(blades.motors) do
            v:Destroy();
        end;
    end;

    if not p119 then
        task.delay(3, clear);

        return;
    end;

    blades.joints:Destroy();

    for _, v in ipairs(blades.motors) do
        v:Destroy();
    end;
end;

local function wearAxe(p122) -- Line: 585
    -- upvalues: Kit (copy), cf (copy)
    local v123 = p122.char:FindFirstChild("Right Arm");

    if not v123 then
        return;
    end;

    local v124 = Kit.Weapons.Axe:Clone();
    local Motor6D = Instance.new("Motor6D");
    Motor6D.Name = "Axe_high";
    Motor6D.C0 = cf(0, -0.901300669, -0.0499964803, -1, 0, 0, 0, 1.62920657e-7, -1, 0, -1, -1.62920657e-7);
    Motor6D.C1 = cf(0, -0.699999928, -0.100000024);
    Motor6D.Part0 = v123;
    Motor6D.Part1 = v124.Axe_high;
    v124:PivotTo(v123.CFrame);
    v124.Parent = workspace.Thrown;
    Motor6D.Parent = v123;
    p122.axe = v124;
    p122.axeMotor = Motor6D;
end;

local function axeAura(p125, p126, p127) -- Line: 603
    -- upvalues: emit (copy)
    if not p125.axe then
        return;
    end;

    local AuraEmit = p125.axe.Axe_high:FindFirstChild("AuraEmit", true);

    if p126 and not p127 then
        emit(AuraEmit);
    end;

    for _, descendant in ipairs(p125.axe:GetDescendants()) do
        if (descendant:IsA("Trail") or descendant:IsA("ParticleEmitter") and not p127) and not (p126 and descendant:IsDescendantOf(AuraEmit)) then
            descendant.Enabled = p126;
        end;
    end;
end;

local function dropAxe(p128) -- Line: 618
    -- upvalues: axeAura (copy), TweenService (copy)
    local axe = p128.axe;
    local axeMotor = p128.axeMotor;

    if not axe then
        return;
    end;

    axeAura(p128, false);
    p128.axe = nil;
    TweenService:Create(axe.Axe_high, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        Transparency = 1
    }):Play();
    task.delay(3, function() -- Line: 103
        -- upvalues: axe (copy)
        axe:Destroy();
    end);
    task.delay(3, function() -- Line: 103
        -- upvalues: axeMotor (copy)
        axeMotor:Destroy();
    end);
end;

local function summonAxe(p129) -- Line: 630
    -- upvalues: sweep (copy), Kit (copy), cf (copy), TweenService (copy)
    local CFrame2 = p129.root.CFrame;
    sweep(Kit.MistOfHell.MeshCombination1, CFrame2 * cf(
        -0.231638879,
        -2.42823839,
        0.28529498,
        -0.171759605,
        0,
        -0.985138893,
        0,
        1,
        0,
        0.985138893,
        0,
        -0.171759605
    ), Vector3.new(0, 1.169, 0), 0.3, "Cubic", 0.5, Vector3.new(8.27, 0.016, 8.27), "Quad");
    local MeshCombination2 = Kit.MistOfHell.MeshCombination2;
    local v130 = CFrame2 * cf(-0.057565961, 2.12560844, -0.5, 0, 0, 1, 0, 1, 0, -1, 0, 0);
    local u131 = MeshCombination2:Clone();
    u131:PivotTo(v130);
    u131.Parent = workspace.Thrown;
    local v132 = {
        Size = Vector3.new(1, 10.251, 1),
        Transparency = 1,
        CFrame = u131.End.CFrame
    };
    TweenService:Create(u131.Start, TweenInfo.new(0.2, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), v132):Play();
    task.delay(0.5, function() -- Line: 103
        -- upvalues: u131 (copy)
        u131:Destroy();
    end);
end;

local function voice(p133, p134, p135, p136) -- Line: 636
    -- upvalues: sound (copy)
    local v137 = sound(p134, p135, p136);

    if v137 then
        table.insert(p133.sounds, v137);
    end;
end;

local function fadeSounds(p138) -- Line: 643
    -- upvalues: TweenService (copy)
    for _, v in ipairs(p138.sounds) do
        if v.Parent then
            TweenService:Create(v, TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                Volume = 0
            }):Play();
            task.delay(0.2, function() -- Line: 103
                -- upvalues: v (copy)
                v:Destroy();
            end);
        end;
    end;
end;

local function gotHit(p139) -- Line: 652
    -- upvalues: emit (copy), Kit (copy)
    if p139 then
        p139 = p139:FindFirstChild("HumanoidRootPart");
    end;

    if p139 then
        local CFrame2 = p139.CFrame;
        local u140 = Kit.GotHit:Clone();
        u140:PivotTo(CFrame2);
        u140.Parent = workspace.Thrown;
        task.delay(2.2, function() -- Line: 103
            -- upvalues: u140 (copy)
            u140:Destroy();
        end);
        emit(u140);

        return p139;
    end;
end;

local function craterSmoke(p141, p142) -- Line: 660
    -- upvalues: LocalPlayer (copy), Random_new_ret (copy), u8 (ref)
    local Instance2 = p141.Instance;
    local Resources = game:GetService("ReplicatedStorage"):FindFirstChild("Resources");

    if Instance2 == workspace.Terrain or not Resources then
        return;
    end;

    local v143 = { Resources:FindFirstChild("Smoke"), Resources:FindFirstChild("UpSmoke") };

    if not (v143[1] and v143[2]) then
        return;
    end;

    local ColorSequence_new_ret = ColorSequence.new(Instance2:GetAttribute("CraterColor") or Instance2.Color);
    local Attachment = Instance.new("Attachment");
    Attachment.Parent = workspace.Terrain;
    Attachment.WorldCFrame = p142.Rotation + p141.Position;
    local v144 = (LocalPlayer:GetAttribute("S_FastMode") or LocalPlayer:GetAttribute("S_PotatoMode")) and 4 or 8;
    local v145 = Random_new_ret:NextNumber(-0.001, 0.001);

    for _, v in ipairs(v143) do
        local v146 = v:Clone();
        v146.ZOffset = v146.ZOffset + v145;
        v146.Color = ColorSequence_new_ret;
        v146.Parent = Attachment;

        if shared.resizeparticle then
            shared.resizeparticle(v146, 1.25);
        end;

        if u8 and u8.smartEmit then
            u8.smartEmit(v146, v144);
        else
            v146:Emit(v144);
        end;
    end;

    task.delay(9, function() -- Line: 103
        -- upvalues: Attachment (copy)
        Attachment:Destroy();
    end);
end;

local function landing(p147) -- Line: 693
    -- upvalues: TweenService (copy), LocalPlayer (copy), mapRay (copy), shake (copy), sound (copy), Kit (copy), emit (copy), craterSmoke (copy), u8 (ref), Random_new_ret (copy)
    local Hit = p147.Hit;
    local v148;

    if Hit then
        v148 = Hit:FindFirstChild("HumanoidRootPart");
    else
        v148 = Hit;
    end;

    if not v148 then
        return;
    end;

    local Highlight = Instance.new("Highlight");
    Highlight.Adornee = Hit;
    Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
    Highlight.FillColor = Color3.new();
    Highlight.OutlineColor = Color3.new();
    Highlight.FillTransparency = 0;
    Highlight.OutlineTransparency = 0;
    Highlight.Parent = Hit;
    task.delay(0.15, function() -- Line: 707
        -- upvalues: Highlight (copy), TweenService (ref)
        TweenService:Create(Highlight, TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            FillTransparency = 1
        }):Play();
        TweenService:Create(Highlight, TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            OutlineTransparency = 1
        }):Play();
        local u149 = Highlight;
        task.delay(0.32, function() -- Line: 103
            -- upvalues: u149 (copy)
            u149:Destroy();
        end);
    end);
    local v150 = Hit == LocalPlayer.Character and true or p147.Char == LocalPlayer.Character;
    local v151 = p147.Result or p147.Follow and mapRay(v148.Position, -p147.Normal * 12);
    local v152 = v151 or (mapRay(p147.Position, -p147.Normal * 7.5) or mapRay(v148.Position, Vector3.new(0, -12, 0)));

    if not v152 then
        return;
    end;

    if v150 then
        shared.addshake(8);
    end;

    local v153 = v152.Position + v152.Normal * 1.5;
    local v154 = CFrame.new(v153, v153 + v152.Normal) * CFrame.Angles(-1.5707963267948966, 0, 0);

    if not v150 then
        shake({}, 8, v153, 22);
    end;

    sound("Huldra Charge", "Impact", v154, v150);
    local u155 = Kit.LaunchSmoke:Clone();
    u155:PivotTo(v154);
    u155.Parent = workspace.Thrown;
    task.delay(4, function() -- Line: 103
        -- upvalues: u155 (copy)
        u155:Destroy();
    end);
    u155.Root.Main.Smoke:Destroy();
    u155.Root.Hold:Destroy();
    emit(u155);
    craterSmoke(v152, v154);
    local u156 = Kit.LaunchBurst:Clone();
    u156.Parent = workspace.Terrain;
    u156.WorldCFrame = v154;
    emit(u156);
    task.delay(3, function() -- Line: 103
        -- upvalues: u156 (copy)
        u156:Destroy();
    end);

    if u8 then
        u8.grounddebris({
            amount = 8,
            sizemult = 0.9,
            nosound = true,
            silenttiles = true,
            ground = v152.Instance,
            cframe = CFrame.new(v152.Position),
            normal = v152.Normal,
            new = { 5.75, 6.25 },
            add = {
                sounds = true
            },
            Seed = Random_new_ret:NextInteger(1, 2000000000)
        });
    end;
end;

local function watchLanding(u157) -- Line: 753
    -- upvalues: mapRay (copy), landing (copy)
    local Hit = u157.Hit;
    local u158;

    if Hit then
        u158 = Hit:FindFirstChild("HumanoidRootPart");
    else
        u158 = Hit;
    end;

    if not u158 then
        return;
    end;

    task.spawn(function() -- Line: 759
        -- upvalues: u158 (copy), Hit (copy), mapRay (ref), landing (ref), u157 (copy)
        local os_clock_ret = os.clock();
        task.wait(0.3);

        while u158.Parent and (Hit:IsDescendantOf(workspace) and os.clock() - os_clock_ret < 3) do
            local AssemblyLinearVelocity = u158.AssemblyLinearVelocity;
            local v159;

            if AssemblyLinearVelocity.Magnitude > 20 then
                v159 = mapRay(u158.Position, AssemblyLinearVelocity.Unit * math.clamp(AssemblyLinearVelocity.Magnitude * 0.05, 3.5, 7));
            else
                v159 = nil;
            end;

            if not v159 and AssemblyLinearVelocity.Y < 1 then
                v159 = mapRay(u158.Position, Vector3.new(0, -3.5, 0));
            end;

            if v159 then
                landing({
                    Hit = Hit,
                    Char = u157.Char,
                    Result = v159
                });

                return;
            end;

            task.wait();
        end;
    end);
end;

local function hits(p160) -- Line: 780
    -- upvalues: emit (copy), Kit (copy), sound (copy), u3 (copy), LocalPlayer (copy)
    for _, v in ipairs(p160.Hits) do
        if typeof(v) == "Instance" then
            local HumanoidRootPart = v:FindFirstChild("HumanoidRootPart");

            if p160.Move == "Retribution" or p160.Move == "Titans Rage" then
                if v then
                    HumanoidRootPart = v:FindFirstChild("HumanoidRootPart");
                else
                    HumanoidRootPart = v;
                end;

                if HumanoidRootPart then
                    local CFrame2 = HumanoidRootPart.CFrame;
                    local u161 = Kit.GotHit:Clone();
                    u161:PivotTo(CFrame2);
                    u161.Parent = workspace.Thrown;
                    task.delay(2.2, function() -- Line: 103
                        -- upvalues: u161 (copy)
                        u161:Destroy();
                    end);
                    emit(u161);
                else
                    HumanoidRootPart = nil;
                end;
            end;

            if HumanoidRootPart then
                sound(u3[p160.Move].Hit and (p160.Move or "Rampage Fury") or "Rampage Fury", "Hit", HumanoidRootPart);
            end;

            if v == LocalPlayer.Character then
                shared.addshake(p160.Shake or 1);
            end;
        end;
    end;
end;

local function close(p162, p163) -- Line: 797
    -- upvalues: u6 (copy)
    if not p162.alive then
        return;
    end;

    p162.alive = false;
    p162.con:Disconnect();

    if u6[p162.char] == p162 then
        u6[p162.char] = nil;
    end;

    if p162.stopDash then
        p162.stopDash();
    end;

    p162.move.finish(p162, p163);
end;

local function runTo(p164, p165) -- Line: 812
    local rows = p164.move.rows;

    while p164.alive and (rows[p164.index] and rows[p164.index][1] <= p165) do
        local v166 = rows[p164.index];
        p164.index = p164.index + 1;
        local success, result = pcall(v166[2], p164);

        if not success then
            warn("[Spartan Warrior] frame " .. v166[1] .. ": " .. tostring(result));
        end;
    end;
end;

local function findTrack(p167) -- Line: 824
    local v168 = p167.char:FindFirstChildOfClass("Humanoid");

    if v168 then
        v168 = v168:FindFirstChildOfClass("Animator");
    end;

    local v169 = nil;

    for _, v in ipairs(v168 and v168:GetPlayingAnimationTracks() or {}) do
        local Animation = v.Animation;

        if Animation and (string.find(Animation.AnimationId, p167.id, 1, true) and (not v169 or v.TimePosition < v169.TimePosition)) then
            v169 = v;
        end;
    end;

    return v169;
end;

local function follow(p170, p171) -- Line: 837
    -- upvalues: close (copy), findTrack (copy), runTo (copy)
    if not (p170.char:IsDescendantOf(workspace) and (p170.root.Parent and p170.torso.Parent)) then
        close(p170, true);

        return;
    end;

    if p170.bind.Parent then
        p170.track = p170.track or findTrack(p170);

        if p170.track and p170.track.IsPlaying then
            p170.frame = math.max(p170.frame, p170.track.TimePosition * 60);
        elseif os.clock() - p170.started > 0.4 then
            p170.frame = p170.frame + p171 * 60;
        end;

        runTo(p170, p170.frame);

        if p170.alive and p170.frame >= p170.move.last then
            close(p170, false);
        end;

        return;
    end;

    local v172 = not p170.bind:GetAttribute("Done") and p170.frame < p170.move.last - 20;
    close(p170, v172);
end;

local function play(p173, p174) -- Line: 857
    -- upvalues: u7 (copy), u2 (copy), runTo (copy)
    p173.move = u7[p174];
    p173.id = tostring(u2[p174]);
    p173.track = nil;
    p173.frame = 0;
    p173.index = 1;
    p173.started = os.clock();
    runTo(p173, 0);
end;

local function begin(p175) -- Line: 867
    -- upvalues: u7 (copy), u6 (copy), runTo (copy), u2 (copy), close (copy), RunService (copy), follow (copy), wearAxe (copy)
    local Char = p175.Char;
    local Bind = p175.Bind;
    local v176;

    if Char then
        v176 = Char:FindFirstChild("HumanoidRootPart");
    else
        v176 = Char;
    end;

    local v177;

    if Char then
        v177 = Char:FindFirstChild("Torso");
    else
        v177 = Char;
    end;

    if not (v176 and (v177 and (Bind and u7[p175.Move]))) then
        return;
    end;

    local v178 = u6[Char];

    if v178 and (p175.Move == "Mist Grab" and v178.bind == Bind) then
        runTo(v178, 82);
        local Move = p175.Move;
        v178.move = u7[Move];
        v178.id = tostring(u2[Move]);
        v178.track = nil;
        v178.frame = 0;
        v178.index = 1;
        v178.started = os.clock();
        runTo(v178, 0);

        return;
    end;

    if v178 then
        close(v178, true);
    end;

    local u179 = {
        alive = true,
        char = Char,
        root = v176,
        torso = v177,
        bind = Bind,
        sounds = {}
    };
    u6[Char] = u179;
    u179.con = RunService.PreRender:Connect(function(p180) -- Line: 884
        -- upvalues: follow (ref), u179 (copy)
        follow(u179, p180);
    end);

    if p175.Move == "Mist Grab" then
        wearAxe(u179);
    end;

    local Move = p175.Move;
    u179.move = u7[Move];
    u179.id = tostring(u2[Move]);
    u179.track = nil;
    u179.frame = 0;
    u179.index = 1;
    u179.started = os.clock();
    runTo(u179, 0);
end;

local u181 = false;

local function load() -- Line: 894
    -- upvalues: u181 (ref), Kit (copy), u2 (copy), ContentProvider (copy)
    if u181 then
        return;
    end;

    u181 = true;
    local v182 = { Kit };

    for _, v in pairs(u2) do
        local Animation = Instance.new("Animation");
        Animation.AnimationId = "rbxassetid://" .. v;
        table.insert(v182, Animation);
    end;

    ContentProvider:PreloadAsync(v182);
end;

function v5.run(u183, p184) -- Line: 908
    -- upvalues: u8 (ref), load (copy), begin (copy), hits (copy), landing (copy), mapRay (copy)
    u8 = u8 or p184;
    task.spawn(load);

    if u183.Phase == "Cast" then
        begin(u183);

        return;
    end;

    if u183.Phase == "Hits" then
        hits(u183);

        return;
    end;

    if u183.Phase == "Landing" then
        landing(u183);

        return;
    end;

    if u183.Phase == "Watch Landing" then
        local Hit = u183.Hit;
        local u185;

        if Hit then
            u185 = Hit:FindFirstChild("HumanoidRootPart");
        else
            u185 = Hit;
        end;

        if not u185 then
            return;
        end;

        task.spawn(function() -- Line: 759
            -- upvalues: u185 (copy), Hit (copy), mapRay (ref), landing (ref), u183 (copy)
            local os_clock_ret = os.clock();
            task.wait(0.3);

            while u185.Parent and (Hit:IsDescendantOf(workspace) and os.clock() - os_clock_ret < 3) do
                local AssemblyLinearVelocity = u185.AssemblyLinearVelocity;
                local v186;

                if AssemblyLinearVelocity.Magnitude > 20 then
                    v186 = mapRay(u185.Position, AssemblyLinearVelocity.Unit * math.clamp(AssemblyLinearVelocity.Magnitude * 0.05, 3.5, 7));
                else
                    v186 = nil;
                end;

                if not v186 and AssemblyLinearVelocity.Y < 1 then
                    v186 = mapRay(u185.Position, Vector3.new(0, -3.5, 0));
                end;

                if v186 then
                    landing({
                        Hit = Hit,
                        Char = u183.Char,
                        Result = v186
                    });

                    return;
                end;

                task.wait();
            end;
        end);
    end;
end;

v5.tools = {
    tween = function(p187, p188, p189, p190, p191) -- Line: 96, Name: tween
        -- upvalues: TweenService (copy)
        local v192 = TweenService:Create(p187, TweenInfo.new(p188, Enum.EasingStyle[p189], Enum.EasingDirection[p191 or "Out"]), p190);
        v192:Play();

        return v192;
    end,

    destroyIn = function(u193, p194) -- Line: 102, Name: destroyIn
        task.delay(p194, function() -- Line: 103
            -- upvalues: u193 (copy)
            u193:Destroy();
        end);
    end,

    lookFlat = function(p195) -- Line: 108, Name: lookFlat
        local v196 = p195.LookVector * Vector3.new(1, 0, 1);

        return v196.Magnitude > 0.01 and v196.Unit or Vector3.new(0, 0, 1);
    end,

    upright = function(p197) -- Line: 113, Name: upright
        local v198 = p197.LookVector * Vector3.new(1, 0, 1);

        return CFrame.lookAlong(p197.Position, v198.Magnitude > 0.01 and v198.Unit or Vector3.new(0, 0, 1));
    end,

    mapRay = mapRay,
    groundColour = groundColour,

    colourUnder = function(p199) -- Line: 136, Name: colourUnder
        -- upvalues: groundColour (copy), mapRay (copy)
        return groundColour(mapRay(p199, Vector3.new(0, -7.5, 0)));
    end,

    emit = emit,
    switch = switch,

    place = function(p200, p201, p202) -- Line: 188, Name: place
        local u203 = p200:Clone();
        u203:PivotTo(p201);
        u203.Parent = workspace.Thrown;

        if p202 then
            task.delay(p202, function() -- Line: 103
                -- upvalues: u203 (copy)
                u203:Destroy();
            end);
        end;

        return u203;
    end,

    weldTo = function(p204, p205, p206) -- Line: 198, Name: weldTo
        local v207 = p204:Clone();
        v207.Anchored = false;
        v207.Massless = true;
        v207.CFrame = p205.CFrame * p206;
        local Weld = Instance.new("Weld");
        Weld.Part0 = p205;
        Weld.Part1 = v207;
        Weld.C0 = p206;
        Weld.Parent = v207;
        v207.Parent = workspace.Thrown;

        return v207;
    end,

    shake = shake,

    contrast = function(p208, p209, u210, p211, p212) -- Line: 267, Name: contrast
        -- upvalues: LocalPlayer (copy), TweenService (copy)
        if p208.char ~= LocalPlayer.Character then
            return;
        end;

        local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect");
        ColorCorrectionEffect.Parent = workspace.CurrentCamera;
        local v213 = p212 or {};
        v213.Contrast = math.min(p211, 0.3);
        local math_max_ret = math.max(p209, 0.05);
        TweenService:Create(ColorCorrectionEffect, TweenInfo.new(math_max_ret, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), v213):Play();
        task.delay(math.max(p209, 0.05), function() -- Line: 276
            -- upvalues: ColorCorrectionEffect (copy), u210 (copy), TweenService (ref)
            local v214 = {
                Contrast = 0,
                Brightness = 0,
                Saturation = 0,
                TintColor = Color3.new(1, 1, 1)
            };
            TweenService:Create(ColorCorrectionEffect, TweenInfo.new(u210, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), v214):Play();
        end);
        local v215 = math.max(p209, 0.05) + u210 + 0.1;
        task.delay(v215, function() -- Line: 103
            -- upvalues: ColorCorrectionEffect (copy)
            ColorCorrectionEffect:Destroy();
        end);
    end,

    light = function(p216, p217, p218, p219, p220, p221) -- Line: 301, Name: light
        -- upvalues: TweenService (copy)
        local PointLight = Instance.new("PointLight");
        PointLight.Color = p217;
        PointLight.Range = p219;
        PointLight.Brightness = p220;
        PointLight.Parent = p216;
        TweenService:Create(PointLight, TweenInfo.new(p218, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            Brightness = 0,
            Range = p221 or p219
        }):Play();
        task.delay(p218, function() -- Line: 103
            -- upvalues: PointLight (copy)
            PointLight:Destroy();
        end);
    end,

    flipbook = function(u222, p223, u224) -- Line: 409, Name: flipbook
        -- upvalues: RunService (copy)
        local u225 = require(p223);
        local os_clock_ret = os.clock();
        local u226 = nil;
        u226 = RunService.PreRender:Connect(function() -- Line: 413
            -- upvalues: os_clock_ret (copy), u224 (copy), u222 (copy), u226 (ref), u225 (copy)
            local v227 = (os.clock() - os_clock_ret) / u224;

            if v227 >= 1 or not u222:IsDescendantOf(workspace) then
                u226:Disconnect();

                return;
            end;

            u222.Texture = u225[math.round(1 + (#u225 - 1) * v227)];
        end);
    end,

    between = function(p228) -- Line: 402, Name: between
        -- upvalues: Random_new_ret (copy)
        return typeof(p228) ~= "NumberRange" and (p228 or 0) or Random_new_ret:NextNumber(p228.Min, p228.Max);
    end,

    dropRocks = dropRocks,

    landing = function(p229, p230) -- Line: 940, Name: landing
        -- upvalues: u8 (ref), landing (copy)
        u8 = u8 or p230;
        landing(p229);
    end,

    watchLanding = function(u231, p232) -- Line: 944, Name: watchLanding
        -- upvalues: u8 (ref), mapRay (copy), landing (copy)
        u8 = u8 or p232;
        local Hit = u231.Hit;
        local u233;

        if Hit then
            u233 = Hit:FindFirstChild("HumanoidRootPart");
        else
            u233 = Hit;
        end;

        if not u233 then
            return;
        end;

        task.spawn(function() -- Line: 759
            -- upvalues: u233 (copy), Hit (copy), mapRay (ref), landing (ref), u231 (copy)
            local os_clock_ret = os.clock();
            task.wait(0.3);

            while u233.Parent and (Hit:IsDescendantOf(workspace) and os.clock() - os_clock_ret < 3) do
                local AssemblyLinearVelocity = u233.AssemblyLinearVelocity;
                local v234;

                if AssemblyLinearVelocity.Magnitude > 20 then
                    v234 = mapRay(u233.Position, AssemblyLinearVelocity.Unit * math.clamp(AssemblyLinearVelocity.Magnitude * 0.05, 3.5, 7));
                else
                    v234 = nil;
                end;

                if not v234 and AssemblyLinearVelocity.Y < 1 then
                    v234 = mapRay(u233.Position, Vector3.new(0, -3.5, 0));
                end;

                if v234 then
                    landing({
                        Hit = Hit,
                        Char = u231.Char,
                        Result = v234
                    });

                    return;
                end;

                task.wait();
            end;
        end);
    end
};

return v5;