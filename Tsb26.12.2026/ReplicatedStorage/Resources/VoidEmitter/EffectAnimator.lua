-- ModuleScript: EffectAnimator
-- Path: ReplicatedStorage/Resources/VoidEmitter/EffectAnimator

-- Decompiled with Potassium's decompiler.

local EffectMath = require(script.Parent.EffectMath);
local Attributes = require(script.Parent.Runtime.Attributes);
local Get = Attributes.Get;
local LiveSource = require(script.Parent.Runtime.LiveSource);
local CameraMotion = require(script.Parent.CameraMotion);
local EffectCrater = require(script.Parent.EffectCrater);
local EffectBezier = require(script.Parent.EffectBezier);
local EffectCharge = require(script.Parent.EffectCharge);
local EffectMeshTrail = require(script.Parent.EffectMeshTrail);
local EffectScatter = require(script.Parent.EffectScatter);
local EffectLightning = require(script.Parent.EffectLightning);
local EffectFlipbook = require(script.Parent.EffectFlipbook);
local EffectAfterImage = require(script.Parent.EffectAfterImage);
local EffectOutlineRim = require(script.Parent.EffectOutlineRim);
local EffectHide = require(script.Parent.EffectHide);
local EffectRegistry = require(script.Parent.EffectRegistry);
local Driven = require(script.Parent.Runtime.Driven);
local RunService = game:GetService("RunService");
local u1 = {};
local u2 = setmetatable({}, {
    __mode = "k"
});
local u3 = setmetatable({}, {
    __mode = "k"
});
local u4 = {
    TweenProperty = true,
    TweenAttribute = true
};

local function attr(p5, p6, p7) -- Line: 27
    -- upvalues: Get (copy)
    local v8 = Get(p5, p6);

    if v8 == nil then
        return p7;
    end;

    return v8;
end;

local u9 = setmetatable({}, {
    __mode = "k"
});

local function warnOnce(p10, p11) -- Line: 35
    -- upvalues: u9 (copy)
    if u9[p10] then
        return;
    end;

    u9[p10] = true;
    warn(("VoidEmitter: %s %s"):format(p10:GetFullName(), p11));
end;

local function value(p12, p13, p14, p15) -- Line: 42
    -- upvalues: EffectMath (copy), Get (copy)
    return EffectMath.Sample(Get(p12, p13), 0, p14, p15);
end;

local function clone(p16, p17) -- Line: 45
    -- upvalues: LiveSource (copy), Driven (copy)
    local v18 = p16:Clone();
    assert(v18, "Effect must be Archivable");
    local v19 = LiveSource.Map(p16, v18);
    local Descendants = v18:GetDescendants();
    table.insert(Descendants, v18);

    for _, v in Descendants do
        if v:IsA("LuaSourceContainer") then
            v:Destroy();
        elseif v:IsA("BasePart") then
            v.Anchored = true;
            v.CanCollide = false;
            v.CanTouch = false;
            v.CanQuery = false;
            v.Locked = true;
            v.LocalTransparencyModifier = 0;
        elseif v:IsA("ParticleEmitter") or (v:IsA("Beam") or v:IsA("Trail")) then
            v.Enabled = false;
        end;
    end;

    v18.Archivable = false;
    v18.Parent = p17;
    Driven.MirrorMap(v19, true);

    return v18, v19;
end;

local function placePart(p20, p21) -- Line: 75
    local v22 = p21 * p20.CFrame:Inverse();
    local v23 = {};

    for _, descendant in p20:GetDescendants() do
        if descendant:IsA("Model") and not descendant.PrimaryPart then
            v23[descendant] = descendant:GetPivot();
        end;
    end;

    for _, descendant in p20:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.CFrame = v22 * descendant.CFrame;
        end;
    end;

    p20.CFrame = p21;

    for i, v in v23 do
        i.WorldPivot = v22 * v;
    end;
end;

local function placeScreen(p24) -- Line: 93
    -- upvalues: EffectMath (copy), Get (copy), placePart (copy)
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if not workspace_CurrentCamera then
        return;
    end;

    local source = p24.source;
    local math_max_ret = math.max(0.01, EffectMath.Number(source, "PartDistance", 1.5));
    local math_rad_ret = math.rad(workspace_CurrentCamera.FieldOfView * 0.5);
    local v25 = math.tan(math_rad_ret) * 2 * math_max_ret;
    local v26 = Get(source, "PartScale");
    local v27 = v26 == nil and Vector3.new(1, 1, 1) or v26;

    if typeof(v27) == "Vector2" then
        v27 = Vector3.new(v27.X, v27.Y, 1);
    end;

    local v28 = typeof(v27) ~= "Vector3" and Vector3.new(1, 1, 1) or v27;
    local visual = p24.visual;
    local Size = EffectMath.Size;
    local v29 = v25 * workspace_CurrentCamera.ViewportSize.X / math.max(1, workspace_CurrentCamera.ViewportSize.Y);
    visual.Size = Size(Vector3.new(v29, v25, source.Size.Z) * v28);
    local visual2 = p24.visual;
    local CFrame2 = workspace_CurrentCamera.CFrame;
    local CFrame_new = CFrame.new;
    local v30 = Get(source, "OffsetPosition");
    local v31 = CFrame2 * CFrame_new((v30 == nil and Vector3.new(0, 0, 0) or v30) + Vector3.new(0, 0, -math_max_ret));
    local Rotation = EffectMath.Rotation;
    local v32 = Get(source, "OffsetRotation");
    placePart(visual2, v31 * Rotation(v32 == nil and Vector3.new(0, 0, 0) or v32));
end;

local function target(p33) -- Line: 116
    local v34 = p33:FindFirstChildOfClass("ObjectValue");

    if v34 and v34.Value then
        return v34.Value;
    end;

    local Parent = p33.Parent;

    while Parent and Parent:IsA("Folder") do
        Parent = Parent.Parent;
    end;

    return Parent;
end;

u1.Target = target;

local function worldFrames(p35, p36) -- Line: 131
    -- upvalues: Get (copy)
    if Get(p35, "EffectDuration") == nil then
        if typeof(Get(p35, "Easing_Curve")) == "string" or Get(p35, "Duration") ~= nil then
            return true;
        end;

        for _, v in { "_START_VALUE", "_END_VALUE" } do
            local v37 = Get(p35, v);

            if typeof(v37) == "CFrame" and (v37.Position - p36.Position).Magnitude < 0.001 then
                return true;
            end;
        end;
    end;

    local v38 = Get(p35, "_START_VALUE");

    if typeof(v38) ~= "CFrame" then
        v38 = Get(p35, "_END_VALUE");
    end;

    if typeof(v38) == "CFrame" then
        return (v38.Position - p36.Position).Magnitude < v38.Position.Magnitude;
    end;

    return false;
end;

local function fieldGet(p39) -- Line: 152
    -- upvalues: Get (copy)
    if p39.attribute then
        return Get(p39.target, p39.key);
    end;

    local v40 = p39.target[p39.key];

    if p39.frame then
        return p39.frame:ToObjectSpace(v40);
    end;

    return v40;
end;

local function frameOf(p41, p42) -- Line: 163
    if p42 == p41.target then
        return p41.frame;
    end;

    local copyFrames = p41.copyFrames;

    if not copyFrames then
        copyFrames = {};
        p41.copyFrames = copyFrames;
    end;

    local v43 = copyFrames[p42];

    if not v43 then
        v43 = p42[p41.key];
        copyFrames[p42] = v43;
    end;

    return v43;
end;

local function setOn(p44, p45, p46) -- Line: 179
    -- upvalues: Attributes (copy)
    if p45.attribute then
        Attributes.Set(p44, p45.key, p46);

        return;
    end;

    if p45.frame then
        local v47;

        if p44 == p45.target then
            v47 = p45.frame;
        else
            local copyFrames = p45.copyFrames;

            if not copyFrames then
                copyFrames = {};
                p45.copyFrames = copyFrames;
            end;

            v47 = copyFrames[p44];

            if not v47 then
                v47 = p44[p45.key];
                copyFrames[p44] = v47;
            end;
        end;

        p46 = v47 * p46;
    end;

    p44[p45.key] = p46;
end;

local function mirror(p48, p49) -- Line: 189
    -- upvalues: Driven (copy), setOn (copy)
    local v50 = Driven.Mirrors(p48.target);

    if not v50 then
        return;
    end;

    for i in v50 do
        if i.Parent then
            pcall(setOn, i, p48, p49);
        end;
    end;
end;

local function fieldSet(p51, p52) -- Line: 200
    -- upvalues: Attributes (copy), mirror (copy)
    local target2 = p51.target;

    if p51.attribute then
        Attributes.Set(target2, p51.key, p52);
    else
        local v53;

        if p51.frame then
            local v54;

            if target2 == p51.target then
                v54 = p51.frame;
            else
                local copyFrames = p51.copyFrames;

                if not copyFrames then
                    copyFrames = {};
                    p51.copyFrames = copyFrames;
                end;

                v54 = copyFrames[target2];

                if not v54 then
                    v54 = target2[p51.key];
                    copyFrames[target2] = v54;
                end;
            end;

            v53 = v54 * p52;
        else
            v53 = p52;
        end;

        target2[p51.key] = v53;
    end;

    mirror(p51, p52);
end;

local function acquire(p55) -- Line: 204
    -- upvalues: u2 (copy), Get (copy), u3 (copy), Driven (copy)
    local v56 = u2[p55.target] or {};
    u2[p55.target] = v56;
    local v57 = (p55.attribute and "@" or ".") .. p55.key;
    local v58 = v56[v57];

    if v58 and p55.frame then
        p55.frame = v58.frame or p55.frame;
    end;

    if not v58 then
        local v59;

        if p55.attribute then
            v59 = Get(p55.target, p55.key);
        else
            v59 = p55.target[p55.key];

            if p55.frame then
                v59 = p55.frame:ToObjectSpace(v59);
            end;
        end;

        if not (p55.attribute or (p55.key ~= "Enabled" or u3[p55.target] == nil)) then
            v59 = u3[p55.target];
        end;

        v58 = {
            base = v59,
            frame = p55.frame,
            owners = {}
        };
        v56[v57] = v58;
    end;

    p55.stack = v58;
    p55.fieldId = v57;
    table.insert(v58.owners, p55);
    local v60;

    if p55.attribute then
        v60 = Get(p55.target, p55.key);
    else
        v60 = p55.target[p55.key];

        if p55.frame then
            v60 = p55.frame:ToObjectSpace(v60);
        end;
    end;

    p55.initial = v60;
    p55.drivenKey = p55.attribute and "@" .. p55.key or p55.key;
    Driven.Begin(p55.target, p55.drivenKey);
end;

