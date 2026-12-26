-- ModuleScript: EffectAfterImage
-- Path: ReplicatedStorage/Resources/Zombie/CutThroughFX/VoidEmitter/EffectAfterImage

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local EffectMath = require(script.Parent.EffectMath);
local Get = require(script.Parent.Runtime.Attributes).Get;
local u1 = {
    Kit = nil,
    Defaults = {
        Mode = "Model",
        Interval = 0.035,
        Transparency = 0.5,
        DisappearTime = 0.5,
        SizeScale = 0.91,
        Color = ColorSequence.new(Color3.fromRGB(209, 93, 255), Color3.fromRGB(116, 255, 114)),
        Material = Enum.Material.Neon
    },
    Modes = { "Viewport", "Model" }
};
local Defaults = u1.Defaults;

local function settings(p2) -- Line: 23
    -- upvalues: Get (copy), Defaults (copy), EffectMath (copy)
    local v3 = Get(p2, "Material");
    local v4 = {
        viewport = (Get(p2, "Mode") or Defaults.Mode) == "Viewport",
        interval = math.max(0.016666666666666666, EffectMath.Number(p2, "Interval", Defaults.Interval)),
        transparency = EffectMath.Number(p2, "Transparency", Defaults.Transparency),
        disappear = math.max(0.01, EffectMath.Number(p2, "DisappearTime", Defaults.DisappearTime)),
        color = EffectMath.Gradient(p2, "Color", Defaults.Color, "StartColor", "FinalColor"),
        scale = math.max(0.01, EffectMath.Number(p2, "SizeScale", Defaults.SizeScale))
    };

    if typeof(v3) ~= "EnumItem" or (v3.EnumType ~= Enum.Material or not v3) then
        v3 = Defaults.Material;
    end;

    v4.material = v3;

    return v4;
end;

function u1.Window(p5, p6) -- Line: 36
    -- upvalues: EffectMath (copy), Get (copy)
    local v7 = EffectMath.Sample(Get(p5, "Duration"), 0, 1, p6);
    local v8 = EffectMath.Sample(Get(p5, "EffectDuration"), 0, v7, p6);

    return math.clamp(v8, 0.01, 600);
end;

function u1.Duration(p9, p10) -- Line: 40
    -- upvalues: u1 (copy), EffectMath (copy), Defaults (copy)
    local v11 = u1.Window(p9, p10) + math.max(0.01, EffectMath.Number(p9, "DisappearTime", Defaults.DisappearTime));

    return math.clamp(v11, 0.01, 600);
end;

function u1.Faded(p12) -- Line: 43
    local afterImage = p12.afterImage;

    return afterImage == nil and true or #afterImage.live == 0;
end;

local function targetOf(p13) -- Line: 49
    -- upvalues: u1 (copy)
    local v14 = u1.Kit.Target(p13);

    if v14 == workspace then
        v14 = p13.Parent;
    end;

    if v14 and v14:IsA("Attachment") then
        v14 = v14.Parent;
    end;

    if v14 and (v14 ~= workspace and v14 ~= game) then
        return v14;
    end;

    return nil;
end;

local function shown(p15) -- Line: 57
    local v16;

    if p15.Parent == nil or p15.Transparency >= 1 then
        v16 = false;
    else
        v16 = p15.LocalTransparencyModifier < 1;
    end;

    return v16;
end;

local function setOf(p17) -- Line: 61
    local v18 = {};

    for _, v in p17 do
        v18[v] = true;
    end;

    return v18;
end;

local function shapesOf(p19) -- Line: 67
    local v20 = {};

    for _, v in p19 do
        local v21 = v:FindFirstChildWhichIsA("DataModelMesh");
        local v22;

        if v21 then
            v22 = v21:IsA("SpecialMesh") and v21.MeshType.Name .. "|" .. v21.MeshId or (v21.ClassName or false);
        else
            v22 = false;
        end;

        v20[v] = v22;
    end;

    return v20;
end;

