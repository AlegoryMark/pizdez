-- ModuleScript: EffectAfterImage
-- Path: ReplicatedStorage/Resources/VoidEmitter/EffectAfterImage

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

local function settings(p2) -- Line: 24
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

function u1.Window(p5, p6) -- Line: 38
    -- upvalues: EffectMath (copy), Get (copy)
    local v7 = EffectMath.Sample(Get(p5, "Duration"), 0, 1, p6);
    local v8 = EffectMath.Sample(Get(p5, "EffectDuration"), 0, v7, p6);

    return math.clamp(v8, 0.01, 600);
end;

function u1.Duration(p9, p10) -- Line: 42
    -- upvalues: u1 (copy), EffectMath (copy), Defaults (copy)
    local v11 = u1.Window(p9, p10) + math.max(0.01, EffectMath.Number(p9, "DisappearTime", Defaults.DisappearTime));

    return math.clamp(v11, 0.01, 600);
end;

local function targetOf(p12) -- Line: 47
    -- upvalues: u1 (copy)
    local v13 = u1.Kit.Target(p12);

    if v13 == workspace then
        v13 = p12.Parent;
    end;

    if v13 and v13:IsA("Attachment") then
        v13 = v13.Parent;
    end;

    if v13 and (v13 ~= workspace and v13 ~= game) then
        return v13;
    end;

    return nil;
end;

local function shown(p14) -- Line: 55
    local v15;

    if p14.Parent == nil or p14.Transparency >= 1 then
        v15 = false;
    else
        v15 = p14.LocalTransparencyModifier < 1;
    end;

    return v15;
end;

local function setOf(p16) -- Line: 59
    local v17 = {};

    for _, v in p16 do
        v17[v] = true;
    end;

    return v17;
end;

local function shapesOf(p18) -- Line: 65
    local v19 = {};

    for _, v in p18 do
        local v20 = v:FindFirstChildWhichIsA("DataModelMesh");
        local v21;

        if v20 then
            v21 = v20:IsA("SpecialMesh") and v20.MeshType.Name .. "|" .. v20.MeshId or (v20.ClassName or false);
        else
            v21 = false;
        end;

        v19[v] = v21;
    end;

    return v19;
end;

local function partsOf(p22) -- Line: 74
    local u23 = {};

    if not p22 then
        return u23;
    end;

    local function consider(p24) -- Line: 77
        -- upvalues: u23 (copy)
        if #u23 < 120 and (p24:IsA("BasePart") and p24.Name ~= "HumanoidRootPart") then
            table.insert(u23, p24);
        end;
    end;

    if #u23 < 120 and (p22:IsA("BasePart") and p22.Name ~= "HumanoidRootPart") then
        table.insert(u23, p22);
    end;

    for _, descendant in p22:GetDescendants() do
        if #u23 < 120 and (descendant:IsA("BasePart") and descendant.Name ~= "HumanoidRootPart") then
            table.insert(u23, descendant);
        end;
    end;

    return u23;
end;

local function cloneOf(p25) -- Line: 86
    local Archivable = p25.Archivable;

    if not Archivable then
        p25.Archivable = true;
    end;

    local v26 = p25:Clone();

    if not Archivable then
        p25.Archivable = false;
    end;

    return v26;
end;

local function copyOf(p27, p28) -- Line: 95
    local Archivable = p27.Archivable;

    if not Archivable then
        p27.Archivable = true;
    end;

    local v29 = p27:Clone();

    if not Archivable then
        p27.Archivable = false;
    end;

    if not v29 then
        return nil;
    end;

    for _, child in v29:GetChildren() do
        if not p28(child) then
            child:Destroy();
        end;
    end;

    v29.Anchored = true;
    v29.CanCollide = false;
    v29.CanTouch = false;
    v29.CanQuery = false;
    v29.CastShadow = false;
    v29.Massless = true;
    v29.Locked = true;
    v29.Archivable = false;

    return v29;
end;

local function shapeOnly(p30) -- Line: 106
    return p30:IsA("DataModelMesh");
end;