local function write(p61, p62) -- Line: 227
    -- upvalues: Attributes (copy), mirror (copy), Get (copy)
    p61.last = p62;

    if p61.stack.owners[#p61.stack.owners] == p61 then
        local target2 = p61.target;

        if p61.attribute then
            Attributes.Set(target2, p61.key, p62);
        else
            local v63;

            if p61.frame then
                local v64;

                if target2 == p61.target then
                    v64 = p61.frame;
                else
                    local copyFrames = p61.copyFrames;

                    if not copyFrames then
                        copyFrames = {};
                        p61.copyFrames = copyFrames;
                    end;

                    v64 = copyFrames[target2];

                    if not v64 then
                        v64 = target2[p61.key];
                        copyFrames[target2] = v64;
                    end;
                end;

                v63 = v64 * p62;
            else
                v63 = p62;
            end;

            target2[p61.key] = v63;
        end;

        mirror(p61, p62);
        local v65;

        if p61.attribute then
            v65 = Get(p61.target, p61.key);
        else
            v65 = p61.target[p61.key];

            if p61.frame then
                v65 = p61.frame:ToObjectSpace(v65);
            end;
        end;

        p61.written = v65;
    end;
end;

local function release(p66) -- Line: 234
    -- upvalues: LiveSource (copy), Get (copy), Attributes (copy), mirror (copy), u3 (copy), u2 (copy), Driven (copy)
    if not p66.stack then
        return;
    end;

    local stack = p66.stack;
    local v67 = stack.owners[#stack.owners] == p66;
    local table_find_ret = table.find(stack.owners, p66);

    if table_find_ret then
        table.remove(stack.owners, table_find_ret);
    end;

    if v67 and p66.target.Parent then
        local Equal = LiveSource.Equal;
        local v68;

        if p66.attribute then
            v68 = Get(p66.target, p66.key);
        else
            v68 = p66.target[p66.key];

            if p66.frame then
                v68 = p66.frame:ToObjectSpace(v68);
            end;
        end;

        if Equal(v68, p66.written) then
            local v69 = stack.owners[#stack.owners];

            if v69 then
                local v70 = v69.last or v69.initial;
                local target2 = p66.target;

                if p66.attribute then
                    Attributes.Set(target2, p66.key, v70);
                else
                    local v71;

                    if p66.frame then
                        local v72;

                        if target2 == p66.target then
                            v72 = p66.frame;
                        else
                            local copyFrames = p66.copyFrames;

                            if not copyFrames then
                                copyFrames = {};
                                p66.copyFrames = copyFrames;
                            end;

                            v72 = copyFrames[target2];

                            if not v72 then
                                v72 = target2[p66.key];
                                copyFrames[target2] = v72;
                            end;
                        end;

                        v71 = v72 * v70;
                    else
                        v71 = v70;
                    end;

                    target2[p66.key] = v71;
                end;

                mirror(p66, v70);
                local v73;

                if p66.attribute then
                    v73 = Get(p66.target, p66.key);
                else
                    v73 = p66.target[p66.key];

                    if p66.frame then
                        v73 = p66.frame:ToObjectSpace(v73);
                    end;
                end;

                v69.written = v73;
            else
                local v74 = Get(p66.source, "ResetOnFinish");

                if v74 == nil and true or v74 then
                    local v75 = not (p66.attribute or (p66.key ~= "Enabled" or u3[p66.target] == nil)) and true or stack.base;

                    if p66.kind == "Randomizer" then
                        local target2 = p66.target;

                        if p66.attribute then
                            Attributes.Set(target2, p66.key, v75);
                        else
                            if p66.frame then
                                local v76;

                                if target2 == p66.target then
                                    v76 = p66.frame;
                                else
                                    local copyFrames = p66.copyFrames;

                                    if not copyFrames then
                                        copyFrames = {};
                                        p66.copyFrames = copyFrames;
                                    end;

                                    v76 = copyFrames[target2];

                                    if not v76 then
                                        v76 = target2[p66.key];
                                        copyFrames[target2] = v76;
                                    end;
                                end;

                                v75 = v76 * v75;
                            end;

                            target2[p66.key] = v75;
                        end;
                    else
                        if p66.kind == "Tween" and (Get(p66.source, "EffectDuration") == nil and Get(p66.source, "_START_VALUE")) then
                            v75 = p66.first or v75;
                        end;

                        local target2 = p66.target;

                        if p66.attribute then
                            Attributes.Set(target2, p66.key, v75);
                        else
                            local v77;

                            if p66.frame then
                                local v78;

                                if target2 == p66.target then
                                    v78 = p66.frame;
                                else
                                    local copyFrames = p66.copyFrames;

                                    if not copyFrames then
                                        copyFrames = {};
                                        p66.copyFrames = copyFrames;
                                    end;

                                    v78 = copyFrames[target2];

                                    if not v78 then
                                        v78 = target2[p66.key];
                                        copyFrames[target2] = v78;
                                    end;
                                end;

                                v77 = v78 * v75;
                            else
                                v77 = v75;
                            end;

                            target2[p66.key] = v77;
                        end;

                        mirror(p66, v75);
                    end;
                end;
            end;
        end;
    end;

    if #stack.owners == 0 then
        u2[p66.target][p66.fieldId] = nil;
    end;

    Driven.End(p66.target, p66.drivenKey);
    p66.stack = nil;
end;

local function tweenValues(p79) -- Line: 275
    -- upvalues: Get (copy)
    local source = p79.source;
    local initial = p79.initial;
    local v80 = Get(source, "_START_VALUE");

    if v80 ~= nil then
        initial = v80;
    end;

    p79.first = initial;
    local first = p79.first;
    local v81 = Get(source, "_END_VALUE");

    if v81 == nil then
        v81 = first;
    end;

    p79.lastValue = v81;

    if typeof(p79.first) ~= typeof(p79.lastValue) then
        p79.lastValue = p79.first;
    end;
end;

local function tweenValue(p82, p83) -- Line: 283
    -- upvalues: EffectMath (copy)
    return EffectMath.Tween(p82.first, p82.lastValue, p83);
end;

local function shakeLength(p84) -- Line: 288
    -- upvalues: EffectMath (copy)
    local v85 = EffectMath.Number(p84, "FadeInTime", 0.3);
    local v86 = EffectMath.Number(p84, "FadeOutTime", 2);
    local v87 = EffectMath.Number(p84, "EmitDuration", 0);

    if v87 > 0 then
        return math.clamp(v87 + v86, 0.01, 600);
    end;

    local v88 = v85 + EffectMath.Number(p84, "SustainTime", 1) + v86;

    return math.clamp(v88, 0.01, 600);
end;

local function hasDuration(p89) -- Line: 296
    -- upvalues: Get (copy)
    return (Get(p89, "EffectDuration") ~= nil or Get(p89, "Duration") ~= nil) and true or Get(p89, "Lifetime") ~= nil;
end;

function u1.MotionDuration(p90, p91, p92) -- Line: 301
    -- upvalues: EffectCrater (copy), EffectBezier (copy), EffectCharge (copy), EffectMeshTrail (copy), EffectScatter (copy), EffectLightning (copy), EffectMath (copy), shakeLength (copy), EffectAfterImage (copy), Get (copy)
    if p91 == "Shockwave" then
        return EffectCrater.Duration(p90, p92);
    end;

    if p91 == "Path" then
        return EffectBezier.Duration(p90);
    end;

    if p91 == "Charge" then
        return EffectCharge.Duration(p90, p92);
    end;

    if p91 == "MeshTrail" then
        return EffectMeshTrail.Duration(p90);
    end;

    if p91 == "Scatter" then
        return EffectScatter.Duration(p90);
    end;

    if p91 == "Lightning" then
        return EffectLightning.Duration(p90);
    end;

    if p91 == "Spin" then
        local v93 = EffectMath.Number(p90, "SpinDuration", 0.5);

        return math.clamp(v93, 0.01, 600);
    end;

    if p91 == "CameraShake" then
        return shakeLength(p90);
    end;

    if p91 == "AfterImage" then
        return EffectAfterImage.Duration(p90, p92);
    end;

    if p91 == "Screen" and (Get(p90, "EffectDuration") == nil and Get(p90, "Duration") == nil and Get(p90, "Lifetime") == nil) then
        return 0.01;
    end;

    local v94 = EffectMath.Sample(Get(p90, "Lifetime"), 0, 1, p92);
    local v95 = EffectMath.Sample(Get(p90, "Duration"), 0, v94, p92);
    local v96 = EffectMath.Sample(Get(p90, "EffectDuration"), 0, v95, p92);

    return math.clamp(v96, 0.01, 600);
end;

local function meshFlipbooks(p97, p98) -- Line: 335
    -- upvalues: Get (copy), EffectFlipbook (copy)
    local Start = p97:FindFirstChild("Start");
    local End = p97:FindFirstChild("End");

    if not (Start and (End and (Start:FindFirstChildOfClass("Decal") and Get(p97, "Flipbook") ~= true))) then
        return 0;
    end;

    local v99 = 0;

    for _, child in Start:GetChildren() do
        local v100 = child:IsA("Decal") and End:FindFirstChild(child.Name);

        if v100 and v100:IsA("Decal") then
            if Get(child, "FlipbookEnabled") and Get(child, "FlipbookTextures") ~= nil then
                local Length = EffectFlipbook.Length;
                local v101 = #EffectFlipbook.Decode(Get(child, "FlipbookTextures"));
                v99 = math.max(v99, Length(child, p98, v101));
            else
                local v102 = child;
                local v103 = 0;

                for _, child2 in child:GetChildren() do
                    if child2:IsA("Decal") then
                        v103 = v103 + 1;
                    end;
                end;

                if v103 > 0 then
                    v99 = math.max(v99, EffectFlipbook.Length(v102, p98, v103));
                end;
            end;
        end;
    end;

    return v99;
end;

function u1.Duration(p104, p105, p106) -- Line: 363
    -- upvalues: u1 (copy), EffectMath (copy), meshFlipbooks (copy)
    local v107 = u1.MotionDuration(p104, p105, p106);

    if p105 == "Path" or (p105 == "Lightning" or (p105 == "Shockwave" or (p105 == "MeshTrail" or p105 == "Scatter"))) then
        return v107;
    end;

    if p105 == "Spin" then
        return v107 + math.max(0, EffectMath.Number(p104, "ResetDelay", 0));
    end;

    if p105 == "Mesh" then
        local v108 = meshFlipbooks(p104, v107);
        v107 = math.max(v107, v108) + math.max(0, EffectMath.Number(p104, "FlipbookFadeOffset", 0));
    end;

    return v107 + math.max(0, EffectMath.Number(p104, "DestroyDelay", 0));
end;

local function childTail(p109) -- Line: 378
    local v110 = 0;

    for _, v in p109.children or {} do
        v110 = math.max(v110, v.tail or 0);
    end;

    if not p109.childrenClosed then
        for _, v in p109.nestedTails or {} do
            v110 = math.max(v110, v);
        end;
    end;

    return v110;
end;

local function liveChildren(p111) -- Line: 393
    local env = p111.env;

    if not (env and p111.offspring) then
        return false;
    end;

    for _, v in env.records do
        if v.parentRecord == p111 and not v.dead then
            return true;
        end;
    end;

    for _, v in env.schedules do
        if v.parentRecord == p111 and not v.dead then
            return true;
        end;
    end;

    return false;
end;

local function waiting(p112) -- Line: 411
    -- upvalues: liveChildren (copy)
    if not liveChildren(p112) then
        return false;
    end;

    for _, v in p112.env.records do
        if v.parentRecord == p112 and not (v.dead or (v.kind == "Randomizer" or v.kind == "Native" and v.source:IsA("Trail"))) then
            return true;
        end;
    end;

    for _, v in p112.env.schedules do
        if v.parentRecord == p112 and not v.dead then
            return true;
        end;
    end;

    return false;
end;

local function othersPlaying(p113) -- Line: 432
    local env = p113.env;

    if not env then
        return false;
    end;

    for _, v in env.records do
        if v ~= p113 and not (v.dead or (v.kind == "Randomizer" or v.kind == "Native" and v.source:IsA("Trail"))) then
            local parentRecord = p113.parentRecord;

            while parentRecord and parentRecord ~= v do
                parentRecord = parentRecord.parentRecord;
            end;

            if not parentRecord then
                return true;
            end;
        end;
    end;

    for _, v in env.schedules do
        if not v.dead then
            return true;
        end;
    end;

    return false;
end;

local function soundLength(p114) -- Line: 455
    -- upvalues: EffectMath (copy), Get (copy)
    local v115 = EffectMath.Number(p114, "EmitCount", 1);
    local math_floor_ret = math.floor(v115);
    local math_clamp_ret = math.clamp(math_floor_ret, 0, 10000);
    local v116 = EffectMath.Number(p114, "RepeatCount", 1);
    local math_floor_ret2 = math.floor(v116);
    local math_clamp_ret2 = math.clamp(math_floor_ret2, 0, 10000);

    if math_clamp_ret == 0 or math_clamp_ret2 == 0 then
        return 0;
    end;

    local v117 = EffectMath.Number(p114, "EmitDuration", 0);

    if v117 <= 0 then
        v117 = p114.TimeLength / math.max(0.01, p114.PlaybackSpeed);
    end;

    local Finite = EffectMath.Finite;
    local v118 = EffectMath.Sample(Get(p114, "EmitInterval"), 0, 0, 0.5);
    local math_max_ret = math.max(0, Finite(v118, 0));
    local Finite2 = EffectMath.Finite;
    local v119 = EffectMath.Sample(Get(p114, "RepeatInterval"), 0, 0, 0.5);
    local math_max_ret2 = math.max(0, Finite2(v119, 0));

    return (math_clamp_ret - 1) * math_max_ret + math_clamp_ret * (math_clamp_ret2 - 1) * math_max_ret2 + v117;
end;

local function forgeScreen(p120) -- Line: 469
    -- upvalues: Get (copy)
    local v121 = Get(p120, "EffectDuration") == nil and Get(p120, "Duration") == nil and Get(p120, "Lifetime") == nil and not p120:HasTag("VFXGodScreen");

    return v121;
end;

local function excluded(p122) -- Line: 472
    -- upvalues: Get (copy)
    return p122:HasTag("__forge_excludeFromEmit") or (Get(p122, "VFXGodExclude") == true and true or Get(p122, "VoidEmitterBlackList") == true);
end;

local function childEffects(p123) -- Line: 477
    -- upvalues: Get (copy), EffectRegistry (copy), EffectMath (copy), value (copy), EffectFlipbook (copy), soundLength (copy), u1 (copy)
    p123.children = {};
    p123.nestedTails = {};
    local v124 = {};
    local v125 = p123.copyRoot or p123.source;
    local v126;

    if p123.kind == "Screen" then
        local source = p123.source;
        v126 = Get(source, "EffectDuration") == nil and Get(source, "Duration") == nil and Get(source, "Lifetime") == nil and not source:HasTag("VFXGodScreen");
    else
        v126 = false;
    end;

    for i, v in p123.map or {} do
        if not (i == v125 or not v.Parent or (i:HasTag("__forge_excludeFromEmit") or (Get(i, "VFXGodExclude") == true or Get(i, "VoidEmitterBlackList") == true))) then
            local Parent = i.Parent;
            local v127 = i;
            local v128 = v;
            local v129 = false;
            local v130 = false;
            local v131 = false;

            while Parent and Parent ~= v125 do
                if not (v126 or Parent.Name ~= "EmitOnFinish" and Parent.Name ~= "EmitOnImpact") then
                    v129 = true;
                    break;
                end;

                if Parent:HasTag("__forge_excludeFromEmit") or (Get(Parent, "VFXGodExclude") == true and true or Get(Parent, "VoidEmitterBlackList") == true) then
                    v130 = true;
                    break;
                end;

                local v132 = EffectRegistry.Kind(Parent, Parent.Parent ~= v125);
                v130 = v132 and (v132 ~= "Native" or (Parent:IsA("Beam") or Parent:IsA("Sound"))) and true or v130;

                if Parent:IsA("BasePart") then
                    v131 = true;
                elseif v131 and (Parent.ClassName == "Attachment" and Parent:HasTag("Shockwave")) then
                    v130 = true;
                end;

                Parent = Parent.Parent;
            end;

            if not (v129 or v130) then
                local v133 = EffectRegistry.Kind(v127, v127.Parent ~= v125);
                local v134 = v128:IsA("Beam") or v128:IsA("Sound");

                if v133 and (v133 ~= "Native" or v134) then
                    table.insert(v124, v128);
                    local v135 = EffectMath.Number(v127, "EmitDelay", 0);

                    if v128:IsA("Beam") then
                        local v136 = EffectMath.Sample(Get(v127, "Duration"), 0, 1, 0.5);
                        local math_max_ret = math.max(0, value(v127, "EffectDuration", v136, 0.5));
                        local math_max_ret2 = math.max(math_max_ret, EffectFlipbook.Length(v127, math_max_ret));
                        table.insert(p123.nestedTails, v135 + math_max_ret2);
                    elseif v128:IsA("Sound") then
                        local nestedTails = p123.nestedTails;
                        local v137 = v135 + soundLength(v127);
                        table.insert(nestedTails, v137);
                    else
                        local nestedTails = p123.nestedTails;
                        local v138 = v133 == "Randomizer" and (Get(v127, "EffectDuration") == nil and Get(v127, "Duration") == nil and Get(v127, "Lifetime") == nil) and 0 or v135 + u1.Duration(v127, v133, 0.5);
                        table.insert(nestedTails, v138);

                        if v133 ~= "Spin" then
                            local Descendants = v128:GetDescendants();
                            table.insert(Descendants, v128);

                            for _, v2 in Descendants do
                                if v2:IsA("BasePart") then
                                    v2.LocalTransparencyModifier = 1;
                                end;
                            end;
                        end;
                    end;
                elseif v128:IsA("ParticleEmitter") or (v128:IsA("Trail") or v128:IsA("Light")) then
                    local v139 = {
                        source = v127,
                        visual = v128,
                        start = EffectMath.Number(v127, "EmitDelay", 0),
                        duration = EffectMath.Number(v127, "EmitDuration", 0),
                        lit = not v128:IsA("Light") or v127.Enabled
                    };

                    if v128:IsA("Trail") then
                        v139.start = 0;
                    elseif v128:IsA("ParticleEmitter") then
                        v139.tail = v139.start + v139.duration + v127.Lifetime.Max / math.max(0.01, v127.TimeScale);
                    end;

                    table.insert(p123.children, v139);
                end;
            end;
        end;
    end;

    if #v124 > 0 and p123.EmitNested then
        p123.EmitNested(v124);
    end;
end;

local function updateChildren(p140) -- Line: 562
    -- upvalues: EffectMath (copy), Get (copy)
    for _, v in p140.children or {} do
        local visual = v.visual;
        local source = v.source;

        if visual.Parent then
            if p140.childrenClosed then
                visual.Enabled = false;
            else
                local v141 = (p140.childClock or p140.age) - v.start;

                if v141 >= 0 and not v.started then
                    v.started = true;

                    if visual:IsA("ParticleEmitter") then
                        local v142 = EffectMath.Number(source, "EmitCount", 1);
                        local math_floor_ret = math.floor(v142);
                        visual:Emit((math.clamp(math_floor_ret, 0, 10000)));
                    elseif visual:IsA("Trail") then
                        visual.Enabled = true;
                    end;
                end;

                if visual:IsA("ParticleEmitter") then
                    local v143;

                    if v141 >= 0 then
                        if v.duration > 0 and v141 < v.duration then
                            v143 = true;
                        else
                            v143 = p140.continuous and source.Enabled;
                        end;
                    else
                        v143 = false;
                    end;

                    visual.Enabled = v143;

                    if Get(source, "TimeScale_Start") ~= nil or Get(source, "TimeScale_End") ~= nil then
                        local v144 = EffectMath.Animated(source, "TimeScale", math.max(0, v141), 0.1, source.TimeScale, p140.seed, EffectMath.OUT_CUBIC, source.TimeScale);
                        visual.TimeScale = math.clamp(v144, 0, 1);
                    end;
                elseif visual:IsA("Light") then
                    local v145;

                    if v141 >= 0 then
                        v145 = v.lit;
                    else
                        v145 = false;
                    end;

                    visual.Enabled = v145;
                end;
            end;
        end;
    end;
end;

local u146 = { "Fire", "Smoke", "Sparkles", "Highlight" };
local u147 = setmetatable({}, {
    __mode = "k"
});

local function hide(p148, p149) -- Line: 638
    -- upvalues: u147 (copy)
    p148.hidden = {};
    local Descendants = p149:GetDescendants();
    table.insert(Descendants, p149);

    for _, v in Descendants do
        if v:IsA("BasePart") then
            local v150 = u147[v];

            if v150 then
                v150.count = v150.count + 1;
            else
                u147[v] = {
                    count = 1,
                    value = v.LocalTransparencyModifier
                };
                v.LocalTransparencyModifier = 1;
            end;

            table.insert(p148.hidden, v);
        end;
    end;
end;

local function unhide(p151) -- Line: 655
    -- upvalues: u147 (copy)
    for _, v in p151.hidden or {} do
        local v152 = u147[v];

        if v152 then
            v152.count = v152.count - 1;

            if v152.count <= 0 then
                u147[v] = nil;

                if v.Parent then
                    v.LocalTransparencyModifier = v152.value;
                end;
            end;
        end;
    end;

    p151.hidden = nil;
end;

local ChangeHistoryService = game:GetService("ChangeHistoryService");
local u153 = setmetatable({}, {
    __mode = "k"
});
local u154 = setmetatable({}, {
    __mode = "k"
});
local u155 = setmetatable({}, {
    __mode = "k"
});

function u1.ScaleOf(p156) -- Line: 676
    -- upvalues: u155 (copy)
    while p156 and (p156 ~= workspace and p156 ~= game) do
        if p156:IsA("Model") and not p156:IsA("WorldRoot") then
            return p156:GetScale();
        end;

        local v157 = u155[p156];

        if v157 then
            return v157.scale;
        end;

        p156 = p156.Parent;
    end;

    return 1;
end;

local function scalePivot(p158) -- Line: 690
    -- upvalues: u154 (copy), u155 (copy)
    local Parent = p158.Parent;

    while Parent and (Parent ~= workspace and Parent ~= game) do
        if u154[Parent] then
            return Parent:GetPivot().Position;
        end;

        local v159 = u155[Parent];

        if v159 then
            return v159.pivot;
        end;

        Parent = Parent.Parent;
    end;

    return nil;
end;

local function rescaleCopy(p160, p161, p162) -- Line: 705
    -- upvalues: Driven (copy), u155 (copy)
    local Parent = p160.Parent;

    if not (Parent and p160:IsA("BasePart")) then
        return;
    end;

    local Descendants = p160:GetDescendants();
    table.insert(Descendants, p160);

    for _, v in Descendants do
        Driven.Begin(v, "*");
    end;

    local Model = Instance.new("Model");
    Model.Archivable = false;
    Model.Parent = Parent;
    p160.Parent = Model;
    Model.WorldPivot = p160.CFrame;
    pcall(Model.ScaleTo, Model, p161);
    p160.Parent = Parent;
    Model:Destroy();
    u155[p160] = {
        scale = p162,
        pivot = p160.Position
    };
    task.defer(function() -- Line: 724
        -- upvalues: Descendants (copy), Driven (ref)
        for _, v in Descendants do
            Driven.End(v, "*");
        end;
    end);
end;

local function recording() -- Line: 731
    -- upvalues: RunService (copy), ChangeHistoryService (copy)
    if RunService:IsRunning() or not RunService:IsStudio() then
        return false;
    end;

    local success, result = pcall(function() -- Line: 735
        -- upvalues: ChangeHistoryService (ref)
        return ChangeHistoryService:IsRecordingInProgress();
    end);

    if success then
        success = result == true;
    end;

    return success;
end;

local function spinParent(p163) -- Line: 741
    local v164 = p163:FindFirstAncestorOfClass("Attachment") or p163:FindFirstAncestorWhichIsA("BasePart");

    if v164 and v164:IsA("Terrain") then
        return nil;
    end;

    return v164;
end;

local function spinBusy(p165, p166) -- Line: 748
    -- upvalues: u153 (copy)
    local v167 = u153[p165];
    local v168;

    if v167 == nil or v167 == p166 then
        v168 = false;
    else
        v168 = (v167.spinHeld or v167.spinReserved) == true;
    end;

    return v168;
end;

function u1.ReserveSpin(p169) -- Line: 753
    -- upvalues: u153 (copy)
    local source = p169.source;
    local v170 = u153[source];
    local v171;

    if v170 == nil or v170 == p169 then
        v171 = false;
    else
        v171 = (v170.spinHeld or v170.spinReserved) == true;
    end;

    if v171 then
        p169.spinSkip = true;

        return;
    end;

    u153[source] = p169;
    p169.spinReserved = true;
end;

local function startSpin(u172) -- Line: 762
    -- upvalues: u153 (copy), EffectMath (copy), Get (copy), Driven (copy), RunService (copy), ChangeHistoryService (copy), EffectRegistry (copy), u2 (copy), u3 (copy), u154 (copy)
    local source = u172.source;
    u172.inert = nil;

    if not u172.spinSkip then
        local v173 = u153[source];
        local v174;

        if v173 == nil or v173 == u172 then
            v174 = false;
        else
            v174 = (v173.spinHeld or v173.spinReserved) == true;
        end;

        if not v174 then
            u153[source] = u172;
            u172.spinReserved = nil;
            u172.spinHeld = true;
            local v175;

            if EffectMath.Vector(source, "SpinRotation") == Vector3.new(0, 0, 0) and (EffectMath.Number(source, "Scale_Start", 1) == 1 and EffectMath.Number(source, "Scale_End", 1) == 1) then
                local v176 = Get(source, "SyncPosition");

                if v176 == nil then
                    v176 = false;
                end;

                v175 = v176 ~= true;
            else
                v175 = false;
            end;

            u172.still = v175;
            local Pivot = source:GetPivot();
            local Scale = source:GetScale();
            local v177 = source:FindFirstAncestorOfClass("Attachment") or source:FindFirstAncestorWhichIsA("BasePart");

            if v177 and v177:IsA("Terrain") then
                v177 = nil;
            end;

            u172.pivot = Pivot;
            u172.baseScale = Scale;
            u172.spinParent = v177;
            u172.drivenBy = {};

            local function drive(p178, p179) -- Line: 778
                -- upvalues: Driven (ref), u172 (copy)
                Driven.Begin(p178, p179);
                table.insert(u172.drivenBy, { p178, p179 });
            end;

            local v180 = source:FindFirstAncestor("VoidEmitter_NativePreview") ~= nil and true or source:FindFirstAncestor("VoidEmitter_Preview") ~= nil;
            u172.trails = {};
            local v181, v182, v183;

            if v180 then
                for i, v in EffectRegistry.SpinTrails(source) do
                    if not v180 then
                        v181 = u2[v] and u2[v][".Enabled"];

                        if v181 then
                            v182 = v181.base;
                        else
                            v182 = v.Enabled;
                        end;

                        v183 = u3;
                        u172.trails[v] = v182;
                        v183[v] = v182;
                        Driven.Begin(v, "Enabled");
                        table.insert(u172.drivenBy, { v, "Enabled" });
                    end;

                    v.Enabled = true;
                end;
            else
                local v184;

                if RunService:IsRunning() or not RunService:IsStudio() then
                    v184 = false;
                else
                    local v185;
                    v184, v185 = pcall(function() -- Line: 735
                        -- upvalues: ChangeHistoryService (ref)
                        return ChangeHistoryService:IsRecordingInProgress();
                    end);

                    if v184 then
                        v184 = v185 == true;
                    end;
                end;

                if not v184 then
                    for i, v in EffectRegistry.SpinTrails(source) do
                        if not v180 then
                            v181 = u2[v] and u2[v][".Enabled"];

                            if v181 then
                                v182 = v181.base;
                            else
                                v182 = v.Enabled;
                            end;

                            v183 = u3;
                            u172.trails[v] = v182;
                            v183[v] = v182;
                            Driven.Begin(v, "Enabled");
                            table.insert(u172.drivenBy, { v, "Enabled" });
                        end;

                        v.Enabled = true;
                    end;
                end;
            end;

            local v186 = EffectMath.Number(source, "Scale_Start", 1);
            local v187 = EffectMath.Number(source, "Scale_End", 1);

            if not (u172.still or v186 == v187 and math.abs(v186 - u172.baseScale) <= 1e-6) then
                u154[source] = true;
                Driven.Begin(source, "*");
                table.insert(u172.drivenBy, { source, "*" });

                for _, descendant in source:GetDescendants() do
                    Driven.Begin(descendant, "*");
                    table.insert(u172.drivenBy, { descendant, "*" });
                end;
            end;

            return;
        end;
    end;

    u172.inert = true;
end;

local function endSpin(p188) -- Line: 806
    -- upvalues: u153 (copy), Get (copy), u2 (copy), u3 (copy), EffectMath (copy), Driven (copy), RunService (copy), ChangeHistoryService (copy)
    local source = p188.source;

    if u153[source] == p188 then
        u153[source] = nil;
    end;

    p188.spinReserved = nil;
    p188.spinSkip = nil;

    if not p188.spinHeld then
        return;
    end;

    p188.spinHeld = nil;
    local u189 = p188.trails or {};
    local u190 = p188.drivenBy or {};
    local u191 = not p188.still;

    if u191 then
        local v192 = Get(source, "ResetOnFinish");
        u191 = (v192 == nil and true or v192) ~= false;
    end;

    local spinParent2 = p188.spinParent;
    local pivot = p188.pivot;
    local baseScale = p188.baseScale;
    p188.trails = nil;
    p188.drivenBy = nil;

    local function finish() -- Line: 820
        -- upvalues: u189 (copy), u2 (ref), u3 (ref), u191 (copy), source (copy), spinParent2 (copy), EffectMath (ref), pivot (copy), baseScale (copy), u190 (copy), Driven (ref)
        for i, v in u189 do
            if not (u2[i] and u2[i][".Enabled"]) then
                pcall(function() -- Line: 823
                    -- upvalues: i (copy), v (copy)
                    i.Enabled = v;
                end);
            end;

            u3[i] = nil;
        end;

        if u191 then
            pcall(function() -- Line: 830
                -- upvalues: source (ref), spinParent2 (ref), EffectMath (ref), pivot (ref), baseScale (ref)
                source:PivotTo(spinParent2 and EffectMath.Origin(spinParent2) or pivot);
                local v193 = source:GetScale() - baseScale;

                if math.abs(v193) > 1e-6 then
                    source:ScaleTo(baseScale);
                end;
            end);
        end;

        task.defer(function() -- Line: 838
            -- upvalues: u190 (ref), Driven (ref)
            for _, v in u190 do
                Driven.End(v[1], v[2]);
            end;
        end);
    end;

    local v194;

    if RunService:IsRunning() or not RunService:IsStudio() then
        v194 = false;
    else
        local v195;
        v194, v195 = pcall(function() -- Line: 735
            -- upvalues: ChangeHistoryService (ref)
            return ChangeHistoryService:IsRecordingInProgress();
        end);

        if v194 then
            v194 = v195 == true;
        end;
    end;

    if not v194 then
        finish();

        return;
    end;

    local u196 = {
        spinHeld = true
    };
    u153[source] = u196;
    task.spawn(function() -- Line: 850
        -- upvalues: RunService (ref), ChangeHistoryService (ref), finish (copy), u153 (ref), source (copy), u196 (copy)
        while true do
            local v197;

            if RunService:IsRunning() or not RunService:IsStudio() then
                v197 = false;
            else
                local v198;
                v197, v198 = pcall(function() -- Line: 735
                    -- upvalues: ChangeHistoryService (ref)
                    return ChangeHistoryService:IsRecordingInProgress();
                end);

                if v197 then
                    v197 = v198 == true;
                end;
            end;

            if not v197 then
                finish();

                if u153[source] == u196 then
                    u153[source] = nil;
                end;

                return;
            end;

            task.wait(0.1);
        end;
    end);
end;

local v205 = {
    Clone = clone,

    Forget = function(p199) -- Line: 70, Name: forget
        -- upvalues: Driven (copy)
        if p199 then
            Driven.MirrorMap(p199, false);
        end;
    end,

    Place = placePart,
    Children = childEffects,
    UpdateChildren = updateChildren,

    Close = function(p200) -- Line: 597, Name: closeChildren
        -- upvalues: u146 (copy)
        if p200.childrenClosed then
            return;
        end;

        p200.childrenClosed = true;
        local v201 = p200.childClock or p200.age;

        for _, v in p200.children or {} do
            if v.tail and v.visual:IsA("ParticleEmitter") then
                local tail = v.tail;
                local v202 = v201 + v.source.Lifetime.Max / math.max(0.01, v.visual.TimeScale);
                v.tail = math.min(tail, v202);
            end;
        end;

        if p200.visual then
            for _, descendant in p200.visual:GetDescendants() do
                local v203 = descendant;

                for _, v in u146 do
                    if v203:IsA(v) then
                        v203.Enabled = false;
                        break;
                    end;
                end;
            end;
        end;

        if not p200.env then
            return;
        end;

        for _, v in p200.env.records do
            if not (v.dead or (v.kind ~= "Native" or v.source:IsA("Sound"))) then
                local parentRecord = v.parentRecord;
                local v204 = v;

                while parentRecord and parentRecord ~= p200 do
                    parentRecord = parentRecord.parentRecord;
                end;

                if parentRecord == p200 then
                    v204.closed = true;
                end;
            end;
        end;
    end,

    Tail = childTail,
    Target = target,
    LiveChildren = liveChildren
};
EffectBezier.Kit = v205;
EffectLightning.Kit = v205;
EffectCrater.Kit = v205;
EffectAfterImage.Kit = v205;
EffectOutlineRim.Kit = v205;
EffectCharge.Kit = v205;
u1.LiveChildren = liveChildren;

local function shakeSample(p206, p207) -- Line: 877
    -- upvalues: EffectMath (copy)
    local source = p206.source;

    if p206.dead then
        return Vector3.new(0, 0, 0), Vector3.new(0, 0, 0);
    end;

    local age = p206.age;
    local v208 = EffectMath.Number(source, "FadeInTime", 0.3);
    local v209 = EffectMath.Number(source, "FadeOutTime", 2);
    local v210 = EffectMath.Number(source, "EmitDuration", 0);
    local v211 = v210 > 0 and v210 - v208 or EffectMath.Number(source, "SustainTime", 1);
    local v212 = age >= v208 and 1 or age / math.max(1e-6, v208);

    if v208 + v211 < age then
        v212 = math.min(v212, v209 <= 0 and 0 or 1 - (age - v208 - v211) / v209);
    end;

    local math_max_ret = math.max(0, v212);
    local v213 = (age + p206.shakeOffset) / math.max(1e-6, EffectMath.Number(source, "Frequency", 0.2)) % 10000;
    local v214 = math.noise(v213, 0) / 2;
    local v215 = math.noise(0, v213) / 2;
    local v216 = math.noise(v213, v213) / 2;
    local v217 = Vector3.new(v214, v215, v216) * EffectMath.Number(source, "Amplitude", 2.5) * math_max_ret;
    local v218 = source:FindFirstAncestorOfClass("Attachment") or source:FindFirstAncestorWhichIsA("BasePart");

    if v218 then
        local v219 = (p207.Position - EffectMath.Origin(v218).Position).Magnitude / math.max(1e-6, EffectMath.Number(source, "Falloff", 30));
        v217 = v217 * (1 - math.clamp(v219, 0, 1));
    end;

    return v217 * EffectMath.Vector(source, "PositionInfluence", Vector3.new(1, 1, 1)), v217 * EffectMath.Vector(source, "RotationInfluence", Vector3.new(0.2, 0.2, 0.2));
end;

local CFrame_new_ret = CFrame.new(0, 10000000, 0);
local u220 = { "BasePart", "Model", "Trail", "Sound", "Fire", "Smoke", "Sparkles", "LuaSourceContainer" };
local u221 = {};
local u222 = nil;
local u223 = false;

local function poolHome() -- Line: 917
    -- upvalues: u222 (ref)
    if not (u222 and u222.Parent) then
        u222 = Instance.new("Folder");
        u222.Name = "VoidEmitter_CopyPool";
        u222.Archivable = false;
        u222.Parent = workspace.Terrain;
    end;

    return u222;
end;

local function poolOf(p224) -- Line: 926
    -- upvalues: u221 (copy), u220 (copy)
    local v225 = #p224:GetDescendants();
    local v226 = u221[p224];

    if v226 and v226.count == v225 then
        return v226;
    end;

    if v226 then
        for _, v in v226.free do
            v.visual:Destroy();
        end;
    end;

    local v227 = true;

    for _, descendant in p224:GetDescendants() do
        local v228 = descendant;

        for _, v in u220 do
            if v228:IsA(v) then
                v227 = false;
                break;
            end;
        end;
    end;

    local v229 = {
        out = 0,
        peak = 0,
        free = {},
        count = v225,
        safe = v227,
        used = os.clock()
    };
    u221[p224] = v229;

    return v229;
end;

local function trimPools() -- Line: 950
    -- upvalues: u223 (ref), u221 (copy), trimPools (copy)
    u223 = false;
    local os_clock_ret = os.clock();

    for i, v in u221 do
        if os_clock_ret - v.used >= 10 or not i.Parent then
            for _, v2 in v.free do
                v2.visual:Destroy();
            end;

            u221[i] = nil;
        end;
    end;

    if next(u221) ~= nil then
        u223 = true;
        task.delay(10, trimPools);
    end;
end;

local function takeCopy(p230, p231) -- Line: 968
    -- upvalues: poolOf (copy), u222 (ref), LiveSource (copy), u155 (copy), Driven (copy)
    local v232 = poolOf(p230);
    v232.used = os.clock();
    v232.out = v232.out + 1;
    v232.peak = math.max(v232.peak, v232.out);

    while #v232.free > 0 do
        local table_remove_ret = table.remove(v232.free);
        local visual = table_remove_ret.visual;

        if visual.Parent == u222 and (not p230:IsA("MeshPart") or visual.MeshId == p230.MeshId) then
            for i, v in table_remove_ret.map do
                if i.Parent and v.Parent then
                    LiveSource.CopyProperties(i, v);

                    if v:IsA("ParticleEmitter") or v:IsA("Beam") then
                        v.Enabled = false;
                    elseif v:IsA("Light") then
                        v.Enabled = i.Enabled;
                    end;
                end;
            end;

            visual.LocalTransparencyModifier = 0;
            u155[visual] = nil;
            visual.Parent = p231;
            Driven.MirrorMap(table_remove_ret.map, true);

            return visual, table_remove_ret.map, v232;
        end;

        visual:Destroy();
    end;

    return nil, nil, v232;
end;

function u1.ClearPools() -- Line: 998
    -- upvalues: u221 (copy), u222 (ref)
    for i, v in u221 do
        for _, v2 in v.free do
            v2.visual:Destroy();
        end;

        u221[i] = nil;
    end;

    if u222 then
        u222:Destroy();
        u222 = nil;
    end;
end;

local function parkCopy(p233) -- Line: 1011
    -- upvalues: u221 (copy), liveChildren (copy), CFrame_new_ret (copy), u222 (ref), u223 (ref), trimPools (copy)
    local fromPart = p233.fromPart;
    local visual = p233.visual;
    local map = p233.map;
    local v234 = u221[fromPart];

    if not (v234 and (v234.safe and (fromPart.Parent and (visual.Parent and (map and not (p233.legacyFrames or (p233.meshDropped or liveChildren(p233)))))))) then
        return false;
    end;

    if #v234.free >= math.clamp(v234.peak, 12, 128) or v234.count ~= #fromPart:GetDescendants() then
        return false;
    end;

    local v235 = {};

    for _, v in map do
        v235[v] = true;
    end;

    for _, descendant in visual:GetDescendants() do
        if v235[descendant] then
            if descendant:IsA("ParticleEmitter") then
                descendant.Enabled = false;
                descendant:Clear();
            elseif descendant:IsA("Beam") then
                descendant.Enabled = false;
            end;
        else
            descendant:Destroy();
        end;
    end;

    visual.CFrame = CFrame_new_ret;

    if not (u222 and u222.Parent) then
        u222 = Instance.new("Folder");
        u222.Name = "VoidEmitter_CopyPool";
        u222.Archivable = false;
        u222.Parent = workspace.Terrain;
    end;

    visual.Parent = u222;
    table.insert(v234.free, {
        visual = visual,
        map = map
    });

    if not u223 then
        u223 = true;
        task.delay(10, trimPools);
    end;

    return true;
end;

local function ownMesh(p236) -- Line: 1047
    -- upvalues: Get (copy)
    if Get(p236, "Part_Transparency_EasingStyle") ~= nil then
        return true;
    end;

    while p236 and p236 ~= game do
        if Get(p236, "VFXGodCreator") ~= nil then
            return true;
        end;

        p236 = p236.Parent;
    end;

    return false;
end;

local function decalsOf(p237) -- Line: 1064
    local decalList = p237.decalList;

    if not decalList then
        decalList = {};

        for i, v in p237.map do
            if i:IsA("Decal") then
                table.insert(decalList, { i, v });
            end;
        end;

        p237.decalList = decalList;
    end;

    return decalList;
end;

local function gradientColor(p238, p239, p240, p241) -- Line: 1078
    -- upvalues: EffectMath (copy)
    local v242 = p238[p239];

    if not v242 or v242.Value ~= p240 then
        local v243 = {};

        for i = 0, 64 do
            v243[i + 1] = EffectMath.ColorAt(p240, i / 64);
            local _ = i;
        end;

        v242 = {
            Value = p240,
            Samples = v243
        };
        p238[p239] = v242;
    end;

    local v244 = math.clamp(p241, 0, 1) * 64;
    local math_floor_ret = math.floor(v244);

    return v242.Samples[math_floor_ret + 1]:Lerp(v242.Samples[math.min(math_floor_ret + 2, 65)], v244 - math_floor_ret);
end;

local function put(p245, p246, p247, p248) -- Line: 1095
    local writes = p245.writes;

    if not writes then
        writes = {};
        p245.writes = writes;
    end;

    local v249 = writes[p246];

    if not v249 then
        v249 = {};
        writes[p246] = v249;
    end;

    if v249[p247] ~= p248 then
        v249[p247] = p248;
        p246[p247] = p248;
    end;
end;

local function channel(p250, p251) -- Line: 1115
    -- upvalues: EffectMath (copy), Get (copy)
    local v252 = EffectMath.Names(p251);
    local v253 = Get(p250, p251);
    local v254 = Get(p250, v252.Start);
    local v255 = Get(p250, v252.End);
    local v256 = Get(p250, v252.Curve);
    local v257 = Get(p250, v252.Duration);
    local v258 = {};
    local v259;

    if v254 == nil and v255 == nil then
        v259 = v253;
    else
        v259 = nil;
    end;

    v258.own = v259;
    v258.first = v254;
    v258.last = v255;
    v258.ease = EffectMath.Easer(v256, p250, p251, EffectMath.OUT_CUBIC);
    v258.span = EffectMath.Finite(v257, nil);
    v258.keyed = (v253 ~= nil or (v254 ~= nil or v255 ~= nil)) and true or v256 ~= nil;
    v258.timed = (v256 ~= nil or Get(p250, v252.Style) ~= nil) and true or v257 ~= nil;

    return v258;
end;

local function eased(p260, p261, p262) -- Line: 1131
    return p260.ease(p261 / math.max(0.001, p260.span or p262));
end;

local function blended(p263, p264, p265, p266, p267, p268, p269, p270) -- Line: 1135
    -- upvalues: EffectMath (copy), eased (copy)
    if p263.own == nil then
        return (p270 or EffectMath.Lerp)(EffectMath.Sample(p263.first, 0, p268, p264.seed), EffectMath.Sample(p263.last, 1, p269, p264.seed), eased(p263, p265, p266));
    end;

    return EffectMath.Sample(p263.own, p267, p268, p264.seed);
end;

local function layer(p271, p272, p273, p274, p275) -- Line: 1142
    -- upvalues: EffectMath (copy)
    if p271.own == nil then
        return EffectMath.Sample(p271.first, 0, p274, p272), EffectMath.Sample(p271.last, 1, p275, p272);
    end;

    local v276 = EffectMath.Sample(p271.own, p273, p274, p272);

    return v276, v276;
end;

local function legacyFade(p277, p278, p279, p280, p281) -- Line: 1151
    -- upvalues: Get (copy), EffectMath (copy)
    local v282 = Get(p277, p279 .. p280 .. "Transparency");

    if v282 == nil and p279 == "Mesh_" == p278 then
        v282 = Get(p277, p280 .. "Transparency");
    end;

    return EffectMath.Finite(v282, p281);
end;

local u283 = setmetatable({}, {
    __mode = "k"
});

local function meshPlan(p284, p285) -- Line: 1162
    -- upvalues: u283 (copy), Attributes (copy), Get (copy), channel (copy), EffectMath (copy)
    local source = p284.source;
    local fromPart = p284.fromPart;
    local v286 = u283[fromPart];
    local v287 = Attributes.Snapshot(source);
    local v288 = fromPart:FindFirstChildOfClass("Decal") ~= nil;

    if v286 and (not p285 and (v287 and (v286.snapshot == v287 and (v286.source == source and v286.decalMesh == v288)))) then
        return v286;
    end;

    local v289 = Get(source, "Flipbook") == true and true or not v288;
    local v290 = v288 and 1 or 0;
    local v291 = channel(source, "Decal_Color");
    local v292 = channel(source, "Decal_Transparency");
    local v293;

    if typeof(v291.own) == "ColorSequence" then
        v293 = v291.own;
    else
        v293 = nil;
    end;

    local v294 = {
        source = source,
        snapshot = v287,
        decalMesh = v288,
        sync = Get(source, "SyncPosition") == true,
        around = Get(source, "RotAroundOrigin") == true,
        cframe = channel(source, "Part_CFrame"),
        spin = channel(source, "Part_RotSpeed"),
        size = channel(source, "Part_Size"),
        color = channel(source, "Part_Color"),
        transparency = channel(source, "Part_Transparency")
    };
    local v295 = Get(source, "Mesh_StartTransparency");

    if v295 == nil and v289 == true then
        v295 = Get(source, "StartTransparency");
    end;

    v294.partFirst = EffectMath.Finite(v295, v290);
    local v296 = Get(source, "Mesh_EndTransparency");

    if v296 == nil and v289 == true then
        v296 = Get(source, "EndTransparency");
    end;

    v294.partLast = EffectMath.Finite(v296, v290);
    v294.scale = channel(source, "Mesh_Scale");
    v294.offset = channel(source, "Mesh_Offset");
    v294.vertexColor = channel(source, "Mesh_VertexColor");
    local v297 = Get(source, "Decal_StartTransparency");

    if v297 == nil and v289 == false then
        v297 = Get(source, "StartTransparency");
    end;

    v294.decalFirst = EffectMath.Finite(v297, 0);
    local v298 = Get(source, "Decal_EndTransparency");

    if v298 == nil and v289 == false then
        v298 = Get(source, "EndTransparency");
    end;

    v294.decalLast = EffectMath.Finite(v298, 1);
    v294.fadeOffset = EffectMath.Number(source, "FlipbookFadeOffset", 0);
    v294.decalColor = v291;
    v294.decalGradient = v293;
    v294.decalTransparency = v292;
    v294.decalShared = v292.keyed or v293 ~= nil;
    v294.decals = {};
    u283[fromPart] = v294;

    return v294;
end;

local function decalPlan(p299, p300) -- Line: 1203
    -- upvalues: Attributes (copy), Get (copy), channel (copy)
    local v301 = p299.decals[p300];
    local v302 = Attributes.Snapshot(p300);

    if v301 and (v302 and v301.snapshot == v302) then
        return v301;
    end;

    local v303 = {
        snapshot = v302,
        flipbook = Get(p300, "FlipbookEnabled"),
        uv = (typeof(Get(p300, "UVOffset_Start")) == "Vector2" or (typeof(Get(p300, "UVOffset_End")) == "Vector2" or typeof(Get(p300, "UVScale_Start")) == "Vector2")) and true or typeof(Get(p300, "UVScale_End")) == "Vector2",
        color = channel(p300, "Color"),
        transparency = channel(p300, "Transparency")
    };
    p299.decals[p300] = v303;

    return v303;
end;

local function decalFade(p304, p305, p306, p307, p308, p309, p310, p311) -- Line: 1224
    -- upvalues: EffectMath (copy), eased (copy)
    local v312, v313;

    if p307 then
        v312 = p304.decalFirst;
        v313 = p304.decalLast;
    else
        v312 = p306.Transparency;
        v313 = v312;
    end;

    local decalTransparency = p304.decalTransparency;
    local transparency = p305.transparency;
    local seed = p308.seed;
    local v314, v315;

    if decalTransparency.own == nil then
        v314 = EffectMath.Sample(decalTransparency.first, 0, v312, seed);
        v315 = EffectMath.Sample(decalTransparency.last, 1, v313, seed);
    else
        v314 = EffectMath.Sample(decalTransparency.own, p311, v312, seed);
        v315 = v314;
    end;

    local seed2 = p308.seed;
    local v316, v317;

    if transparency.own == nil then
        v316 = EffectMath.Sample(transparency.first, 0, v314, seed2);
        v317 = EffectMath.Sample(transparency.last, 1, v315, seed2);
    else
        v316 = EffectMath.Sample(transparency.own, p311, v314, seed2);
        v317 = v316;
    end;

    if transparency.timed or not decalTransparency.timed then
        return EffectMath.Lerp(v316, v317, eased(transparency, p309, p310));
    end;

    return EffectMath.Lerp(v316, v317, eased(decalTransparency, p309, p310));
end;

function u1.Create(u318, p319) -- Line: 1241
    -- upvalues: EffectMath (copy), takeCopy (copy), clone (copy), ownMesh (copy), Get (copy), EffectFlipbook (copy), u1 (copy), EffectBezier (copy), EffectCharge (copy), EffectMeshTrail (copy), EffectScatter (copy), startSpin (copy), hide (copy), EffectLightning (copy), EffectCrater (copy), target (copy), u4 (copy), worldFrames (copy), u9 (copy), acquire (copy), CameraMotion (copy), shakeSample (copy), EffectAfterImage (copy), EffectOutlineRim (copy), EffectHide (copy), childEffects (copy)
    local source = u318.source;
    local kind = u318.kind;
    u318.folder = p319;
    u318.origin = EffectMath.Frame(source);
    u318.seed = u318.seed or math.random();
    u318.age = 0;
    u318.realAge = 0;

    if kind == "Mesh" then
        local Start = source:FindFirstChild("Start");
        local End = source:FindFirstChild("End");
        u318.fromPart = Start;
        u318.toPart = End;
        local v320 = u318.fromPart and (u318.fromPart:IsA("BasePart") and u318.toPart) and u318.toPart:IsA("BasePart");
        assert(v320, "Mesh needs Start and End parts");
        local v321, v322, v323 = takeCopy(u318.fromPart, p319);
        u318.visual = v321;
        u318.map = v322;
        u318.copyPool = v323;

        if not u318.visual then
            local v324, v325 = clone(u318.fromPart, p319);
            u318.visual = v324;
            u318.map = v325;
        end;

        local fromPart = u318.fromPart;
        u318.holder = u318.visual;
        u318.copyRoot = fromPart;
        local EmitOnFinish = u318.visual:FindFirstChild("EmitOnFinish");

        if EmitOnFinish and EmitOnFinish:IsA("Folder") then
            EmitOnFinish:Destroy();
        end;

        u318.writes = {};
        u318.decalColor = {};
        u318.holding = nil;
        u318.legacyFrames = nil;
        u318.childFlipbooks = nil;
        u318.decalList = nil;
        u318.ownMesh = ownMesh(source);

        local function byNumber(p326, p327) -- Line: 1264
            return (tonumber(p326.Name:match("%d+")) or 0) < (tonumber(p327.Name:match("%d+")) or 0);
        end;

        if Get(source, "Flipbook") == true then
            local v328 = {};

            for _, child in u318.fromPart:GetChildren() do
                if child:IsA("Decal") then
                    table.insert(v328, child);
                end;
            end;

            table.sort(v328, byNumber);
            u318.legacyFrames = v328;
            u318.legacyDecal = Instance.new("Decal");
            u318.legacyDecal.Parent = u318.visual;
        else
            for _, child in u318.fromPart:GetChildren() do
                if child:IsA("Decal") and not Get(child, "FlipbookEnabled") then
                    local v329 = EffectFlipbook.InnerFrames(child);

                    if v329 then
                        for i, v in v329 do
                            v329[i] = ("rbxassetid://%.0f"):format(EffectFlipbook.FrameId(v));
                        end;

                        u318.childFlipbooks = u318.childFlipbooks or {};
                        u318.childFlipbooks[child] = v329;
                    end;
                end;
            end;
        end;

        local Random_new_ret = Random.new((math.floor(u318.seed * 1000000)));
        local v330 = EffectMath.Vector(source, "MinInitRot");
        local v331 = EffectMath.Vector(source, "MaxInitRot");
        local v332 = Random_new_ret:NextNumber(v330.X, v331.X);
        local v333 = Random_new_ret:NextNumber(v330.Y, v331.Y);
        local Vector3_new_ret = Vector3.new(v332, v333, Random_new_ret:NextNumber(v330.Z, v331.Z));
        u318.meshTurn = EffectMath.Rotation(Vector3_new_ret);
        local math_sign_ret = math.sign(Vector3_new_ret.X);
        local math_sign_ret2 = math.sign(Vector3_new_ret.Y);
        local math_sign_ret3 = math.sign(Vector3_new_ret.Z);
        u318.meshAxes = Vector3.new(math_sign_ret, math_sign_ret2, math_sign_ret3);
        local v334 = EffectMath.Vector(source, "SpreadAngle");
        local CFrame_fromOrientation = CFrame.fromOrientation;
        local v335 = Random_new_ret:NextNumber(-v334.X, v334.X);
        local math_rad_ret = math.rad(v335);
        local v336 = Random_new_ret:NextNumber(-v334.Y, v334.Y);
        u318.meshSpread = CFrame_fromOrientation(math_rad_ret, math.rad(v336), 0);
        local NumberRange_new_ret = NumberRange.new(0);
        u318.meshSpin = { EffectMath.Range(source, "Part_RotSpeed_Start", NumberRange_new_ret, Random_new_ret), EffectMath.Range(source, "Part_RotSpeed_End", NumberRange_new_ret, Random_new_ret) };
        u318.meshParent = source:FindFirstAncestorOfClass("Attachment") or u318.fromPart;
        u318.meshOrigin = EffectMath.Origin(u318.meshParent);
        u318.meshBase = u1.ScaleOf(source);
        u318.meshScale = u318.meshBase;
        local v337 = u318.fromPart:FindFirstChildOfClass("SpecialMesh");
        local v338 = u318.toPart:FindFirstChildOfClass("SpecialMesh");
        local v339 = u318.visual:FindFirstChildOfClass("SpecialMesh");
        local v340;

        if v339 == nil then
            v340 = false;
        else
            v340 = not (v337 and v338);
        end;

        u318.meshDropped = v340;

        if u318.meshDropped then
            v339.Parent = nil;
        end;
    elseif kind == "Path" then
        EffectBezier.Create(u318);
    elseif kind == "Charge" then
        EffectCharge.Create(u318);
    elseif kind == "MeshTrail" then
        EffectMeshTrail.Create(u318);
    elseif kind == "Scatter" then
        EffectScatter.Create(u318);
    elseif kind == "Spin" then
        startSpin(u318);
    elseif kind == "Screen" then
        local v341, v342 = clone(source, p319);
        u318.visual = v341;
        u318.map = v342;
        u318.holder = u318.visual;
        u318.copyRoot = source;
        u318.writes = {};
        u318.holding = nil;
        hide(u318, source);
        local v343 = Get(source, "EffectDuration") == nil and Get(source, "Duration") == nil and Get(source, "Lifetime") == nil and not source:HasTag("VFXGodScreen");

        if v343 then
            u318.finishPlayed = true;
        end;
    elseif kind == "Lightning" then
        EffectLightning.Create(u318);
    elseif kind == "Shockwave" then
        EffectCrater.Create(u318);
    elseif kind == "Tween" or kind == "Randomizer" then
        u318.target = target(source);
        u318.key = source.Name;
        u318.attribute = source:HasTag("AttributeTweener") or source:HasTag("AttributeRandomizer");
        local target2 = u318.target;

        if target2 then
            if u318.target == workspace or u318.target == game then
                target2 = false;
            else
                target2 = not u4[u318.key];
            end;
        end;

        if target2 and not u318.attribute then
            local v344;
            target2, v344 = pcall(function() -- Line: 1348
                -- upvalues: u318 (copy)
                return u318.target[u318.key];
            end);

            if target2 and (typeof(v344) == "CFrame" and not worldFrames(source, v344)) then
                u318.frame = v344;
            end;
        end;

        if target2 then
            local v345 = Get(source, "_END_VALUE");
            local v346 = Get(source, "_START_VALUE");

            if v346 == nil then
                if u318.attribute then
                    v346 = Get(u318.target, u318.key);
                else
                    v346 = u318.target[u318.key];

                    if u318.frame then
                        v346 = u318.frame:ToObjectSpace(v346);
                    end;
                end;
            end;

            if v345 == nil or kind == "Randomizer" and Get(source, "_START_VALUE") == nil then
                target2 = false;
            elseif typeof(v346) ~= typeof(v345) then
                target2 = false;
                local v347 = ("is skipped: Start is a %s, End is a %s"):format(typeof(v346), (typeof(v345)));

                if not u9[source] then
                    u9[source] = true;
                    warn(("VoidEmitter: %s %s"):format(source:GetFullName(), v347));
                end;
            end;
        end;

        if target2 then
            acquire(u318);
            local source2 = u318.source;
            local initial = u318.initial;
            local v348 = Get(source2, "_START_VALUE");

            if v348 == nil then
                v348 = initial;
            end;

            u318.first = v348;
            local first = u318.first;
            local v349 = Get(source2, "_END_VALUE");

            if v349 == nil then
                v349 = first;
            end;

            u318.lastValue = v349;

            if typeof(u318.first) ~= typeof(u318.lastValue) then
                u318.lastValue = u318.first;
            end;
        else
            u318.inert = true;
        end;
    elseif kind == "CameraShake" then
        u318.shakeOffset = u318.seed * 2000 - 1000;
        CameraMotion.Add(u318, function(p350) -- Line: 1378
            -- upvalues: shakeSample (ref), u318 (copy)
            return shakeSample(u318, p350);
        end, true);
    elseif kind == "AfterImage" then
        EffectAfterImage.Create(u318);
    elseif kind == "OutlineRim" then
        EffectOutlineRim.Create(u318);
    elseif kind == "Hide" then
        EffectHide.Create(u318);
    elseif kind == "PositionAttach" or kind == "CFrameAttach" then
        local AttachTo = source:FindFirstChild("AttachTo");
        u318.attachTo = AttachTo and (AttachTo:IsA("ObjectValue") and AttachTo.Value) or nil;
        local Parent = source.Parent;

        while Parent and Parent:IsA("Folder") do
            Parent = Parent.Parent;
        end;

        u318.target = Parent;

        if u318.attachTo and (u318.attachTo:IsA("BasePart") and (u318.target and (u318.target:IsA("BasePart") and u318.attachTo ~= u318.target))) then
            u318.key = kind == "CFrameAttach" and "CFrame" or "Position";
            u318.attribute = false;
            acquire(u318);
            u318.attachOffset = Get(source, "Offset");
        else
            u318.inert = true;
        end;
    end;

    childEffects(u318);
end;

function u1.Update(u351, p352, p353, p354) -- Line: 1409
    -- upvalues: u1 (copy), LiveSource (copy), meshPlan (copy), EffectMath (copy), scalePivot (copy), rescaleCopy (copy), u155 (copy), Driven (copy), eased (copy), put (copy), blended (copy), gradientColor (copy), EffectFlipbook (copy), decalsOf (copy), decalPlan (copy), decalFade (copy), RunService (copy), ChangeHistoryService (copy), Get (copy), placeScreen (copy), EffectBezier (copy), EffectCharge (copy), EffectMeshTrail (copy), EffectLightning (copy), EffectCrater (copy), EffectAfterImage (copy), EffectOutlineRim (copy), EffectHide (copy), Attributes (copy), mirror (copy), updateChildren (copy)
    local v355 = p354 or p352;
    u351.realAge = (u351.realAge or 0) + v355;
    local source = u351.source;
    local kind = u351.kind;
    local age = u351.age;
    local v356 = u1.MotionDuration(source, kind, u351.seed);
    local math_clamp_ret = math.clamp(age / v356, 0, 1);

    if p353 then
        local map = u351.map;

        if map and type(p353) == "table" then
            for i in p353 do
                local v357 = map[i];

                if v357 and (i.Parent and v357.Parent) then
                    LiveSource.Copy(i, v357);
                end;
            end;
        elseif map then
            for i, v in map do
                if i.Parent and v.Parent then
                    LiveSource.Copy(i, v);
                end;
            end;
        end;
    end;

    if kind == "Mesh" then
        local fromPart = u351.fromPart;
        local toPart = u351.toPart;
        local visual = u351.visual;
        u351.childClock = u351.realAge;

        if p353 then
            u351.writes = {};
            u351.decalColor = {};
        end;

        local v358 = meshPlan(u351, p353);

        if p353 then
            u351.meshOrigin = EffectMath.Origin(u351.meshParent);
        end;

        local v359 = u1.ScaleOf(source);
        local v360 = false;

        if p353 or math.abs(v359 / u351.meshScale - 1) <= 1e-6 then
            if p353 and (u155[visual] or math.abs(v359 / u351.meshBase - 1) > 1e-6) then
                u155[visual] = {
                    scale = v359 / u351.meshBase,
                    pivot = visual.Position
                };
            end;
        else
            v360 = true;
            local v361 = v359 / u351.meshScale;
            local v362 = scalePivot(source);

            if v362 then
                u351.meshOrigin = CFrame.new(v362 + (u351.meshOrigin.Position - v362) * v361) * u351.meshOrigin.Rotation;
            end;

            rescaleCopy(visual, v361, v359 / u351.meshBase);
        end;

        if p353 or v360 then
            u351.meshScale = v359;
        end;

        local v363 = fromPart:FindFirstChildOfClass("SpecialMesh");
        local v364 = toPart:FindFirstChildOfClass("SpecialMesh");

        if p353 or (v360 or (not u351.meshShape or (Driven.Is(fromPart, "Size", true) or (Driven.Is(toPart, "Size", true) or (Driven.Is(fromPart, "CFrame", true) or Driven.Is(toPart, "CFrame", true)))))) then
            local v365 = {
                offset = fromPart.CFrame:ToObjectSpace(toPart.CFrame),
                from = fromPart.Size,
                to = toPart.Size
            };
            local v366;

            if v363 then
                v366 = v363.Scale;
            else
                v366 = v363;
            end;

            v365.scaleFrom = v366;
            local v367;

            if v364 then
                v367 = v364.Scale;
            else
                v367 = v364;
            end;

            v365.scaleTo = v367;
            u351.meshShape = v365;
        end;

        local meshShape = u351.meshShape;
        local v368 = v358.sync and u351.meshParent.Parent and EffectMath.Origin(u351.meshParent) or u351.meshOrigin;
        local v369 = CFrame.identity:Lerp(meshShape.offset, eased(v358.cframe, age, v356));
        local v370;

        if v358.spin.own == nil then
            if u351.meshSpin[1] == u351.meshSpin[2] then
                v370 = u351.meshSpin[1];
            else
                v370 = EffectMath.Lerp(u351.meshSpin[1], u351.meshSpin[2], eased(v358.spin, age, v356));
            end;
        else
            v370 = EffectMath.Sample(v358.spin.own, math_clamp_ret, 0, u351.seed);
        end;

        local v371 = u351.meshAxes * v370 * v355 * (u351.timeScale or 1);
        u351.meshTurn = u351.meshTurn * CFrame.fromOrientation(v371.X, v371.Y, v371.Z);
        local meshTurn = u351.meshTurn;
        visual.CFrame = v368 * u351.meshSpread * (v358.around and meshTurn * v369 or v369 * meshTurn) * meshTurn;
        u351.finishCFrame = visual.CFrame;
        put(u351, visual, "Size", EffectMath.Size(blended(v358.size, u351, age, v356, math_clamp_ret, meshShape.from, meshShape.to)));
        local color = v358.color;

        if color.keyed then
            if typeof(color.own) == "ColorSequence" then
                local own = color.own;
                local v372;

                if color.timed then
                    v372 = color.ease(age / math.max(0.001, color.span or v356)) or math_clamp_ret;
                else
                    v372 = math_clamp_ret;
                end;

                put(u351, visual, "Color", gradientColor(u351, "colorGradient", own, v372));
            else
                put(u351, visual, "Color", blended(color, u351, age, v356, math_clamp_ret, fromPart.Color, toPart.Color));
            end;
        end;

        put(u351, visual, "Transparency", blended(v358.transparency, u351, age, v356, math_clamp_ret, v358.partFirst, v358.partLast));
        local v373 = visual:FindFirstChildOfClass("SpecialMesh");

        if v363 and (v364 and v373) then
            put(u351, v373, "Scale", blended(v358.scale, u351, age, v356, math_clamp_ret, meshShape.scaleFrom or v363.Scale, meshShape.scaleTo or v364.Scale));

            if v358.offset.keyed then
                put(u351, v373, "Offset", blended(v358.offset, u351, age, v356, math_clamp_ret, v363.Offset, v364.Offset));
            end;

            if v358.vertexColor.keyed then
                put(u351, v373, "VertexColor", blended(v358.vertexColor, u351, age, v356, math_clamp_ret, v363.VertexColor, v364.VertexColor));
            end;

            EffectFlipbook.Apply(source, v373, age, v356);
            EffectFlipbook.Apply(v363, v373, age, v356);
        end;

        EffectFlipbook.Apply(source, visual, age, v356);
        EffectFlipbook.Apply(fromPart, visual, age, v356);

        if u351.legacyFrames then
            local legacyFrames = u351.legacyFrames;
            local legacyDecal = u351.legacyDecal;
            local v374 = EffectMath.Ease(nil, age / math.max(0.001, v356), nil, nil, EffectMath.OUT_CUBIC);
            local math_round_ret = math.round(#legacyFrames * v374);
            local v375 = legacyFrames[math.max(math_round_ret, 1)];

            if v375 then
                put(u351, legacyDecal, "Texture", v375.Texture);
                put(u351, legacyDecal, "Color3", v375.Color3);
                put(u351, legacyDecal, "ZIndex", v375.ZIndex);
            end;

            local decalFirst = v358.decalFirst;
            local decalLast = v358.decalLast;
            local fadeOffset = v358.fadeOffset;

            if fadeOffset <= 0 then
                put(u351, legacyDecal, "Transparency", EffectMath.Lerp(decalFirst, decalLast, v374));
            elseif decalFirst ~= decalLast then
                put(u351, legacyDecal, "Transparency", EffectMath.Lerp(decalFirst, decalLast, EffectMath.Ease(nil, age / math.max(0.001, v356 + fadeOffset), nil, nil, EffectMath.OUT_CUBIC)));
            end;
        else
            local decalGradient = v358.decalGradient;

            for _, v in decalsOf(u351) do
                local v376 = v[1];
                local v377 = v[2];
                local v378 = decalPlan(v358, v376);

                if v378.uv and v377.Parent then
                    EffectFlipbook.UV(v376, v377, age, v356);
                end;

                if v376.Parent == fromPart and v377.Parent then
                    local v379 = toPart:FindFirstChild(v376.Name);
                    local v380;

                    if v379 == nil then
                        v380 = false;
                    else
                        v380 = v379:IsA("Decal");
                    end;

                    if v380 or (v358.decalShared or v378.transparency.keyed) then
                        local v381 = v380 and u351.childFlipbooks and u351.childFlipbooks[v376];

                        if decalGradient then
                            local math_max_ret = math.max(v376.Color3.R, v376.Color3.G, v376.Color3.B);
                            local v382;

                            if v358.decalColor.timed then
                                local decalColor = v358.decalColor;
                                v382 = decalColor.ease(age / math.max(0.001, decalColor.span or v356)) or math_clamp_ret;
                            else
                                v382 = math_clamp_ret;
                            end;

                            put(u351, v377, "Color3", EffectMath.Glow(gradientColor(u351, "decalGradient", decalGradient, v382), math_max_ret > 1 and math_max_ret and math_max_ret or 1));
                        elseif v380 and u351.ownMesh then
                            put(u351, v377, "Color3", blended(v378.color, u351, age, v356, math_clamp_ret, v376.Color3, v379.Color3, EffectMath.Blend));
                        elseif v380 and v376.Color3 ~= v379.Color3 then
                            local v383 = u351.decalColor[v377] or v376.Color3;
                            local color2 = v378.color;
                            local v384 = color2.ease(age / math.max(0.001, color2.span or v356));

                            for i = 1, (v378.flipbook or v381) and 1 or 2 do
                                v383 = EffectMath.Blend(v383, v379.Color3, v384);
                                local _ = i;
                            end;

                            u351.decalColor[v377] = v383;
                            put(u351, v377, "Color3", v383);
                        end;

                        put(u351, v377, "Transparency", decalFade(v358, v378, v376, v380, u351, age, v356, math_clamp_ret));

                        if v380 then
                            EffectFlipbook.Apply(v376, v377, age, v356);

                            if v381 then
                                local v385 = EffectFlipbook.Index(v376, age, v356, #v381, v377);

                                if v385 then
                                    put(u351, v377, "Texture", v381[v385]);
                                end;
                            end;
                        end;
                    end;
                end;
            end;
        end;
    elseif kind == "Spin" then
        if u351.spinHeld and not u351.still then
            local v386;

            if RunService:IsRunning() or not RunService:IsStudio() then
                v386 = false;
            else
                local v387;
                v386, v387 = pcall(function() -- Line: 735
                    -- upvalues: ChangeHistoryService (ref)
                    return ChangeHistoryService:IsRecordingInProgress();
                end);

                if v386 then
                    v386 = v387 == true;
                end;
            end;

            if not v386 then
                local math_max_ret = math.max(1e-6, v356);
                local spinParent2 = u351.spinParent;
                local v388 = Get(source, "SyncPosition");

                if v388 == nil then
                    v388 = false;
                end;

                source:PivotTo((v388 == true and spinParent2 and EffectMath.Origin(spinParent2) or u351.pivot) * EffectMath.Rotation(EffectMath.Vector(source, "SpinRotation") * math.min(age, math_max_ret)));
                local v389 = EffectMath.Number(source, "Scale_Start", 1);
                local v390 = EffectMath.Number(source, "Scale_End", 1);
                local v391 = v389 == v390 and v389 and v389 or EffectMath.Lerp(v389, v390, EffectMath.Curve(source, "Scale", u351.realAge / math_max_ret, EffectMath.OUT_CUBIC));
                local math_max_ret2 = math.max(0.001, v391);
                local v392 = source:GetScale() - math_max_ret2;

                if math.abs(v392) > 1e-6 then
                    source:ScaleTo(math_max_ret2);
                end;
            end;
        end;
    elseif kind == "Screen" then
        if u351.screenVisual ~= u351.visual then
            local visual = u351.visual;
            u351.screenVisual = visual;
            placeScreen(u351);
            EffectMath.OnRender(visual, function() -- Line: 1611
                -- upvalues: u351 (copy), visual (copy), placeScreen (ref)
                if u351.dead or (u351.visual ~= visual or not visual.Parent) then
                    return false;
                end;

                placeScreen(u351);

                return true;
            end, true);
        end;

        local v393 = Get(source, "EffectDuration") == nil and Get(source, "Duration") == nil and Get(source, "Lifetime") == nil and not source:HasTag("VFXGodScreen");

        if not v393 then
            if p353 then
                u351.writes = {};
            end;

            put(u351, u351.visual, "Transparency", EffectMath.Animated(source, "Transparency", age, v356, EffectMath.Animated(source, "Part_Transparency", age, v356, source.Transparency, u351.seed), u351.seed));

            for i, v in u351.map do
                if i:IsA("Decal") and v.Parent then
                    put(u351, v, "Transparency", EffectMath.Animated(i, "Transparency", age, v356, i.Transparency, u351.seed));
                    EffectFlipbook.Apply(i, v, age, v356);
                    EffectFlipbook.UV(i, v, age, v356);
                end;
            end;
        end;
    elseif kind == "Path" then
        EffectBezier.Update(u351, p352, p353, v355);
    elseif kind == "Charge" then
        EffectCharge.Update(u351, p352, p353);
    elseif kind == "MeshTrail" then
        EffectMeshTrail.Update(u351, p352, p353);
    else
        if kind == "Lightning" then
            EffectLightning.Update(u351, p352, p353, v355);

            return;
        end;

        if kind == "Shockwave" then
            EffectCrater.Update(u351, p352, p353, v355);

            return;
        end;

        if kind == "AfterImage" then
            EffectAfterImage.Update(u351, p352, p353);
        elseif kind == "OutlineRim" then
            EffectOutlineRim.Update(u351, p352, p353);
        elseif kind == "Hide" then
            EffectHide.Update(u351);
        elseif kind ~= "PositionAttach" and kind ~= "CFrameAttach" or u351.inert then
            if not (kind ~= "Tween" and kind ~= "Randomizer" or u351.inert) then
                if p353 then
                    local source2 = u351.source;
                    local initial = u351.initial;
                    local v394 = Get(source2, "_START_VALUE");

                    if v394 == nil then
                        v394 = initial;
                    end;

                    u351.first = v394;
                    local first = u351.first;
                    local v395 = Get(source2, "_END_VALUE");

                    if v395 == nil then
                        v395 = first;
                    end;

                    u351.lastValue = v395;

                    if typeof(u351.first) ~= typeof(u351.lastValue) then
                        u351.lastValue = u351.first;
                    end;
                end;

                local v396 = kind == "Randomizer" and EffectMath.Ease(Get(source, "Weight_Curve"), u351.seed, source, "Weight") or EffectMath.Ease(Get(source, "Easing_Curve"), math_clamp_ret, source, "Easing");

                if v396 ~= u351.alpha or p353 then
                    u351.alpha = v396;
                    local v397 = EffectMath.Tween(u351.first, u351.lastValue, v396);
                    u351.last = v397;

                    if u351.stack.owners[#u351.stack.owners] == u351 then
                        local target2 = u351.target;

                        if u351.attribute then
                            Attributes.Set(target2, u351.key, v397);
                        else
                            local v398;

                            if u351.frame then
                                local v399;

                                if target2 == u351.target then
                                    v399 = u351.frame;
                                else
                                    local copyFrames = u351.copyFrames;

                                    if not copyFrames then
                                        copyFrames = {};
                                        u351.copyFrames = copyFrames;
                                    end;

                                    v399 = copyFrames[target2];

                                    if not v399 then
                                        v399 = target2[u351.key];
                                        copyFrames[target2] = v399;
                                    end;
                                end;

                                v398 = v399 * v397;
                            else
                                v398 = v397;
                            end;

                            target2[u351.key] = v398;
                        end;

                        mirror(u351, v397);
                        local v400;

                        if u351.attribute then
                            v400 = Get(u351.target, u351.key);
                        else
                            v400 = u351.target[u351.key];

                            if u351.frame then
                                v400 = u351.frame:ToObjectSpace(v400);
                            end;
                        end;

                        u351.written = v400;
                    end;
                end;
            end;
        else
            if p353 then
                u351.attachOffset = Get(source, "Offset");
            end;

            if u351.attachTo.Parent then
                if kind == "CFrameAttach" then
                    local v401 = u351.attachTo.CFrame * (typeof(u351.attachOffset) == "CFrame" and u351.attachOffset or CFrame.identity);
                    u351.last = v401;

                    if u351.stack.owners[#u351.stack.owners] == u351 then
                        local target2 = u351.target;

                        if u351.attribute then
                            Attributes.Set(target2, u351.key, v401);
                        else
                            local v402;

                            if u351.frame then
                                local v403;

                                if target2 == u351.target then
                                    v403 = u351.frame;
                                else
                                    local copyFrames = u351.copyFrames;

                                    if not copyFrames then
                                        copyFrames = {};
                                        u351.copyFrames = copyFrames;
                                    end;

                                    v403 = copyFrames[target2];

                                    if not v403 then
                                        v403 = target2[u351.key];
                                        copyFrames[target2] = v403;
                                    end;
                                end;

                                v402 = v403 * v401;
                            else
                                v402 = v401;
                            end;

                            target2[u351.key] = v402;
                        end;

                        mirror(u351, v401);
                        local v404;

                        if u351.attribute then
                            v404 = Get(u351.target, u351.key);
                        else
                            v404 = u351.target[u351.key];

                            if u351.frame then
                                v404 = u351.frame:ToObjectSpace(v404);
                            end;
                        end;

                        u351.written = v404;
                    end;
                else
                    local v405 = u351.attachTo.Position + (typeof(u351.attachOffset) == "Vector3" and (u351.attachOffset or Vector3.new(0, 0, 0)) or Vector3.new(0, 0, 0));
                    u351.last = v405;

                    if u351.stack.owners[#u351.stack.owners] == u351 then
                        local target2 = u351.target;

                        if u351.attribute then
                            Attributes.Set(target2, u351.key, v405);
                        else
                            local v406;

                            if u351.frame then
                                local v407;

                                if target2 == u351.target then
                                    v407 = u351.frame;
                                else
                                    local copyFrames = u351.copyFrames;

                                    if not copyFrames then
                                        copyFrames = {};
                                        u351.copyFrames = copyFrames;
                                    end;

                                    v407 = copyFrames[target2];

                                    if not v407 then
                                        v407 = target2[u351.key];
                                        copyFrames[target2] = v407;
                                    end;
                                end;

                                v406 = v407 * v405;
                            else
                                v406 = v405;
                            end;

                            target2[u351.key] = v406;
                        end;

                        mirror(u351, v405);
                        local v408;

                        if u351.attribute then
                            v408 = Get(u351.target, u351.key);
                        else
                            v408 = u351.target[u351.key];

                            if u351.frame then
                                v408 = u351.frame:ToObjectSpace(v408);
                            end;
                        end;

                        u351.written = v408;
                    end;
                end;
            end;
        end;
    end;

    updateChildren(u351);
end;

local function speedRamp(p409) -- Line: 1688
    -- upvalues: EffectMath (copy)
    return EffectMath.Number(p409, "Speed_Start", 1) ~= EffectMath.Number(p409, "Speed_End", 1) and EffectMath.Number(p409, "Speed_Duration", 0.1) or 0;
end;

function u1.TimeScale(p410, p411, p412) -- Line: 1695
    -- upvalues: Get (copy), u1 (copy), EffectMath (copy)
    if Get(p410, "TimeScale") == nil and Get(p410, "TimeScale_Start") == nil and Get(p410, "TimeScale_End") == nil then
        return 1;
    end;

    local v413 = u1.MotionDuration(p410, "Mesh", p412);
    local v414 = EffectMath.Animated(p410, "TimeScale", p411, v413, 1, p412, EffectMath.OUT_CUBIC, 1);

    return (typeof(v414) ~= "number" or v414 ~= v414) and 1 or math.clamp(v414, 0, 100);
end;

local function timeScaleRamp(p415, p416) -- Line: 1708
    -- upvalues: Get (copy), EffectMath (copy), u1 (copy)
    return Get(p415, "TimeScale_Start") == nil and Get(p415, "TimeScale_End") == nil and typeof(Get(p415, "TimeScale")) ~= "NumberSequence" and 0 or EffectMath.Finite(Get(p415, "TimeScale_Duration"), u1.MotionDuration(p415, "Mesh", p416));
end;

function u1.Finished(p417) -- Line: 1717
    -- upvalues: Get (copy), othersPlaying (copy), EffectMath (copy), childTail (copy), timeScaleRamp (copy), waiting (copy)
    local kind = p417.kind;

    if not p417.managed then
        if kind == "Tween" or (kind == "Randomizer" or kind == "CameraShake") then
            local source = p417.source;

            if kind == "Randomizer" and (Get(source, "EffectDuration") == nil and Get(source, "Duration") == nil and Get(source, "Lifetime") == nil) then
                return not othersPlaying(p417);
            end;

            if kind == "Tween" and ((p417.speed or 1) <= 1e-9 and (not p417.reverse or Get(source, "EffectDuration") == nil)) and (p417.elapsed or 0) >= (EffectMath.Number(source, "Speed_Start", 1) == EffectMath.Number(source, "Speed_End", 1) and 0 or (EffectMath.Number(source, "Speed_Duration", 0.1) or 0)) then
                return true;
            end;

            if p417.reverse then
                return p417.age <= 0;
            end;

            return p417.age >= p417.duration;
        end;

        if p417.continuous and (kind == "AfterImage" or (kind == "OutlineRim" or (kind == "Hide" or (kind == "PositionAttach" or kind == "CFrameAttach")))) then
            return false;
        end;

        local v418 = p417.childClock or p417.age;
        local v419;

        if p417.reverse and p417.age <= 0 then
            v419 = true;
        else
            v419 = not p417.reverse;

            if v419 then
                if p417.age >= p417.duration then
                    v419 = childTail(p417) <= v418;
                else
                    v419 = false;
                end;
            end;
        end;

        p417.ready = v419;

        if kind == "Hide" and p417.stopEmission then
            p417.ready = true;
        end;

        if kind == "Mesh" and (not p417.ready and (p417.speed or 1) <= 1e-9) then
            local v420 = p417.elapsed or 0;
            local source = p417.source;
            local v421 = EffectMath.Number(source, "Speed_Start", 1) == EffectMath.Number(source, "Speed_End", 1) and 0 or (EffectMath.Number(source, "Speed_Duration", 0.1) or 0);

            if math.max(v421, timeScaleRamp(p417.source, p417.seed)) <= v420 and childTail(p417) <= v418 then
                p417.ready = true;
            end;
        end;

        if kind == "Spin" then
            local source = p417.source;

            if (EffectMath.Number(source, "SpinSpeed_Start", 0) == EffectMath.Number(source, "SpinSpeed_End", 1) and 0 or (EffectMath.Number(source, "SpinSpeed_Duration", 0.1) or 0)) > (p417.elapsed or 0) then
                p417.ready = false;
            elseif (p417.speed or 1) <= 0 then
                p417.ready = true;
            end;

            if p417.still then
                p417.ready = not p417.continuous and not p417.company;
            end;
        end;
    end;

    if not p417.ready then
        p417.holding = nil;

        return false;
    end;

    if p417.EmitFinish and kind == "Mesh" then
        local v422;

        if p417.visual and p417.visual.Parent then
            v422 = p417.visual or nil;
        else
            v422 = nil;
        end;

        p417.EmitFinish(p417.finishCFrame, p417.visual and p417.visual.Size, v422);
    end;

    if kind == "Mesh" or (kind == "Screen" or (kind == "Scatter" or p417.childrenClosed)) then
        p417.holding = waiting(p417);

        if p417.holding then
            return false;
        end;
    end;

    local group = p417.group;

    if group then
        for i = 1, #group do
            local v423 = group[i];

            if not (v423.dead or v423.ready and not v423.holding) then
                return false;
            end;

            local _ = i;
        end;
    end;

    if kind ~= "Path" then
        return true;
    end;

    local v424 = group or p417;

    if not v424.releaseAt then
        v424.releaseAt = (p417.elapsed or 0) + math.max(0, EffectMath.Number(p417.source, "DestroyDelay", 0));
    end;

    return (p417.elapsed or 0) >= v424.releaseAt;
end;

function u1.Remove(p425) -- Line: 1811
    -- upvalues: CameraMotion (copy), release (copy), EffectLightning (copy), EffectCrater (copy), EffectBezier (copy), EffectMeshTrail (copy), EffectHide (copy), endSpin (copy), unhide (copy), Driven (copy), parkCopy (copy)
    if p425.dead then
        return;
    end;

    if p425.kind == "CameraShake" then
        CameraMotion.Remove(p425);
    end;

    if p425.stack then
        release(p425);
    end;

    if p425.kind == "Lightning" then
        EffectLightning.Remove(p425);
    elseif p425.kind == "Shockwave" then
        EffectCrater.Remove(p425);
    elseif p425.kind == "Path" then
        EffectBezier.Remove(p425);
    elseif p425.kind == "MeshTrail" then
        EffectMeshTrail.Remove(p425);
    elseif p425.kind == "Hide" then
        EffectHide.Remove(p425);
    elseif p425.kind == "Spin" then
        endSpin(p425);
    end;

    unhide(p425);
    local map = p425.map;

    if map then
        Driven.MirrorMap(map, false);
    end;

    if p425.copyPool then
        local copyPool = p425.copyPool;
        copyPool.out = copyPool.out - 1;
        p425.copyPool = nil;
    end;

    p425.afterImage = nil;
    p425.outlineRim = nil;

    if p425.holder and (p425.kind ~= "Mesh" or not (p425.finished and parkCopy(p425))) then
        p425.holder:Destroy();
    end;
end;

return u1;