local function partsOf(p23) -- Line: 76
    local u24 = {};

    if not p23 then
        return u24;
    end;

    local function consider(p25) -- Line: 79
        -- upvalues: u24 (copy)
        if #u24 < 120 and (p25:IsA("BasePart") and p25.Name ~= "HumanoidRootPart") then
            table.insert(u24, p25);
        end;
    end;

    if #u24 < 120 and (p23:IsA("BasePart") and p23.Name ~= "HumanoidRootPart") then
        table.insert(u24, p23);
    end;

    for _, descendant in p23:GetDescendants() do
        if #u24 < 120 and (descendant:IsA("BasePart") and descendant.Name ~= "HumanoidRootPart") then
            table.insert(u24, descendant);
        end;
    end;

    return u24;
end;

local function cloneOf(p26) -- Line: 87
    local Archivable = p26.Archivable;

    if not Archivable then
        p26.Archivable = true;
    end;

    local v27 = p26:Clone();

    if not Archivable then
        p26.Archivable = false;
    end;

    return v27;
end;

local function copyOf(p28, p29) -- Line: 96
    local Archivable = p28.Archivable;

    if not Archivable then
        p28.Archivable = true;
    end;

    local v30 = p28:Clone();

    if not Archivable then
        p28.Archivable = false;
    end;

    if not v30 then
        return nil;
    end;

    for _, child in v30:GetChildren() do
        if not p29(child) then
            child:Destroy();
        end;
    end;

    v30.Anchored = true;
    v30.CanCollide = false;
    v30.CanTouch = false;
    v30.CanQuery = false;
    v30.CastShadow = false;
    v30.Massless = true;
    v30.Locked = true;
    v30.Archivable = false;

    return v30;
end;

local function shapeOnly(p31) -- Line: 107
    return p31:IsA("DataModelMesh");
end;

local function newGhost(p32, p33, p34, p35) -- Line: 109
    -- upvalues: copyOf (copy), shapeOnly (copy)
    local v36 = copyOf(p32, shapeOnly);

    if not v36 then
        return nil;
    end;

    local v37 = v36:FindFirstChildWhichIsA("SpecialMesh");

    if v37 then
        v37.TextureId = "";
        v37.VertexColor = Vector3.new(1, 1, 1);
    end;

    if v36:IsA("MeshPart") then
        v36.TextureID = "";
    elseif v36:IsA("UnionOperation") then
        v36.UsePartColor = true;
    end;

    v36.Material = p33.material;
    v36.Parent = p34;
    local v38 = p32:FindFirstChildWhichIsA("SpecialMesh");
    local v39 = {
        ghost = v36
    };

    if not (v37 and (v37.MeshType == Enum.MeshType.FileMesh and (v38 and v37))) then
        v37 = nil;
    end;

    v39.mesh = v37;
    v39.source = v38;
    v39.shapedBy = p35;

    return v39;
end;

local u53 = {
    snapshot = function(p40, p41) -- Line: 128, Name: snapshot
        -- upvalues: partsOf (copy), shapesOf (copy), newGhost (copy), EffectMath (copy)
        if p40.stale then
            p40.stale = false;
            p40.parts = partsOf(p40.target);
            local v42 = {};

            for _, v in p40.parts do
                v42[v] = true;
            end;

            p40.partSet = v42;
            p40.shapes = shapesOf(p40.parts);

            for i, v in p40.pools do
                if not (p40.partSet[i] and (not v[1] or v[1].shapedBy == p40.shapes[i])) then
                    for _, v2 in v do
                        v2.ghost:Destroy();
                    end;

                    p40.pools[i] = nil;
                end;
            end;
        end;

        local config = p40.config;

        for _, v in p40.parts do
            local v43;

            if v.Parent == nil or v.Transparency >= 1 then
                v43 = false;
            else
                v43 = v.LocalTransparencyModifier < 1;
            end;

            if v43 then
                local v44 = p40.pools[v];

                if v44 then
                    v44 = table.remove(v44);
                end;

                local v45 = v44 or newGhost(v, config, p40.holder, p40.shapes[v]);

                if v45 then
                    local ghost = v45.ghost;
                    ghost.Size = v.Size * config.scale;

                    if v45.mesh then
                        v45.mesh.Scale = v45.source.Scale * config.scale;
                    end;

                    ghost.CFrame = v.CFrame;
                    ghost.Color = EffectMath.ColorAt(config.color, 0);
                    ghost.Transparency = config.transparency;
                    v45.part = v;
                    v45.birth = p41;
                    table.insert(p40.live, v45);
                end;
            end;
        end;
    end,

    fade = function(p46, p47, p48) -- Line: 160, Name: fade
        -- upvalues: EffectMath (copy)
        local config = p46.config;
        p47.ghost.Color = EffectMath.ColorAt(config.color, p48);
        p47.ghost.Transparency = config.transparency + (1 - config.transparency) * p48;
    end,

    retire = function(p49, p50) -- Line: 165, Name: retire
        if not p49.partSet[p50.part] or p50.shapedBy ~= p49.shapes[p50.part] then
            p50.ghost:Destroy();

            return;
        end;

        p50.ghost.Transparency = 1;
        local v51 = p49.pools[p50.part];

        if not v51 then
            v51 = {};
            p49.pools[p50.part] = v51;
        end;

        table.insert(v51, p50);
    end,

    material = function(p52) -- Line: 172, Name: material
        for _, v in p52.pools do
            for _, v2 in v do
                v2.ghost.Material = p52.config.material;
            end;
        end;

        for _, v in p52.live do
            v.ghost.Material = p52.config.material;
        end;
    end
};

