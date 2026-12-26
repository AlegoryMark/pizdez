-- ModuleScript: ImmortalWeapon
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/ImmortalWeapon

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local CollectionService = game:GetService("CollectionService");
local ContentProvider = game:GetService("ContentProvider");
local Lighting = game:GetService("Lighting");
local Kit = script:WaitForChild("Kit");
local CFrame_new_ret = CFrame.new(-8.323, -2.5, -1.585);
local NumberSequence_new_ret = NumberSequence.new(1);
local Color3_fromRGB_ret = Color3.fromRGB(255, 42, 42);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 193, 85);
local Color3_fromRGB_ret3 = Color3.fromRGB(255, 237, 228);
local Color3_new_ret = Color3.new(1, 1, 1);
local Random_new_ret = Random.new();
local v1 = {
    CAMERA_OFFSET = CFrame_new_ret
};
local u2 = nil;

local function meshes() -- Line: 28
    -- upvalues: u2 (ref)
    u2 = u2 or require(script.Parent.KingOfCurses.Kit.Utils.ZLib.MeshEmit);

    return u2;
end;

local u3 = false;

function v1.warm() -- Line: 34
    -- upvalues: u3 (ref), Kit (copy), ContentProvider (copy)
    if u3 then
        return;
    end;

    u3 = true;
    task.spawn(function() -- Line: 37
        -- upvalues: Kit (ref), ContentProvider (ref)
        local v4 = {};

        for _, descendant in ipairs(Kit:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or (descendant:IsA("Trail") or (descendant:IsA("Decal") or (descendant:IsA("ImageLabel") or (descendant:IsA("MeshPart") or descendant:IsA("SpecialMesh")))))) then
                table.insert(v4, descendant);
            end;
        end;

        for i = 1, #v4, 20 do
            local PreloadAsync = ContentProvider.PreloadAsync;
            local table_move = table.move;
            local math_min_ret = math.min(i + 19, #v4);
            pcall(PreloadAsync, ContentProvider, table_move(v4, i, math_min_ret, 1, {}));
            local _ = i;
        end;
    end);
end;

local function each(p5, p6, p7) -- Line: 50
    if p5:IsA(p6) then
        p7(p5);
    end;

    for _, descendant in ipairs(p5:GetDescendants()) do
        if descendant:IsA(p6) then
            p7(descendant);
        end;
    end;
end;

local function enable(p8, p9, u10) -- Line: 57
    -- upvalues: each (copy)
    each(p8, p9, function(p11) -- Line: 58
        -- upvalues: u10 (copy)
        p11.Enabled = u10;
    end);
end;

local function upright(p12) -- Line: 61
    local v13 = p12.LookVector * Vector3.new(1, 0, 1);

    return CFrame.lookAlong(p12.Position, v13.Magnitude > 0.001 and v13.Unit or Vector3.new(0, 0, -1));
end;

local function fadeSequence(p14, p15) -- Line: 66
    local v16 = {};

    for i, v in ipairs(p14.Keypoints) do
        v16[i] = NumberSequenceKeypoint.new(v.Time, v.Value + (1 - v.Value) * p15);
    end;

    return NumberSequence.new(v16);
end;

local function newContext() -- Line: 74
    -- upvalues: TweenService (copy), each (copy), u2 (ref), Kit (copy), fadeSequence (copy), Random_new_ret (copy), Color3_new_ret (copy)
    local Folder = Instance.new("Folder");
    Folder.Name = "ImmortalWeaponFX";
    Folder.Parent = workspace:WaitForChild("Thrown");
    local u17 = {
        alive = true,
        folder = Folder,
        steps = {},
        loose = {}
    };

    function u17.delay(p18, u19) -- Line: 80
        -- upvalues: u17 (copy)
        task.delay(p18, function() -- Line: 81
            -- upvalues: u17 (ref), u19 (copy)
            if u17.alive then
                u19();
            end;
        end);
    end;

    function u17.track(u20, p21) -- Line: 86
        -- upvalues: u17 (copy)
        table.insert(u17.loose, u20);

        if p21 then
            task.delay(p21, function() -- Line: 89
                -- upvalues: u20 (copy)
                u20:Destroy();
            end);
        end;

        return u20;
    end;

    function u17.step(p22) -- Line: 94
        -- upvalues: u17 (copy)
        local steps = u17.steps;
        local v23 = {
            start = os.clock(),
            run = p22
        };
        table.insert(steps, v23);
    end;

    function u17.update() -- Line: 98
        -- upvalues: u17 (copy)
        local os_clock_ret = os.clock();

        for i = #u17.steps, 1, -1 do
            local v24 = u17.steps[i];
            local v25;

            if v24.run(os_clock_ret - v24.start) then
                table.remove(u17.steps, i);
                v25 = i;
            else
                v25 = i;
            end;
        end;
    end;

    function u17.tween(p26, p27, p28, p29, p30) -- Line: 108
        -- upvalues: TweenService (ref)
        TweenService:Create(p26, TweenInfo.new(p27, p28, p29), p30):Play();
    end;

    function u17.emit(p31) -- Line: 112
        -- upvalues: each (ref), u17 (copy)
        each(p31, "ParticleEmitter", function(u32) -- Line: 113
            -- upvalues: u17 (ref)
            if u32:HasTag("MatchGround") then
                return;
            end;

            local Attribute = u32:GetAttribute("EmitCount");
            local Attribute2 = u32:GetAttribute("EmitDuration");

            local function fire() -- Line: 116
                -- upvalues: Attribute (copy), u32 (copy), Attribute2 (copy), u17 (ref)
                if Attribute then
                    u32:Emit(Attribute);
                end;

                if Attribute2 and Attribute2 > 0 then
                    u32.Enabled = true;
                    u17.delay(Attribute2, function() -- Line: 120
                        -- upvalues: u32 (ref)
                        u32.Enabled = false;
                    end);
                end;
            end;

            local Attribute3 = u32:GetAttribute("EmitDelay");

            if Attribute3 and Attribute3 > 0 then
                u17.delay(Attribute3, fire);

                return;
            end;

            if Attribute then
                u32:Emit(Attribute);
            end;

            if Attribute2 and Attribute2 > 0 then
                u32.Enabled = true;
                u17.delay(Attribute2, function() -- Line: 120
                    -- upvalues: u32 (copy)
                    u32.Enabled = false;
                end);
            end;
        end);
        each(p31, "Beam", function(u33) -- Line: 126
            -- upvalues: u17 (ref)
            local Attribute = u33:GetAttribute("EmitDuration");

            if not Attribute or Attribute <= 0 then
                return;
            end;

            u17.delay(u33:GetAttribute("EmitDelay") or 0, function() -- Line: 129
                -- upvalues: u33 (copy), u17 (ref), Attribute (copy)
                u33.Enabled = true;
                u17.delay(Attribute, function() -- Line: 131
                    -- upvalues: u33 (ref)
                    u33.Enabled = false;
                end);
            end);
        end);
    end;

    function u17.meshBurst(p34, p35) -- Line: 136
        -- upvalues: u2 (ref), Kit (ref), Folder (copy), u17 (copy)
        u2 = u2 or require(script.Parent.KingOfCurses.Kit.Utils.ZLib.MeshEmit);
        local _, v36 = u2:GroupEmit(Kit.Meshes[p34]:GetChildren(), p35, Folder);

        for _, v in ipairs(v36) do
            u17.track(v);
        end;
    end;

    function u17.light(p37, p38, p39, p40) -- Line: 141
        -- upvalues: u17 (copy)
        local PointLight = Instance.new("PointLight");
        PointLight.Color = p38;
        PointLight.Range = 10;
        PointLight.Brightness = 2;
        PointLight.Parent = p37;
        u17.track(PointLight, p39);
        u17.tween(PointLight, p39, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, {
            Brightness = 0,
            Range = p40
        });
    end;

    function u17.highlight(p41, p42, p43, p44, p45, p46) -- Line: 149
        -- upvalues: Folder (copy), u17 (copy)
        local Highlight = Instance.new("Highlight");
        Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
        Highlight.FillColor = p43;
        Highlight.OutlineColor = p44;
        local v47;

        if p45 == "In" then
            v47 = 1;
        else
            v47 = p46;
            p46 = 1;
        end;

        Highlight.FillTransparency = v47;
        Highlight.OutlineTransparency = v47;
        Highlight.Adornee = p41;
        Highlight.Parent = Folder;
        u17.track(Highlight, p42);
        u17.tween(Highlight, p42, Enum.EasingStyle.Sine, Enum.EasingDirection[p45], {
            FillTransparency = p46,
            OutlineTransparency = p46
        });
    end;

    function u17.freeze(p48, u49, u50, u51) -- Line: 162
        -- upvalues: each (ref), u17 (copy)
        each(p48, "ParticleEmitter", function(u52) -- Line: 163
            -- upvalues: u17 (ref), u49 (copy), u50 (copy), u51 (copy)
            u17.tween(u52, u49, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, {
                TimeScale = 0
            });
            u17.delay(u50, function() -- Line: 165
                -- upvalues: u17 (ref), u52 (copy), u51 (ref)
                u17.tween(u52, u51, Enum.EasingStyle.Sine, Enum.EasingDirection.In, {
                    TimeScale = 1
                });
            end);
        end);
    end;

    function u17.beamFade(u53, u54) -- Line: 171
        -- upvalues: u17 (copy), fadeSequence (ref)
        local Transparency = u53.Transparency;
        u17.step(function(p55) -- Line: 173
            -- upvalues: u54 (copy), u53 (copy), fadeSequence (ref), Transparency (copy)
            local math_min_ret = math.min(p55 / u54, 1);
            u53.Transparency = fadeSequence(Transparency, (math.sin(math_min_ret * 3.141592653589793 / 2)));

            if math_min_ret >= 1 then
                u53.Enabled = false;
            end;

            return math_min_ret >= 1;
        end);
    end;

    function u17.lightning(u56, p57, u58, p59, p60, p61, p62) -- Line: 181
        -- upvalues: Folder (copy), u17 (copy), Random_new_ret (ref)
        for i = 1, p57 do
            local u63 = p62:Clone();
            u63.Position = u56;
            u63.Parent = Folder;
            u17.track(u63, p61);
            local u64 = Random_new_ret:NextUnitVector();

            local function control(p65, p66) -- Line: 188
                -- upvalues: u56 (copy), u64 (copy), u58 (copy), Random_new_ret (ref)
                return u56 + u64 * u58 * Random_new_ret:NextNumber(p65, p66) + u64:Cross(Random_new_ret:NextUnitVector()) * u58 * Random_new_ret:NextNumber(0.1, 0.3);
            end;

            local u67 = u56 + u64 * u58 * Random_new_ret:NextNumber(0.15, 0.4) + u64:Cross(Random_new_ret:NextUnitVector()) * u58 * Random_new_ret:NextNumber(0.1, 0.3);
            local u68 = u56 + u64 * u58 * Random_new_ret:NextNumber(0.5, 0.85) + u64:Cross(Random_new_ret:NextUnitVector()) * u58 * Random_new_ret:NextNumber(0.1, 0.3);
            local u69 = u56 + u64 * u58;
            local u70 = u64:Cross(Random_new_ret:NextUnitVector());
            local u71 = 2 * Random_new_ret:NextNumber(0.85, 1.15);
            local u72 = Random_new_ret:NextNumber(0.85, 1.15);
            local u73 = u58 / Random_new_ret:NextNumber(p59, p60);
            u17.step(function(p74) -- Line: 195
                -- upvalues: u63 (copy), u73 (copy), u56 (copy), u67 (copy), u68 (copy), u69 (copy), u70 (copy), u72 (copy), u71 (copy)
                if not u63.Parent then
                    return true;
                end;

                local math_min_ret = math.min(p74 / u73, 1);
                local v75 = 1 - math_min_ret;
                u63.Position = u56 * v75 ^ 3 + u67 * 3 * v75 * v75 * math_min_ret + u68 * 3 * v75 * math_min_ret * math_min_ret + u69 * math_min_ret ^ 3 + u70 * math.sin(math_min_ret * 3.141592653589793 * 2 * u72) * u71 * 0.5;

                return math_min_ret >= 1;
            end);
            local _ = i;
        end;
    end;

    function u17.swarm(u76) -- Line: 205
        -- upvalues: u17 (copy), Random_new_ret (ref), Kit (ref), Folder (copy), TweenService (ref)
        for i = 0, 14 do
            u17.delay(i * 0.05, function() -- Line: 207
                -- upvalues: u76 (copy), Random_new_ret (ref), Kit (ref), Folder (ref), u17 (ref), TweenService (ref)
                if not u76.Parent then
                    return;
                end;

                local WorldPosition = u76.Other.Burst.WorldPosition;
                local v77 = Random_new_ret:NextInteger(-5, 5);
                local v78 = Random_new_ret:NextInteger(-5, 5);
                local u79 = WorldPosition + Vector3.new(v77, v78, Random_new_ret:NextInteger(-5, 5));
                local u80 = Kit.Trail2:Clone();
                u80.Position = u79;
                u80.Parent = Folder;
                u17.track(u80, 0.6);
                local u81 = Random_new_ret:NextNumber(0.1, 0.2);
                u17.step(function(p82) -- Line: 215
                    -- upvalues: u80 (copy), u76 (ref), u81 (copy), TweenService (ref), u79 (copy)
                    if not (u80.Parent and u76.Parent) then
                        return true;
                    end;

                    local math_min_ret = math.min(p82 / u81, 1);
                    local Value = TweenService:GetValue(math_min_ret, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out);
                    local v83 = 1 - Value;
                    u80.Position = u79 * v83 * v83 + (u79 - Vector3.new(0, 4, 0)) * 2 * v83 * Value + u76.Follow.Position * Value * Value;

                    return math_min_ret >= 1;
                end);
            end);
            local _ = i;
        end;
    end;

    function u17.rocks(p84, p85) -- Line: 227
        -- upvalues: Random_new_ret (ref), Folder (copy), u17 (copy)
        for i = 1, p85 do
            local Part = Instance.new("Part");
            Part.Anchored = true;
            Part.CanCollide = false;
            Part.CanQuery = false;
            Part.CanTouch = false;
            Part.CastShadow = false;
            Part.Material = Enum.Material.Concrete;
            Part.Color = Color3.fromRGB(153, 140, 134);
            local v86 = Random_new_ret:NextNumber(1, 2.5);
            local v87 = Random_new_ret:NextNumber(1, 2.5);
            Part.Size = Vector3.new(v86, v87, Random_new_ret:NextNumber(1, 2.5));
            local CFrame_new = CFrame.new;
            local Position = p84.Position;
            local v88 = Random_new_ret:NextNumber(-15, 15);
            Part.CFrame = CFrame_new(Position + Vector3.new(v88, 0, Random_new_ret:NextNumber(-15, 15))) * CFrame.Angles(Random_new_ret:NextNumber(0, 6.28), Random_new_ret:NextNumber(0, 6.28), Random_new_ret:NextNumber(0, 6.28));
            Part.Parent = Folder;
            u17.track(Part, Random_new_ret:NextNumber(2.8, 6));
            u17.tween(Part, 11 / Random_new_ret:NextNumber(3, 35), Enum.EasingStyle.Quad, Enum.EasingDirection.Out, {
                Size = Vector3.new(0.05, 0.05, 0.05),
                Position = Part.Position + Vector3.new(0, 11, 0)
            });
            local _ = i;
        end;
    end;

    function u17.flash(p89, p90, p91, p92, p93) -- Line: 245
        -- upvalues: u17 (copy), Color3_new_ret (ref)
        local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect");
        ColorCorrectionEffect.Name = "ImmortalWeaponFlash";
        ColorCorrectionEffect.TintColor = p90;
        ColorCorrectionEffect.Saturation = p92;
        ColorCorrectionEffect.Brightness = math.min(p91, 0.35);
        ColorCorrectionEffect.Contrast = math.min(p93, 1);
        ColorCorrectionEffect.Parent = workspace.CurrentCamera;
        u17.track(ColorCorrectionEffect, p89);
        u17.tween(ColorCorrectionEffect, p89, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, {
            Brightness = 0,
            Saturation = 0,
            Contrast = 0,
            TintColor = Color3_new_ret
        });
    end;

    function u17.shake(p94, p95) -- Line: 256
        shared.repfire({
            Effect = "Camshake",
            Intensity = p94,
            Last = p95
        });
    end;

    function u17.destroy() -- Line: 260
        -- upvalues: u17 (copy), Folder (copy)
        u17.alive = false;
        table.clear(u17.steps);

        for _, v in ipairs(u17.loose) do
            v:Destroy();
        end;

        table.clear(u17.loose);
        Folder:Destroy();
    end;

    return u17;
end;

local function sound(p96, p97, p98) -- Line: 271
    local shared_sfx_ret = shared.sfx({
        RollOffMaxDistance = 120,
        SoundId = "rbxassetid://" .. 83662177929705,
        Parent = p97,
        Volume = p98
    });
    shared_sfx_ret:Play();
    p96.sound = shared_sfx_ret;
end;

local function endSound(p99) -- Line: 283
    -- upvalues: TweenService (copy)
    local sound2 = p99.sound;

    if not (sound2 and sound2.Parent) then
        return;
    end;

    TweenService:Create(sound2, TweenInfo.new(0.25), {
        Volume = 0
    }):Play();
    task.delay(0.3, function() -- Line: 287
        -- upvalues: sound2 (copy)
        sound2:Destroy();
    end);
end;

local function attach(p100, p101, p102) -- Line: 290
    local v103 = p100:Clone();
    v103.CFrame = p101.CFrame;
    v103.Attach.Part0 = p101;
    v103.Parent = p102;

    return v103;
end;

local function runner(u104) -- Line: 298
    local u105 = 1;

    return function(p106) -- Line: 300
        -- upvalues: u104 (copy), u105 (ref)
        while u104[u105] and u104[u105][1] <= p106 do
            local v107 = u104[u105][2];
            u105 = u105 + 1;
            local success, result = pcall(v107);

            if not success then
                warn("[Immortal Weapon] " .. tostring(result));
            end;
        end;
    end;
end;

local function pathKey(p108, p109) -- Line: 310
    local v110 = {};

    while p108 and p108 ~= p109 do
        table.insert(v110, 1, p108.Name);
        p108 = p108.Parent;
    end;

    return p108 == p109 and table.concat(v110, "\0") or nil;
end;

local function auraJoints(p111, p112) -- Line: 319
    -- upvalues: pathKey (copy)
    local v113 = {};
    local v114 = {};

    for _, descendant in ipairs(p112:GetDescendants()) do
        if descendant:IsA("Motor6D") or descendant:IsA("Bone") then
            local v115 = pathKey(descendant, p112);

            if v115 then
                v113[v115] = v113[v115] == nil and descendant and descendant or false;
            end;
        end;
    end;

    for _, descendant in ipairs(p111:GetDescendants()) do
        if descendant:IsA("Motor6D") or descendant:IsA("Bone") then
            local v116 = descendant;
            local v117 = v116;
            local v118 = v116;
            v116 = v117;
            v118 = v117;
            local v119 = false;

            while v117 and v117 ~= p111 do
                if v117:GetAttribute("EmoteAura") ~= nil then
                    v119 = true;
                    break;
                end;

                v117 = v117.Parent;
            end;

            if v119 then
                v119 = pathKey(v116, p111);
            end;

            if v119 then
                v119 = v113[v119];
            end;

            if v119 and v119.ClassName == v116.ClassName then
                table.insert(v114, { v116, v119 });
            end;
        end;
    end;

    return v114;
end;

local function copyCharacter(p120, p121, p122) -- Line: 344
    -- upvalues: CollectionService (copy), auraJoints (copy)
    local Archivable = p120.Archivable;
    p120.Archivable = true;
    local v123 = p120:Clone();
    p120.Archivable = Archivable;

    if not v123 then
        return;
    end;

    v123.Name = "ImmortalWeaponCopy";
    local v124 = {};
    local Descendants = p120:GetDescendants();
    local Descendants2 = v123:GetDescendants();

    if #Descendants == #Descendants2 then
        for i, v in ipairs(Descendants) do
            if (v:IsA("BasePart") or v:IsA("Decal")) and Descendants2[i].ClassName == v.ClassName then
                table.insert(v124, { v, Descendants2[i] });
            end;
        end;
    end;

    for _, v in ipairs(CollectionService:GetTags(v123)) do
        v123:RemoveTag(v);
    end;

    for _, v in ipairs(Descendants2) do
        local v125 = v;

        for _, v2 in ipairs(CollectionService:GetTags(v)) do
            v125:RemoveTag(v2);
        end;

        if v125:IsA("LuaSourceContainer") or (v125:IsA("Sound") or (v125:IsA("ForceField") or (v125:IsA("Light") or (v125:IsA("BodyMover") or (v125:IsA("LayerCollector") or (v125:IsA("Highlight") or v125:GetAttribute("CameraModel"))))))) then
            v125:Destroy();
        elseif v125:IsA("BasePart") then
            v125.CanCollide = false;
            v125.CanQuery = false;
            v125.CanTouch = false;
            v125.LocalTransparencyModifier = 0;
        end;
    end;

    local v126 = v123:FindFirstChildOfClass("Humanoid");
    local HumanoidRootPart = v123:FindFirstChild("HumanoidRootPart");
    local v127;

    if v126 then
        v127 = v126:FindFirstChildOfClass("Animator");
    else
        v127 = v126;
    end;

    if HumanoidRootPart and v127 then
        v126.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;
        v126.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff;
        v126.BreakJointsOnDeath = false;
        v126.RequiresNeck = false;
        v126.EvaluateStateMachine = false;
        HumanoidRootPart.Anchored = true;
        v123.PrimaryPart = HumanoidRootPart;
        local v128 = auraJoints(p120, v123);
        v123:PivotTo(p121);
        v123.Parent = p122;

        return v123, v127, v124, v128;
    end;

    v123:Destroy();
end;

function v1.performer(p129) -- Line: 384
    -- upvalues: newContext (copy), Lighting (copy), Kit (copy), NumberSequence_new_ret (copy), copyCharacter (copy), RunService (copy), Players (copy), Color3_fromRGB_ret3 (copy), each (copy), Color3_fromRGB_ret (copy), Color3_new_ret (copy), Color3_fromRGB_ret2 (copy), endSound (copy), TweenService (copy)
    local Char = p129.Char;
    local Root = p129.Root;
    local Track = p129.Track;
    local OnReturn = p129.OnReturn;
    local u130 = newContext();
    local folder = u130.folder;
    local CFrame_new_ret2 = CFrame.new(Root.Position + Vector3.new(0, 4000, 0));
    local u131 = {};
    local u132 = {};
    local u133 = nil;
    local u134 = false;
    local v135 = {
        Stage = CFrame_new_ret2
    };

    for _, child in ipairs(Lighting:GetChildren()) do
        if child:IsA("Atmosphere") and child.Density > 0 then
            u131[child] = child.Density;
            child.Density = 0;
        end;
    end;

    for _, child in ipairs(Kit.Stage:GetChildren()) do
        local v136 = child:Clone();
        v136.CFrame = CFrame_new_ret2 * v136.CFrame;
        v136.Parent = folder;
        u132[v136.Name] = v136;
    end;

    local Beam = u132.DragonBeam.Beam;
    local Transparency = Beam.Transparency;
    local u137 = {};

    for i, v in ipairs(require(Kit.DragonFlip)) do
        local v138 = Beam:Clone();
        v138.Texture = v;
        v138.Transparency = NumberSequence_new_ret;
        v138.Enabled = true;
        v138.Parent = Beam.Parent;
        u137[i] = v138;
    end;

    Beam.Enabled = false;
    local u139, v140, u141, u142 = copyCharacter(Char, CFrame_new_ret2, folder);

    if not u139 then
        u130.destroy();

        for i, v in pairs(u131) do
            i.Density = v;
        end;

        return nil;
    end;

    local u143 = v140:LoadAnimation(Track.Animation);
    u143.Priority = Enum.AnimationPriority.Action4;
    u143.Looped = false;
    u143:Play(0);
    u143.TimePosition = Track.TimePosition;
    local u144 = #u142 > 0 and RunService.PreSimulation:Connect(function() -- Line: 429
        -- upvalues: u142 (copy)
        for _, v in ipairs(u142) do
            v[2].Transform = v[1].Transform;
        end;
    end) or nil;
    local Torso = u139:FindFirstChild("Torso");
    local PrimaryPart = u139.PrimaryPart;
    local Head = u139.Head;
    local u145 = Kit.HeadFX:Clone();
    u145.CFrame = Head.CFrame;
    u145.Attach.Part0 = Head;
    u145.Parent = u139;
    local v146 = u139["Right Arm"];
    local u147 = Kit.RA:Clone();
    u147.CFrame = v146.CFrame;
    u147.Attach.Part0 = v146;
    u147.Parent = u139;
    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "ImmortalWeaponOverlay";
    ScreenGui.IgnoreGuiInset = true;
    ScreenGui.ScreenInsets = Enum.ScreenInsets.None;
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.DisplayOrder = 1000;
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    local u148 = Kit.Vignette:Clone();
    u148.ImageTransparency = 1;
    u148.ZIndex = 1;
    u148.Parent = ScreenGui;
    local Frame = Instance.new("Frame");
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.BackgroundColor3 = Color3.new(0, 0, 0);
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = 2;
    Frame.Parent = ScreenGui;
    ScreenGui.Parent = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui");
    task.delay(16, function() -- Line: 456
        -- upvalues: ScreenGui (copy)
        ScreenGui:Destroy();
    end);

    local function shade(p149, p150) -- Line: 458
        -- upvalues: u130 (copy), u148 (copy)
        u130.tween(u148, p150, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, {
            ImageTransparency = p149
        });
    end;

    local function cameraEmit(p151) -- Line: 461
        -- upvalues: u133 (ref), u130 (copy)
        local v152 = u133 and u133:FindFirstChild(p151);

        if v152 then
            u130.emit(v152);
        end;
    end;

    local function hit(u153) -- Line: 465
        -- upvalues: u130 (copy), u132 (copy), Color3_fromRGB_ret3 (ref)
        return function() -- Line: 466
            -- upvalues: u130 (ref), u132 (ref), u153 (copy), Color3_fromRGB_ret3 (ref)
            u130.emit(u132.Hits[u153]);
            u130.freeze(u132.Hits[u153], 0.3, 0.3, 0.1);
            u130.flash(1, Color3_fromRGB_ret3, 0.25, 0.2, 0.5);
            u130.shake(0.4, 0.12);
        end;
    end;

    local u154 = nil;
    local u155 = {};
    local v156 = {};
    local u157 = "H1";
    v156[1], v156[2] = 1308, function() -- Line: 466
    -- upvalues: u130 (copy), u132 (copy), u157 (copy), Color3_fromRGB_ret3 (ref)
    u130.emit(u132.Hits[u157]);
    u130.freeze(u132.Hits[u157], 0.3, 0.3, 0.1);
    u130.flash(1, Color3_fromRGB_ret3, 0.25, 0.2, 0.5);
    u130.shake(0.4, 0.12);