local function newGhost(p31, p32, p33, p34) -- Line: 108
    -- upvalues: copyOf (copy), shapeOnly (copy)
    local v35 = copyOf(p31, shapeOnly);

    if not v35 then
        return nil;
    end;

    local v36 = v35:FindFirstChildWhichIsA("SpecialMesh");

    if v36 then
        v36.TextureId = "";
        v36.VertexColor = Vector3.new(1, 1, 1);
    end;

    if v35:IsA("MeshPart") then
        v35.TextureID = "";
    elseif v35:IsA("UnionOperation") then
        v35.UsePartColor = true;
    end;

    v35.Material = p32.material;
    v35.Parent = p33;
    local v37 = p31:FindFirstChildWhichIsA("SpecialMesh");
    local v38 = {
        ghost = v35
    };

    if not (v36 and (v36.MeshType == Enum.MeshType.FileMesh and (v37 and v36))) then
        v36 = nil;
    end;

    v38.mesh = v36;
    v38.source = v37;
    v38.shapedBy = p34;

    return v38;
end;

local u52 = {
    snapshot = function(p39, p40) -- Line: 128, Name: snapshot
        -- upvalues: partsOf (copy), shapesOf (copy), newGhost (copy), EffectMath (copy)
        if p39.stale then
            p39.stale = false;
            p39.parts = partsOf(p39.target);
            local v41 = {};

            for _, v in p39.parts do
                v41[v] = true;
            end;

            p39.partSet = v41;
            p39.shapes = shapesOf(p39.parts);

            for i, v in p39.pools do
                if not (p39.partSet[i] and (not v[1] or v[1].shapedBy == p39.shapes[i])) then
                    for _, v2 in v do
                        v2.ghost:Destroy();
                    end;

                    p39.pools[i] = nil;
                end;
            end;
        end;

        local config = p39.config;

        for _, v in p39.parts do
            local v42;

            if v.Parent == nil or v.Transparency >= 1 then
                v42 = false;
            else
                v42 = v.LocalTransparencyModifier < 1;
            end;

            if v42 then
                local v43 = p39.pools[v];

                if v43 then
                    v43 = table.remove(v43);
                end;

                local v44 = v43 or newGhost(v, config, p39.holder, p39.shapes[v]);

                if v44 then
                    local ghost = v44.ghost;
                    ghost.Size = v.Size * config.scale;

                    if v44.mesh then
                        v44.mesh.Scale = v44.source.Scale * config.scale;
                    end;

                    ghost.CFrame = v.CFrame;
                    ghost.Color = EffectMath.ColorAt(config.color, 0);
                    ghost.Transparency = config.transparency;
                    v44.part = v;
                    v44.birth = p40;
                    table.insert(p39.live, v44);
                end;
            end;
        end;
    end,

    fade = function(p45, p46, p47) -- Line: 160, Name: fade
        -- upvalues: EffectMath (copy)
        local config = p45.config;
        p46.ghost.Color = EffectMath.ColorAt(config.color, p47);
        p46.ghost.Transparency = config.transparency + (1 - config.transparency) * p47;
    end,

    retire = function(p48, p49) -- Line: 165, Name: retire
        if not p48.partSet[p49.part] or p49.shapedBy ~= p48.shapes[p49.part] then
            p49.ghost:Destroy();

            return;
        end;

        p49.ghost.Transparency = 1;
        local v50 = p48.pools[p49.part];

        if not v50 then
            v50 = {};
            p48.pools[p49.part] = v50;
        end;

        table.insert(v50, p49);
    end,

    material = function(p51) -- Line: 172, Name: material
        for _, v in p51.pools do
            for _, v2 in v do
                v2.ghost.Material = p51.config.material;
            end;
        end;

        for _, v in p51.live do
            v.ghost.Material = p51.config.material;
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
    local v53;

    if ViewportAfterImage and ViewportAfterImage:IsA("ScreenGui") then
        local Archivable = ViewportAfterImage.Archivable;

        if not Archivable then
            ViewportAfterImage.Archivable = true;
        end;

        local v54 = ViewportAfterImage:Clone();

        if not Archivable then
            ViewportAfterImage.Archivable = false;
        end;

        v53 = v54 or nil;
    else
        v53 = nil;
    end;

    local v55;

    if v53 then
        v55 = v53:FindFirstChild("ViewportFrame");
    else
        v55 = v53;
    end;

    if v55 and v55:IsA("ViewportFrame") then
        return v53, v55;
    end;

    if v53 then
        v53:Destroy();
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

local function stripped(p56) -- Line: 201
    return p56:IsA("LuaSourceContainer") or (p56:IsA("Sound") or p56:IsA("ParticleEmitter") or p56.Name == "BallDisplay");
end;

local function tint(p57, p58) -- Line: 205
    p57.ImageColor3 = p58;
    p57.Ambient = p58;
    p57.LightColor = p58;
end;

local u71 = {
    snapshot = function(p59, p60) -- Line: 210, Name: snapshot
        -- upvalues: EffectMath (copy)
        local workspace_CurrentCamera = workspace.CurrentCamera;
        local target = p59.target;
        local holder = p59.holder;

        if not (workspace_CurrentCamera and (target and (target.Parent and holder.Parent))) then
            return;
        end;

        if target:IsA("BasePart") then
            local v61;

            if target.Parent == nil or target.Transparency >= 1 then
                v61 = false;
            else
                v61 = target.LocalTransparencyModifier < 1;
            end;

            if not v61 then
                return;
            end;
        end;

        local Archivable = target.Archivable;

        if not Archivable then
            target.Archivable = true;
        end;

        local v62 = target:Clone();

        if not Archivable then
            target.Archivable = false;
        end;

        if not v62 then
            return;
        end;

        for _, descendant in v62:GetDescendants() do
            if descendant:IsA("LuaSourceContainer") or descendant:IsA("Sound") or (descendant:IsA("ParticleEmitter") or descendant.Name == "BallDisplay") then
                descendant:Destroy();
            end;
        end;

        local config = p59.config;
        local frame = p59.frame;
        local Archivable2 = frame.Archivable;

        if not Archivable2 then
            frame.Archivable = true;
        end;

        local v63 = frame:Clone();

        if not Archivable2 then
            frame.Archivable = false;
        end;

        if not v63 then
            v62:Destroy();

            return;
        end;

        v63.Visible = true;
        v63.CurrentCamera = workspace_CurrentCamera;
        v63.Parent = holder;
        v63.ImageTransparency = 0;
        local v64 = EffectMath.ColorAt(config.color, 0);
        v63.ImageColor3 = v64;
        v63.Ambient = v64;
        v63.LightColor = v64;
        v62.Parent = v63;
        table.insert(p59.live, {
            frame = v63,
            birth = p60
        });
    end,

    fade = function(p65, p66, p67) -- Line: 230, Name: fade
        -- upvalues: EffectMath (copy)
        local config = p65.config;
        p66.frame.ImageTransparency = p67;
        local frame = p66.frame;
        local v68 = EffectMath.ColorAt(config.color, p67);
        frame.ImageColor3 = v68;
        frame.Ambient = v68;
        frame.LightColor = v68;
    end,

    retire = function(p69, p70) -- Line: 235, Name: retire
        p70.frame:Destroy();
    end,

    material = function() -- Line: 238, Name: material
    end
};

local function render(p72, p73) -- Line: 242
    -- upvalues: u1 (copy)
    if p72.afterImage ~= p73 then
        return false;
    end;

    local kind = p73.kind;
    local config = p73.config;
    local age = p72.age;

    if not (p72.reverse or (p73.nextShot > age or not p72.continuous and age >= u1.Window(p72.source, p72.seed))) then
        kind.snapshot(p73, age);
        p73.nextShot = p73.nextShot + config.interval;

        if p73.nextShot <= age then
            p73.nextShot = age + config.interval;
        end;
    end;

    local live = p73.live;

    for i = #live, 1, -1 do
        local v74 = live[i];
        local v75 = (age - v74.birth) / config.disappear;
        local v76;

        if v75 >= 1 or v75 < 0 then
            live[i] = live[#live];
            live[#live] = nil;
            kind.retire(p73, v74);
            v76 = i;
        else
            kind.fade(p73, v74, 1 - (1 - v75) * (1 - v75));
            v76 = i;
        end;
    end;

    return true;
end;

function u1.Create(u77) -- Line: 266
    -- upvalues: settings (copy), u1 (copy), screenHost (copy), newScreen (copy), u71 (copy), u52 (copy), partsOf (copy), shapesOf (copy), EffectMath (copy), render (copy)
    local v78 = settings(u77.source);
    local source = u77.source;
    local v79 = u1.Kit.Target(source);

    if v79 == workspace then
        v79 = source.Parent;
    end;

    if v79 and v79:IsA("Attachment") then
        v79 = v79.Parent;
    end;

    if not (v79 and (v79 ~= workspace and v79 ~= game)) then
        v79 = nil;
    end;

    local v80 = v78.viewport and screenHost() or nil;

    if v80 and (v79 and #v79:GetDescendants() > 1500) then
        warn(("VoidEmitter: %s is too big for Viewport (over %d parts) · using Model"):format(v79:GetFullName(), 1500));
        v80 = nil;
    end;

    local u81 = {
        nextShot = 0,
        config = v78,
        target = v79,
        pools = {},
        live = {},
        parts = {},
        partSet = {},
        shapes = {}
    };

    if v80 then
        local v82, v83 = newScreen();
        v82.Name = "VoidEmitterAfterImage";
        v82.Archivable = false;
        v82.ResetOnSpawn = false;
        v83.Parent = nil;
        v82.Parent = v80;
        u81.holder = v82;
        u81.frame = v83;
        u81.kind = u71;
    else
        local Folder = Instance.new("Folder");
        Folder.Name = "AfterImage";
        Folder.Parent = u77.folder;
        u81.holder = Folder;
        u81.kind = u52;
        u81.parts = partsOf(v79);
        local v84 = {};

        for _, v in u81.parts do
            v84[v] = true;
        end;

        u81.partSet = v84;
        u81.shapes = shapesOf(u81.parts);

        if v79 then
            local u85 = {};

            local function watchMesh(p86) -- Line: 292
                -- upvalues: u85 (copy), u81 (copy)
                if not p86:IsA("DataModelMesh") or u85[p86] then
                    return;
                end;

                u85[p86] = p86.Changed:Connect(function(p87) -- Line: 294
                    -- upvalues: u81 (ref)
                    if p87 == "MeshId" or p87 == "MeshType" then
                        u81.stale = true;
                    end;
                end);
            end;

            for _, descendant in v79:GetDescendants() do
                if descendant:IsA("DataModelMesh") then
                    if not u85[descendant] then
                        u85[descendant] = descendant.Changed:Connect(function(p88) -- Line: 294
                            -- upvalues: u81 (copy)
                            if p88 == "MeshId" or p88 == "MeshType" then
                                u81.stale = true;
                            end;
                        end);
                    end;
                end;
            end;

            local u93 = { v79.DescendantAdded:Connect(function(p89) -- Line: 300
                    -- upvalues: u81 (copy), u85 (copy)
                    u81.stale = true;

                    if p89:IsA("DataModelMesh") then
                        if u85[p89] then
                            return;
                        end;

                        u85[p89] = p89.Changed:Connect(function(p90) -- Line: 294
                            -- upvalues: u81 (ref)
                            if p90 == "MeshId" or p90 == "MeshType" then
                                u81.stale = true;
                            end;
                        end);
                    end;
                end), v79.DescendantRemoving:Connect(function(p91) -- Line: 301
                    -- upvalues: u81 (copy), u85 (copy)
                    u81.stale = true;
                    local v92 = u85[p91];

                    if v92 then
                        v92:Disconnect();
                        u85[p91] = nil;
                    end;
                end) };
            Folder.Destroying:Connect(function() -- Line: 307
                -- upvalues: u93 (copy), u85 (copy)
                for _, v in u93 do
                    v:Disconnect();
                end;

                for _, v in u85 do
                    v:Disconnect();
                end;

                table.clear(u85);
            end);
        end;
    end;

    u77.holder = u81.holder;
    u77.afterImage = u81;
    EffectMath.OnRender(u81, function() -- Line: 316
        -- upvalues: render (ref), u77 (copy), u81 (copy)
        return render(u77, u81);
    end);
end;

function u1.Update(p94, p95, p96) -- Line: 319
    -- upvalues: settings (copy), u1 (copy)
    local afterImage = p94.afterImage;

    if not afterImage then
        return;
    end;

    local v97;

    if p96 then
        v97 = settings(p94.source) or nil;
    else
        v97 = nil;
    end;

    local source = p94.source;
    local v98 = u1.Kit.Target(source);

    if v98 == workspace then
        v98 = source.Parent;
    end;

    if v98 and v98:IsA("Attachment") then
        v98 = v98.Parent;
    end;

    if not (v98 and (v98 ~= workspace and v98 ~= game)) then
        v98 = nil;
    end;

    if v98 == afterImage.target and (not v97 or v97.viewport == afterImage.config.viewport) then
        if v97 then
            local material = afterImage.config.material;
            afterImage.config = v97;

            if v97.material ~= material then
                afterImage.kind.material(afterImage);
            end;
        end;

        return;
    end;

    afterImage.holder:Destroy();
    u1.Create(p94);
    local _ = p94.afterImage;
end;

return u1;