local function screenHost() -- Line: 178
    -- upvalues: RunService (copy), Players (copy)
    if not RunService:IsRunning() then
        local success, result = pcall(function() -- Line: 183
            return game:GetService("CoreGui");
        end);

        return success and result and result or nil;
    end;

    local LocalPlayer = Players.LocalPlayer;

    if LocalPlayer then
        LocalPlayer = LocalPlayer:FindFirstChildOfClass("PlayerGui");
    end;

    return LocalPlayer;
end;

local function newScreen() -- Line: 187
    local ViewportAfterImage = script:FindFirstChild("ViewportAfterImage");
    local v54;

    if ViewportAfterImage and ViewportAfterImage:IsA("ScreenGui") then
        local Archivable = ViewportAfterImage.Archivable;

        if not Archivable then
            ViewportAfterImage.Archivable = true;
        end;

        local v55 = ViewportAfterImage:Clone();

        if not Archivable then
            ViewportAfterImage.Archivable = false;
        end;

        v54 = v55 or nil;
    else
        v54 = nil;
    end;

    local v56;

    if v54 then
        v56 = v54:FindFirstChild("ViewportFrame");
    else
        v56 = v54;
    end;

    if v56 and v56:IsA("ViewportFrame") then
        return v54, v56;
    end;

    if v54 then
        v54:Destroy();
    end;

    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "ViewportAfterImage";
    ScreenGui.IgnoreGuiInset = true;
    local ViewportFrame = Instance.new("ViewportFrame");
    local UDim2_fromScale_ret = UDim2.fromScale(1, 1);
    ViewportFrame.Name = "ViewportFrame";
    ViewportFrame.Size = UDim2_fromScale_ret;
    ViewportFrame.BackgroundTransparency = 1;
    ViewportFrame.Visible = false;
    ViewportFrame.Parent = ScreenGui;

    return ScreenGui, ViewportFrame;
end;

local function stripped(p57) -- Line: 201
    return p57:IsA("LuaSourceContainer") or p57:IsA("Sound") or (p57:IsA("ParticleEmitter") or p57:IsA("AnimationClip") or p57.Name == "BallDisplay");
end;

local function animationData(p58) -- Line: 209
    return p58:IsA("AnimationClip") or p58:FindFirstAncestorWhichIsA("AnimationClip") ~= nil;
end;

local function viewportSize(p59) -- Line: 213
    local v60 = 0;

    for _, descendant in p59:GetDescendants() do
        if not (descendant:IsA("LuaSourceContainer") or (descendant:IsA("Sound") or descendant:IsA("ParticleEmitter") or (descendant:IsA("AnimationClip") or descendant.Name == "BallDisplay")) or descendant:FindFirstAncestorWhichIsA("AnimationClip")) then
            v60 = v60 + 1;
        end;
    end;

    return v60;
end;