end;
    local v158 = {};
    local u159 = "H2";
    v158[1], v158[2] = 1518, function() -- Line: 466
    -- upvalues: u130 (copy), u132 (copy), u159 (copy), Color3_fromRGB_ret3 (ref)
    u130.emit(u132.Hits[u159]);
    u130.freeze(u132.Hits[u159], 0.3, 0.3, 0.1);
    u130.flash(1, Color3_fromRGB_ret3, 0.25, 0.2, 0.5);
    u130.shake(0.4, 0.12);
end;
    local v160 = {};
    local u161 = "H3";
    v160[1], v160[2] = 1710, function() -- Line: 466
    -- upvalues: u130 (copy), u132 (copy), u161 (copy), Color3_fromRGB_ret3 (ref)
    u130.emit(u132.Hits[u161]);
    u130.freeze(u132.Hits[u161], 0.3, 0.3, 0.1);
    u130.flash(1, Color3_fromRGB_ret3, 0.25, 0.2, 0.5);
    u130.shake(0.4, 0.12);
end;
    u155[1], u155[2], u155[3], u155[4], u155[5], u155[6], u155[7], u155[8], u155[9], u155[10], u155[11], u155[12], u155[13], u155[14], u155[15], u155[16] = { 0, function() -- Line: 476
        -- upvalues: u130 (copy), Players (ref), u145 (copy), u132 (copy)
        local v162 = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui");
        local shared_sfx_ret = shared.sfx({
            Volume = 2,
            RollOffMaxDistance = 120,
            SoundId = "rbxassetid://" .. 83662177929705,
            Parent = v162
        });
        shared_sfx_ret:Play();
        u130.sound = shared_sfx_ret;
        u130.flash(0.5, Color3.fromRGB(255, 199, 87), 0.1, 0.5, 1.5);
        u130.emit(u145.E);
        u130.emit(u145.E2);
        u130.emit(u132.Area1.Screen1);
    end }, { 6, function() -- Line: 483
        -- upvalues: u133 (ref), u130 (copy)
        local v163 = u133 and u133:FindFirstChild("C");

        if v163 then
            u130.emit(v163);
        end;
    end }, { 36, function() -- Line: 484
        -- upvalues: u130 (copy), Frame (copy)
        u130.tween(Frame, 0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, {
            BackgroundTransparency = 1
        });
    end }, { 144, function() -- Line: 487
        -- upvalues: u130 (copy), u148 (copy)
        u130.tween(u148, 0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, {
            ImageTransparency = 0
        });
    end }, { 240, function() -- Line: 488
        -- upvalues: u132 (copy), each (ref), u130 (copy), u139 (copy), Torso (copy), Color3_fromRGB_ret (ref), CFrame_new_ret2 (copy), Kit (ref), Color3_new_ret (ref), folder (copy)
        local u164 = true;
        each(u132.Area1.Beams, "Beam", function(p165) -- Line: 58
            -- upvalues: u164 (copy)
            p165.Enabled = u164;
        end);
        u130.rocks(u132.RocksArea, 50);
        u130.highlight(u139, 1, Color3.new(0, 0, 0), Color3.fromRGB(255, 0, 0), "Out", 0);
        u130.light(Torso, Color3_fromRGB_ret, 1.5, 11);
        u130.lightning((CFrame_new_ret2 * CFrame.new(0, 0, -3)).Position, 5, 7, 5, 20, 1, Kit.Trail);
        u130.flash(1, Color3_new_ret, 0.23, 0.2, 1.2);
        local v166 = Kit.WindUp:Clone();
        v166.CFrame = CFrame_new_ret2 * CFrame.new(0, 0, -1.746);
        v166.Parent = folder;
        u130.emit(v166);
        u130.track(v166, 3);
        u130.meshBurst("WindUp", CFrame_new_ret2);
        u130.emit(u132.Area1);
        u130.emit(u132.Area2);
        local u167 = true;
        each(u132.Area1.Hole, "ParticleEmitter", function(p168) -- Line: 58
            -- upvalues: u167 (copy)
            p168.Enabled = u167;
        end);
        local u169 = true;
        each(u132.Area2.a, "Beam", function(p170) -- Line: 58
            -- upvalues: u169 (copy)
            p170.Enabled = u169;
        end);
        u130.shake(0.4, 0.25);
    end }, { 258, function() -- Line: 507
        -- upvalues: u130 (copy), u148 (copy)
        u130.tween(u148, 0.03333333333333333, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, {
            ImageTransparency = 1
        });
    end }, { 270, function() -- Line: 508
        -- upvalues: u130 (copy), u148 (copy)
        u130.tween(u148, 0.617, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, {
            ImageTransparency = 0.2
        });
    end }, { 492, function() -- Line: 509
        -- upvalues: u130 (copy), u148 (copy)
        u130.tween(u148, 0.6, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, {
            ImageTransparency = 1
        });
    end }, { 576, function() -- Line: 510
        -- upvalues: u147 (copy), each (ref), u130 (copy), u139 (copy), u132 (copy)
        local u171 = true;
        each(u147.Beams, "Beam", function(p172) -- Line: 58
            -- upvalues: u171 (copy)
            p172.Enabled = u171;
        end);
        u130.highlight(u139["Right Arm"], 0.75, Color3.fromRGB(255, 19, 19), Color3.fromRGB(255, 30, 30), "In", 0.7);
        local u173 = false;
        each(u132.Area1, "ParticleEmitter", function(p174) -- Line: 58
            -- upvalues: u173 (copy)
            p174.Enabled = u173;
        end);
        local u175 = true;
        each(u147.Other.X, "ParticleEmitter", function(p176) -- Line: 58
            -- upvalues: u175 (copy)
            p176.Enabled = u175;
        end);
        u130.swarm(u147);
        u130.shake(0.07, 0.6);
    end }, { 708, function() -- Line: 518
        -- upvalues: u130 (copy), u148 (copy)
        u130.tween(u148, 0.35, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, {
            ImageTransparency = 0.2
        });
    end }, { 858, function() -- Line: 519
        -- upvalues: u148 (copy), u130 (copy), u147 (copy), each (ref), u132 (copy), u133 (ref), Color3_fromRGB_ret2 (ref)
        u148.ImageTransparency = 1;
        u130.tween(u148, 0.633, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, {
            ImageTransparency = 0.2
        });
        local u177 = false;
        each(u147.Beams, "Beam", function(p178) -- Line: 58
            -- upvalues: u177 (copy)
            p178.Enabled = u177;
        end);
        local u179 = false;
        each(u132.Area2.a, "Beam", function(p180) -- Line: 58
            -- upvalues: u179 (copy)
            p180.Enabled = u179;
        end);
        u130.light(u147, Color3.fromRGB(255, 176, 48), 0.5, 7);
        u130.emit(u147.Other.Burst);
        local v181 = u133 and u133:FindFirstChild("D");

        if v181 then
            u130.emit(v181);
        end;

        u147["a" .. 1]:Emit(2);
        u147["a" .. 2]:Emit(2);
        u147["a" .. 3]:Emit(2);
        u147["a" .. 4]:Emit(2);
        u147["a" .. 5]:Emit(2);
        local u182 = false;
        each(u147.Other.X, "ParticleEmitter", function(p183) -- Line: 58
            -- upvalues: u182 (copy)
            p183.Enabled = u182;
        end);
        u130.flash(0.5, Color3_fromRGB_ret2, 1, 0.5, 1.5);
        local u184 = false;
        each(u132.Area1.Beams, "Beam", function(p185) -- Line: 58
            -- upvalues: u184 (copy)
            p185.Enabled = u184;
        end);
        u130.shake(0.4, 0.12);
    end }, { 1104, function() -- Line: 533
        -- upvalues: u133 (ref), u130 (copy), Color3_new_ret (ref)
        local v186 = u133 and u133:FindFirstChild("P1");

        if v186 then
            u130.emit(v186);
        end;

        u130.flash(1, Color3_new_ret, 0.23, 0.2, 1.2);
    end }, v156, v158, { 1620, function() -- Line: 539
        -- upvalues: u133 (ref), u130 (copy)
        local v187 = u133 and u133:FindFirstChild("P3");

        if not v187 then
            return;
        end;

        v187.CFrame = CFrame.new(0, 0.014, -0.525) * CFrame.Angles(0, 0, 1.5707963267948966);
        u130.emit(v187);
    end }, v160;
    local v188 = {};
    local u189 = "H4";
    v188[1], v188[2] = 1890, function() -- Line: 466
    -- upvalues: u130 (copy), u132 (copy), u189 (copy), Color3_fromRGB_ret3 (ref)
    u130.emit(u132.Hits[u189]);
    u130.freeze(u132.Hits[u189], 0.3, 0.3, 0.1);
    u130.flash(1, Color3_fromRGB_ret3, 0.25, 0.2, 0.5);
    u130.shake(0.4, 0.12);