local function link(p61, p62, p63) -- Line: 223
    -- upvalues: link (copy)
    if p61:IsA("BasePart") then
        table.insert(p63, {
            source = p61,
            copy = p62
        });
    end;

    local Children = p62:GetChildren();
    local v64 = 1;

    for _, child in p61:GetChildren() do
        if child.Archivable then
            local v65 = Children[v64];
            v64 = v64 + 1;

            if not (not v65 or v65.ClassName ~= child.ClassName or (child:IsA("LuaSourceContainer") or (child:IsA("Sound") or child:IsA("ParticleEmitter") or (child:IsA("AnimationClip") or child.Name == "BallDisplay")))) then
                link(child, v65, p63);
            end;
        end;
    end;
end;

local function animationOnly(p66) -- Line: 241
    if p66:IsA("BasePart") or not p66:FindFirstChildWhichIsA("AnimationClip", true) then
        return false;
    end;

    return p66:FindFirstChildWhichIsA("BasePart", true) == nil;
end;

local function cleanCopy(p67, p68) -- Line: 248
    -- upvalues: link (copy)
    if p67:IsA("Model") then
        local Model = Instance.new("Model");
        Model.Name = p67.Name;

        for _, child in p67:GetChildren() do
            if child.Archivable and not (child:IsA("LuaSourceContainer") or (child:IsA("Sound") or child:IsA("ParticleEmitter") or (child:IsA("AnimationClip") or child.Name == "BallDisplay"))) then
                local v69;

                if child:IsA("BasePart") or not child:FindFirstChildWhichIsA("AnimationClip", true) then
                    v69 = false;
                else
                    v69 = child:FindFirstChildWhichIsA("BasePart", true) == nil;
                end;

                if not v69 then
                    local v70 = child:Clone();

                    if v70 then
                        link(child, v70, p68);
                        v70.Parent = Model;
                    end;
                end;
            end;
        end;

        return Model;
    end;

    local Archivable = p67.Archivable;

    if not Archivable then
        p67.Archivable = true;
    end;

    local v71 = p67:Clone();

    if not Archivable then
        p67.Archivable = false;
    end;

    if v71 then
        link(p67, v71, p68);
    end;

    return v71;
end;

local function rebuild(p72) -- Line: 271
    -- upvalues: cleanCopy (copy)
    if p72.template then
        p72.template:Destroy();
    end;

    p72.template = nil;
    p72.links = {};
    local target = p72.target;

    if not (target and target.Parent) then
        return;
    end;

    local v73 = {};
    local v74 = cleanCopy(target, v73);

    if not v74 then
        return;
    end;

    for _, descendant in v74:GetDescendants() do
        if descendant.Parent and (descendant:IsA("LuaSourceContainer") or (descendant:IsA("Sound") or descendant:IsA("ParticleEmitter") or (descendant:IsA("AnimationClip") or descendant.Name == "BallDisplay"))) then
            descendant:Destroy();
        end;
    end;

    p72.template = v74;
    p72.links = v73;
end;

local function watchViewport(u75, p76) -- Line: 295
    local target = u75.target;

    if not target then
        return;
    end;

    local function changed(p77) -- Line: 300
        -- upvalues: u75 (copy)
        if not p77:IsA("AnimationClip") and p77:FindFirstAncestorWhichIsA("AnimationClip") == nil then
            u75.stale = true;
        end;
    end;

    local u78 = { target.DescendantAdded:Connect(changed), target.DescendantRemoving:Connect(changed) };
    p76.Destroying:Connect(function() -- Line: 309
        -- upvalues: u78 (copy), u75 (copy)
        for _, v in u78 do
            v:Disconnect();
        end;

        if u75.template then
            u75.template:Destroy();
            u75.template = nil;
        end;
    end);
end;

local function tint(p79, p80) -- Line: 320
    p79.ImageColor3 = p80;
    p79.Ambient = p80;
    p79.LightColor = p80;
end;

local u93 = {
    snapshot = function(p81, p82) -- Line: 325, Name: snapshot
        -- upvalues: rebuild (copy), EffectMath (copy)
        local workspace_CurrentCamera = workspace.CurrentCamera;
        local target = p81.target;
        local holder = p81.holder;

        if not (workspace_CurrentCamera and (target and (target.Parent and holder.Parent))) then
            return;
        end;

        if target:IsA("BasePart") then
            local v83;

            if target.Parent == nil or target.Transparency >= 1 then
                v83 = false;
            else
                v83 = target.LocalTransparencyModifier < 1;
            end;

            if not v83 then
                return;
            end;
        end;

        if p81.stale or not p81.template then
            p81.stale = false;
            rebuild(p81);
        end;

        local template = p81.template;

        if not template then
            return;
        end;

        for _, v in p81.links do
            local source = v.source;
            local copy = v.copy;
            copy.CFrame = source.CFrame;
            copy.Size = source.Size;
            copy.Color = source.Color;
            copy.Transparency = source.Transparency;
        end;

        local v84 = template:Clone();

        if not v84 then
            return;
        end;

        local config = p81.config;
        local frame = p81.frame;
        local Archivable = frame.Archivable;

        if not Archivable then
            frame.Archivable = true;
        end;

        local v85 = frame:Clone();

        if not Archivable then
            frame.Archivable = false;
        end;

        if not v85 then
            v84:Destroy();

            return;
        end;

        v85.Visible = true;
        v85.CurrentCamera = workspace_CurrentCamera;
        v85.Parent = holder;
        v85.ImageTransparency = 0;
        local v86 = EffectMath.ColorAt(config.color, 0);
        v85.ImageColor3 = v86;
        v85.Ambient = v86;
        v85.LightColor = v86;
        v84.Parent = v85;
        table.insert(p81.live, {
            frame = v85,
            birth = p82
        });
    end,

    fade = function(p87, p88, p89) -- Line: 357, Name: fade
        -- upvalues: EffectMath (copy)
        local config = p87.config;
        p88.frame.ImageTransparency = p89;
        local frame = p88.frame;
        local v90 = EffectMath.ColorAt(config.color, p89);
        frame.ImageColor3 = v90;
        frame.Ambient = v90;
        frame.LightColor = v90;
    end,

    retire = function(p91, p92) -- Line: 362, Name: retire
        p92.frame:Destroy();
    end,

    material = function() -- Line: 365, Name: material
    end
};