end;
    u155[17], u155[18], u155[19], u155[20], u155[21], u155[22], u155[23], u155[24] = { 1830, function() -- Line: 546
        -- upvalues: u133 (ref)
        local v190 = u133 and u133:FindFirstChild("P3");

        if v190 then
            v190:Destroy();
        end;
    end }, { 1854, function() -- Line: 550
        -- upvalues: u130 (copy), u137 (copy), NumberSequence_new_ret (ref), Transparency (copy)
        local u191 = nil;
        u130.step(function(p192) -- Line: 552
            -- upvalues: u137 (ref), u191 (ref), NumberSequence_new_ret (ref), Transparency (ref)
            local v193 = math.floor(p192 / 0.1 * #u137) + 1;
            local math_clamp_ret = math.clamp(v193, 1, #u137);

            if math_clamp_ret ~= u191 then
                if u191 then
                    u137[u191].Transparency = NumberSequence_new_ret;
                end;

                u137[math_clamp_ret].Transparency = Transparency;
                u191 = math_clamp_ret;
            end;

            return p192 >= 0.1;
        end);
    end }, v188, { 1926, function() -- Line: 563
        -- upvalues: u137 (copy), u130 (copy)
        for i, v in ipairs(u137) do
            if i < #u137 then
                v:Destroy();
            else
                u130.beamFade(v, 0.4);
            end;
        end;
    end }, { 2070, function() -- Line: 568
        -- upvalues: u130 (copy), Color3_fromRGB_ret3 (ref), u154 (ref), Kit (ref), Torso (copy), PrimaryPart (copy)
        u130.flash(1, Color3_fromRGB_ret3, 0.2, 0.1, 0.2);
        u154 = Kit.C:Clone();
        u154.Parent = Torso;
        u130.emit(u154);
        u130.meshBurst("Up", PrimaryPart.CFrame);
        u130.shake(0.07, 0.8);
    end }, { 2370, function() -- Line: 576
        -- upvalues: Kit (ref), CFrame_new_ret2 (copy), u130 (copy), Color3_fromRGB_ret3 (ref)
        local v194 = Kit.BurstFX:Clone();
        v194.Parent = workspace.Terrain;
        v194.WorldCFrame = CFrame_new_ret2 * Kit.BurstFX.CFrame;
        u130.emit(v194);
        u130.track(v194, 3);
        u130.flash(1, Color3_fromRGB_ret3, 0.25, 0.2, 0.5);
        u130.shake(0.7, 0.2);
    end }, { 2724, function() -- Line: 585
        -- upvalues: u130 (copy), u132 (copy), u133 (ref), CFrame_new_ret2 (copy), Kit (ref), u154 (ref), each (ref), Color3_fromRGB_ret2 (ref), u139 (copy), u147 (copy)
        u130.emit(u132.AuraBurst);
        u130.freeze(u132.AuraBurst, 1.2, 0.5, 0.2);
        local v195 = u133 and u133:FindFirstChild("End");

        if v195 then
            u130.emit(v195);
        end;

        u130.lightning((CFrame_new_ret2 * CFrame.new(0, 11, 0)).Position, 6, 6, 3, 7, 1, Kit.Trail);

        if u154 then
            local u196 = false;
            each(u154, "ParticleEmitter", function(p197) -- Line: 58
                -- upvalues: u196 (copy)
                p197.Enabled = u196;
            end);
        end;

        u130.flash(0.75, Color3_fromRGB_ret2, 1, 0.5, 1.5);

        if not u139:FindFirstChild("ArmAura") then
            local v198 = Kit.ArmAura:Clone();
            local LA = v198.LA;
            local CFrame2 = u139["Left Arm"].CFrame;
            v198.RA.CFrame = u139["Right Arm"].CFrame;
            LA.CFrame = CFrame2;
            local Attach = v198.LA.Attach;
            local v199 = u139["Left Arm"];
            v198.RA.Attach.Part0 = u147;
            Attach.Part0 = v199;
            v198.Parent = u139;
            each(v198, "ParticleEmitter", function(p200) -- Line: 597
                p200:Emit(1);
            end);
        end;

        u130.shake(0.9, 0.25);
    end }, { 3318, function() -- Line: 601
        -- upvalues: u130 (copy), Frame (copy)
        u130.tween(Frame, 0.817, Enum.EasingStyle.Sine, Enum.EasingDirection.In, {
            BackgroundTransparency = 0
        });
    end };
    local u201 = 1;

    local function u204(p202) -- Line: 300
        -- upvalues: u155 (copy), u201 (ref)
        while u155[u201] and u155[u201][1] <= p202 do
            local v203 = u155[u201][2];
            u201 = u201 + 1;
            local success, result = pcall(v203);

            if not success then
                warn("[Immortal Weapon] " .. tostring(result));
            end;
        end;
    end;

    function v135.setCamera(p205) -- Line: 606
        -- upvalues: u134 (ref), Kit (ref), u133 (ref)
        if p205 then
            p205 = p205:FindFirstChild("Camera");
        end;

        if not p205 or u134 then
            return;
        end;

        for _, child in ipairs(Kit.CameraFX:GetChildren()) do
            child:Clone().Parent = p205;
        end;

        u133 = p205;
    end;

    function v135.update(p206) -- Line: 615
        -- upvalues: u134 (ref), u143 (copy), u141 (copy), u204 (copy), u130 (copy)
        if u134 then
            return;
        end;

        if math.abs(u143.TimePosition - p206) > 0.04 and p206 < u143.Length - 0.05 then
            u143.TimePosition = p206;
        end;

        if p206 < 1 then
            for _, v in ipairs(u141) do
                if v[2].Transparency ~= v[1].Transparency then
                    v[2].Transparency = v[1].Transparency;
                end;
            end;
        end;

        u204(p206 * 360);
        u130.update();
    end;

    function v135.stop(p207) -- Line: 629
        -- upvalues: u134 (ref), u144 (copy), Frame (copy), endSound (ref), u130 (copy), u131 (copy), OnReturn (copy), u148 (copy), TweenService (ref), ScreenGui (copy)
        if u134 then
            return;
        end;

        u134 = true;

        if u144 then
            u144:Disconnect();
        end;

        local v208 = p207 >= 9.2;

        if v208 then
            Frame.BackgroundTransparency = 0;
        else
            endSound(u130);
        end;

        u130.destroy();

        for i, v in pairs(u131) do
            if i.Density == 0 then
                i.Density = v;
            end;
        end;

        OnReturn(v208);

        if not v208 then
            ScreenGui:Destroy();

            return;
        end;

        u148:Destroy();
        TweenService:Create(Frame, TweenInfo.new(0.25), {
            BackgroundTransparency = 1
        }):Play();
        task.delay(0.3, function() -- Line: 647
            -- upvalues: ScreenGui (ref)
            ScreenGui:Destroy();
        end);
    end;

    return v135;
end;

function v1.bystander(p209) -- Line: 656
    -- upvalues: newContext (copy), Kit (copy), each (copy), endSound (copy)
    local Char = p209.Char;
    local Root = p209.Root;
    local Track = p209.Track;
    local u210 = newContext();
    local folder = u210.folder;
    local v211 = {};
    local u212 = {};
    local u213 = false;
    local u214 = Char:FindFirstChild("Right Arm");
    local Torso = Char:FindFirstChild("Torso");
    local u215 = nil;
    local u216 = nil;
    local u217 = nil;
    local u218 = nil;

    local function strike(u219) -- Line: 664
        -- upvalues: u217 (ref), u210 (copy)
        return function() -- Line: 665
            -- upvalues: u217 (ref), u210 (ref), u219 (copy)
            if not u217 then
                return;
            end;

            u210.emit(u217[u219]);
            u210.freeze(u217[u219], 0.3, 0.3, 0.1);
        end;
    end;

    local v233 = {
        ["40"] = function() -- Line: 673
            -- upvalues: Root (copy), Kit (ref), folder (copy), u210 (copy)
            local CFrame2 = Root.CFrame;
            local v220 = CFrame2.LookVector * Vector3.new(1, 0, 1);
            local CFrame_lookAlong_ret = CFrame.lookAlong(CFrame2.Position, v220.Magnitude > 0.001 and v220.Unit or Vector3.new(0, 0, -1));
            local v221 = Kit.WindUp:Clone();
            v221.CFrame = CFrame_lookAlong_ret * CFrame.new(0, 0, -1.746);
            v221.Parent = folder;
            u210.emit(v221);
            u210.track(v221, 4);
            u210.meshBurst("WindUp", CFrame_lookAlong_ret);
        end,

        ["96"] = function() -- Line: 682
            -- upvalues: u216 (ref), Kit (ref), u214 (copy), folder (copy), each (ref), u210 (copy)
            local v222 = u214;
            local v223 = Kit.RA:Clone();
            v223.CFrame = v222.CFrame;
            v223.Attach.Part0 = v222;
            v223.Parent = folder;
            u216 = v223;
            local u224 = true;
            each(u216.Beams, "Beam", function(p225) -- Line: 58
                -- upvalues: u224 (copy)
                p225.Enabled = u224;
            end);
            u210.highlight(u214, 0.75, Color3.fromRGB(255, 19, 19), Color3.fromRGB(255, 30, 30), "In", 0.7);
            local u226 = true;
            each(u216.Other.X, "ParticleEmitter", function(p227) -- Line: 58
                -- upvalues: u226 (copy)
                p227.Enabled = u226;
            end);
            u210.swarm(u216);
        end,

        ["143"] = function() -- Line: 689
            -- upvalues: u216 (ref), each (ref), u210 (copy)
            if not u216 then
                return;
            end;

            local u228 = false;
            each(u216.Beams, "Beam", function(p229) -- Line: 58
                -- upvalues: u228 (copy)
                p229.Enabled = u228;
            end);
            u210.light(u216, Color3.fromRGB(255, 176, 48), 0.5, 7);
            u210.emit(u216.Other.Burst);
            u216["a" .. 1]:Emit(2);
            u216["a" .. 2]:Emit(2);
            u216["a" .. 3]:Emit(2);
            u216["a" .. 4]:Emit(2);
            u216["a" .. 5]:Emit(2);
            local u230 = false;
            each(u216.Other.X, "ParticleEmitter", function(p231) -- Line: 58
                -- upvalues: u230 (copy)
                p231.Enabled = u230;
            end);
        end,

        ["218"] = function() -- Line: 697
            -- upvalues: u217 (ref), Kit (ref), Root (copy), folder (copy), u210 (copy)
            u217 = Kit.Stage.Hits:Clone();
            u217.Anchored = false;
            u217.CFrame = Root.CFrame * Kit.Stage.Hits.CFrame;
            local Motor6D = Instance.new("Motor6D");
            Motor6D.C0 = Kit.Stage.Hits.CFrame;
            Motor6D.Part0 = Root;
            Motor6D.Part1 = u217;
            Motor6D.Parent = u217;
            u217.Parent = folder;
            local u232 = "H1";
            (function() -- Line: 665
                -- upvalues: u217 (ref), u210 (ref), u232 (copy)
                if not u217 then
                    return;
                end;

                u210.emit(u217[u232]);
                u210.freeze(u217[u232], 0.3, 0.3, 0.1);
            end)();
        end
    };
    local u234 = "H2";

    v233["253"] = function() -- Line: 665
        -- upvalues: u217 (ref), u210 (copy), u234 (copy)
        if not u217 then
            return;
        end;

        u210.emit(u217[u234]);
        u210.freeze(u217[u234], 0.3, 0.3, 0.1);
    end;

    local u235 = "H3";

    v233["285"] = function() -- Line: 665
        -- upvalues: u217 (ref), u210 (copy), u235 (copy)
        if not u217 then
            return;
        end;

        u210.emit(u217[u235]);
        u210.freeze(u217[u235], 0.3, 0.3, 0.1);
    end;

    local u236 = "H4";

    v233["315"] = function() -- Line: 665
        -- upvalues: u217 (ref), u210 (copy), u236 (copy)
        if not u217 then
            return;
        end;

        u210.emit(u217[u236]);
        u210.freeze(u217[u236], 0.3, 0.3, 0.1);
    end;

    v233["345"] = function() -- Line: 711
        -- upvalues: u218 (ref), Kit (ref), Torso (copy), u210 (copy), Root (copy)
        u218 = Kit.C:Clone();
        u218.Parent = Torso;
        u210.track(u218);
        u210.emit(u218);
        u210.meshBurst("Up", Root.CFrame);
    end;

    v233["395"] = function() -- Line: 718
        -- upvalues: Kit (ref), Root (copy), u210 (copy)
        local v237 = Kit.BurstFX:Clone();
        v237.Parent = workspace.Terrain;
        local CFrame2 = Root.CFrame;
        local v238 = CFrame2.LookVector * Vector3.new(1, 0, 1);
        v237.WorldCFrame = CFrame.lookAlong(CFrame2.Position, v238.Magnitude > 0.001 and v238.Unit or Vector3.new(0, 0, -1)) * Kit.BurstFX.CFrame;
        u210.emit(v237);
        u210.track(v237, 4);
    end;

    v233["454"] = function() -- Line: 725
        -- upvalues: Kit (ref), Root (copy), folder (copy), u210 (copy), u215 (ref), each (ref), u218 (ref)
        local v239 = Kit.Stage.AuraBurst:Clone();
        local CFrame2 = Root.CFrame;
        local v240 = CFrame2.LookVector * Vector3.new(1, 0, 1);
        v239.CFrame = CFrame.lookAlong(CFrame2.Position, v240.Magnitude > 0.001 and v240.Unit or Vector3.new(0, 0, -1)) * Kit.Stage.AuraBurst.CFrame;
        v239.Parent = folder;
        u210.emit(v239);
        u210.freeze(v239, 1.2, 0.5, 0.2);
        u210.track(v239, 4.5);

        if u215 then
            local u241 = false;
            each(u215, "ParticleEmitter", function(p242) -- Line: 58
                -- upvalues: u241 (copy)
                p242.Enabled = u241;
            end);
            each(u215, "Beam", function(p243) -- Line: 734
                -- upvalues: u210 (ref)
                u210.beamFade(p243, 0.2);
            end);
        end;

        if u218 then
            local u244 = false;
            each(u218, "ParticleEmitter", function(p245) -- Line: 58
                -- upvalues: u244 (copy)
                p245.Enabled = u244;
            end);
        end;
    end;

    for i, v in pairs(v233) do
        local MarkerReachedSignal = Track:GetMarkerReachedSignal(i);
        table.insert(u212, MarkerReachedSignal:Connect(function() -- Line: 740
            -- upvalues: u213 (ref), v (copy)
            if u213 then
                return;
            end;

            local success, result = pcall(v);

            if not success then
                warn("[Immortal Weapon] " .. tostring(result));
            end;
        end));
    end;

    local shared_sfx_ret = shared.sfx({
        Volume = 4,
        RollOffMaxDistance = 120,
        SoundId = "rbxassetid://" .. 83662177929705,
        Parent = Torso
    });
    shared_sfx_ret:Play();
    u210.sound = shared_sfx_ret;
    local Head = Char.Head;
    local v246 = Kit.HeadFX:Clone();
    v246.CFrame = Head.CFrame;
    v246.Attach.Part0 = Head;
    v246.Parent = folder;
    u215 = v246;
    u210.emit(u215.E);
    u210.emit(u215.E2);

    function v211.update() -- Line: 752
        -- upvalues: u210 (copy)
        u210.update();
    end;

    function v211.stop(p247) -- Line: 756
        -- upvalues: u213 (ref), u212 (copy), endSound (ref), u210 (copy), u216 (ref), u217 (ref), u215 (ref)
        if u213 then
            return;
        end;

        u213 = true;

        for _, v in ipairs(u212) do
            v:Disconnect();
        end;

        if p247 < 9.2 then
            endSound(u210);
            u210.destroy();

            return;
        end;

        if u216 then
            u216:Destroy();
        end;

        if u217 then
            u217:Destroy();
        end;

        if u215 then
            u215:Destroy();
        end;

        task.delay(2.5, u210.destroy);
    end;

    return v211;
end;

v1.RETURN_PITCH = -0.2617993877991494;

return v1;