local function render(p94, p95) -- Line: 368
    -- upvalues: u1 (copy)
    if p94.afterImage ~= p95 then
        return false;
    end;

    local kind = p95.kind;
    local config = p95.config;
    local age = p94.age;

    if not (p94.reverse or (p94.stopEmission or (p95.nextShot > age or not p94.continuous and age >= u1.Window(p94.source, p94.seed)))) then
        kind.snapshot(p95, age);
        p95.nextShot = p95.nextShot + config.interval;

        if p95.nextShot <= age then
            p95.nextShot = age + config.interval;
        end;
    end;

    local live = p95.live;

    for i = #live, 1, -1 do
        local v96 = live[i];
        local v97 = (age - v96.birth) / config.disappear;
        local v98;

        if v97 >= 1 or v97 < 0 then
            live[i] = live[#live];
            live[#live] = nil;
            kind.retire(p95, v96);
            v98 = i;
        else
            kind.fade(p95, v96, 1 - (1 - v97) * (1 - v97));
            v98 = i;
        end;
    end;

    return true;
end;

function u1.Create(u99) -- Line: 391
    -- upvalues: settings (copy), u1 (copy), screenHost (copy), viewportSize (copy), newScreen (copy), u93 (copy), watchViewport (copy), u53 (copy), partsOf (copy), shapesOf (copy), EffectMath (copy), render (copy)
    local v100 = settings(u99.source);
    local source = u99.source;
    local v101 = u1.Kit.Target(source);

    if v101 == workspace then
        v101 = source.Parent;
    end;

    if v101 and v101:IsA("Attachment") then
        v101 = v101.Parent;
    end;

    if not (v101 and (v101 ~= workspace and v101 ~= game)) then
        v101 = nil;
    end;

    local v102 = v100.viewport and screenHost() or nil;

    if v102 and (v101 and viewportSize(v101) > 1500) then
        warn(("VoidEmitter: %s is too big for Viewport (over %d parts), using Model"):format(v101:GetFullName(), 1500));
        v102 = nil;
    end;

    local u103 = {
        nextShot = 0,
        config = v100,
        target = v101,
        pools = {},
        live = {},
        parts = {},
        partSet = {},
        shapes = {}
    };

    if v102 then
        local v104, v105 = newScreen();
        v104.Name = "VoidEmitterAfterImage";
        v104.Archivable = false;
        v104.ResetOnSpawn = false;
        v105.Parent = nil;
        v104.Parent = v102;
        u103.holder = v104;
        u103.frame = v105;
        u103.kind = u93;
        u103.stale = true;
        watchViewport(u103, v104);
    else
        local Folder = Instance.new("Folder");
        Folder.Name = "AfterImage";
        Folder.Parent = u99.folder;
        u103.holder = Folder;
        u103.kind = u53;
        u103.parts = partsOf(v101);
        local v106 = {};

        for _, v in u103.parts do
            v106[v] = true;
        end;

        u103.partSet = v106;
        u103.shapes = shapesOf(u103.parts);

        if v101 then
            local u107 = {};

            local function watchMesh(p108) -- Line: 418
                -- upvalues: u107 (copy), u103 (copy)
                if not p108:IsA("DataModelMesh") or u107[p108] then
                    return;
                end;

                u107[p108] = p108.Changed:Connect(function(p109) -- Line: 420
                    -- upvalues: u103 (ref)
                    if p109 == "MeshId" or p109 == "MeshType" then
                        u103.stale = true;
                    end;
                end);
            end;

            for _, descendant in v101:GetDescendants() do
                if descendant:IsA("DataModelMesh") then
                    if not u107[descendant] then
                        u107[descendant] = descendant.Changed:Connect(function(p110) -- Line: 420
                            -- upvalues: u103 (copy)
                            if p110 == "MeshId" or p110 == "MeshType" then
                                u103.stale = true;
                            end;
                        end);
                    end;
                end;
            end;

            local u115 = { v101.DescendantAdded:Connect(function(p111) -- Line: 426
                    -- upvalues: u103 (copy), u107 (copy)
                    u103.stale = true;

                    if p111:IsA("DataModelMesh") then
                        if u107[p111] then
                            return;
                        end;

                        u107[p111] = p111.Changed:Connect(function(p112) -- Line: 420
                            -- upvalues: u103 (ref)
                            if p112 == "MeshId" or p112 == "MeshType" then
                                u103.stale = true;
                            end;
                        end);
                    end;
                end), v101.DescendantRemoving:Connect(function(p113) -- Line: 427
                    -- upvalues: u103 (copy), u107 (copy)
                    u103.stale = true;
                    local v114 = u107[p113];

                    if v114 then
                        v114:Disconnect();
                        u107[p113] = nil;
                    end;
                end) };
            Folder.Destroying:Connect(function() -- Line: 433
                -- upvalues: u115 (copy), u107 (copy)
                for _, v in u115 do
                    v:Disconnect();
                end;

                for _, v in u107 do
                    v:Disconnect();
                end;

                table.clear(u107);
            end);
        end;
    end;

    u99.holder = u103.holder;
    u99.afterImage = u103;
    EffectMath.OnRender(u103, function() -- Line: 442
        -- upvalues: render (ref), u99 (copy), u103 (copy)
        return render(u99, u103);
    end);
end;

function u1.Update(p116, p117, p118) -- Line: 445
    -- upvalues: settings (copy), u1 (copy)
    local afterImage = p116.afterImage;

    if not afterImage then
        return;
    end;

    local v119;

    if p118 then
        v119 = settings(p116.source) or nil;
    else
        v119 = nil;
    end;

    local source = p116.source;
    local v120 = u1.Kit.Target(source);

    if v120 == workspace then
        v120 = source.Parent;
    end;

    if v120 and v120:IsA("Attachment") then
        v120 = v120.Parent;
    end;

    if not (v120 and (v120 ~= workspace and v120 ~= game)) then
        v120 = nil;
    end;

    if v120 == afterImage.target and (not v119 or v119.viewport == afterImage.config.viewport) then
        if v119 then
            local material = afterImage.config.material;
            afterImage.config = v119;

            if v119.material ~= material then
                afterImage.kind.material(afterImage);
            end;
        end;

        return;
    end;

    afterImage.holder:Destroy();
    u1.Create(p116);
    local _ = p116.afterImage;
end;

return u1;