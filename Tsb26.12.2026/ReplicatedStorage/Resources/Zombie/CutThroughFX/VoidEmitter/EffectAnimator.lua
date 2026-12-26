-- ModuleScript: EffectAnimator
-- Path: ReplicatedStorage/Resources/Zombie/CutThroughFX/VoidEmitter/EffectAnimator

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
local EffectBurst = require(script.Parent.EffectBurst);
local EffectLightning = require(script.Parent.EffectLightning);
local EffectFlipbook = require(script.Parent.EffectFlipbook);
local EffectAfterImage = require(script.Parent.EffectAfterImage);
local EffectOutlineRim = require(script.Parent.EffectOutlineRim);
local EffectHide = require(script.Parent.EffectHide);
local EffectColorTint = require(script.Parent.EffectColorTint);
local EffectScreen = require(script.Parent.EffectScreen);
local EffectRegistry = require(script.Parent.EffectRegistry);
local Driven = require(script.Parent.Runtime.Driven);
local Adornee = require(script.Parent.Runtime.Adornee);
local Ground = require(script.Parent.Runtime.Ground);
local TimeScale = require(script.Parent.Runtime.TimeScale);
local RunService = game:GetService("RunService");
local Lighting = game:GetService("Lighting");
local u1 = {};
local u2 = {};
local u3 = {};

local function moveOne(p4, p5) -- Line: 31
    p4.CFrame = p5;
end;

function u1.FlushMoves() -- Line: 34
    -- upvalues: u2 (copy), u3 (copy), moveOne (copy)
    if u2[1] == nil then
        return;
    end;

    if not pcall(workspace.BulkMoveTo, workspace, u2, u3, Enum.BulkMoveMode.FireCFrameChanged) then
        for i, v in u2 do
            pcall(moveOne, v, u3[i]);
        end;
    end;

    table.clear(u2);
    table.clear(u3);
end;

local u6 = setmetatable({}, {
    __mode = "k"
});
local u7 = setmetatable({}, {
    __mode = "k"
});
local u8 = setmetatable({}, {
    __mode = "k"
});
local u9 = {
    TweenProperty = true,
    TweenAttribute = true
};

local function attr(p10, p11, p12) -- Line: 50
    -- upvalues: Get (copy)
    local v13 = Get(p10, p11);

    if v13 == nil then
        return p12;
    end;

    return v13;
end;

local u14 = setmetatable({}, {
    __mode = "k"
});

local function warnOnce(p15, p16) -- Line: 58
    -- upvalues: u14 (copy)
    if u14[p15] then
        return;
    end;

    u14[p15] = true;
    warn(("VoidEmitter: %s %s"):format(p15:GetFullName(), p16));
end;

local function value(p17, p18, p19, p20) -- Line: 65
    -- upvalues: EffectMath (copy), Get (copy)
    return EffectMath.Sample(Get(p17, p18), 0, p19, p20);
end;

local function clone(p21, p22) -- Line: 68
    -- upvalues: LiveSource (copy), Driven (copy)
    local v23 = p21:Clone();
    assert(v23, "Effect must be Archivable");
    local v24 = LiveSource.Map(p21, v23);
    local Descendants = v23:GetDescendants();
    table.insert(Descendants, v23);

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

    v23.Archivable = false;
    v23.Parent = p22;
    Driven.MirrorMap(v24, true);

    return v23, v24;
end;

local function placePart(p25, p26) -- Line: 98
    local v27 = p26 * p25.CFrame:Inverse();
    local v28 = {};

    for _, descendant in p25:GetDescendants() do
        if descendant:IsA("Model") and not descendant.PrimaryPart then
            v28[descendant] = descendant:GetPivot();
        end;
    end;

    for _, descendant in p25:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.CFrame = v27 * descendant.CFrame;
        end;
    end;

    p25.CFrame = p26;

    for i, v in v28 do
        i.WorldPivot = v27 * v;
    end;
end;

local function placeScreen(p29) -- Line: 116
    -- upvalues: EffectScreen (copy), placePart (copy)
    local v30, v31 = EffectScreen.Placement(p29.source, p29.source.Size.Z);

    if not v30 then
        return;
    end;

    p29.visual.Size = v31;
    placePart(p29.visual, v30);
end;

local Target = Adornee.Target;
u1.Target = Target;

local function worldFrames(p32, p33) -- Line: 128
    -- upvalues: Get (copy)
    if Get(p32, "EffectDuration") == nil then
        if typeof(Get(p32, "Easing_Curve")) == "string" or Get(p32, "Duration") ~= nil then
            return true;
        end;

        for _, v in { "_START_VALUE", "_END_VALUE" } do
            local v34 = Get(p32, v);

            if typeof(v34) == "CFrame" and (v34.Position - p33.Position).Magnitude < 0.001 then
                return true;
            end;
        end;
    end;

    local v35 = Get(p32, "_START_VALUE");

    if typeof(v35) ~= "CFrame" then
        v35 = Get(p32, "_END_VALUE");
    end;

    if typeof(v35) == "CFrame" then
        return (v35.Position - p33.Position).Magnitude < v35.Position.Magnitude;
    end;

    return false;
end;

u1.WorldFrames = worldFrames;

local function fieldGet(p36) -- Line: 150
    -- upvalues: Get (copy)
    if p36.attribute then
        return Get(p36.target, p36.key);
    end;

    local v37 = p36.target[p36.key];

    if p36.frame then
        return p36.frame:ToObjectSpace(v37);
    end;

    return v37;
end;

local function frameOf(p38, p39) -- Line: 160
    if p39 == p38.target then
        return p38.frame;
    end;

    local copyFrames = p38.copyFrames;

    if not copyFrames then
        copyFrames = {};
        p38.copyFrames = copyFrames;
    end;

    local v40 = copyFrames[p39];

    if not v40 then
        v40 = p39[p38.key];
        copyFrames[p39] = v40;
    end;

    return v40;
end;

local function setOn(p41, p42, p43) -- Line: 176
    -- upvalues: Attributes (copy)
    if p42.attribute then
        Attributes.Set(p41, p42.key, p43);

        return;
    end;

    if p42.frame then
        local v44;

        if p41 == p42.target then
            v44 = p42.frame;
        else
            local copyFrames = p42.copyFrames;

            if not copyFrames then
                copyFrames = {};
                p42.copyFrames = copyFrames;
            end;

            v44 = copyFrames[p41];

            if not v44 then
                v44 = p41[p42.key];
                copyFrames[p41] = v44;
            end;
        end;

        p43 = v44 * p43;
    end;

    p41[p42.key] = p43;
end;

local function mirror(p45, p46) -- Line: 186
    -- upvalues: Driven (copy), setOn (copy)
    local v47 = Driven.Mirrors(p45.target);

    if not v47 then
        return;
    end;

    for i in v47 do
        if i.Parent then
            pcall(setOn, i, p45, p46);
        end;
    end;
end;

local function fieldSet(p48, p49) -- Line: 197
    -- upvalues: Attributes (copy), mirror (copy)
    local target = p48.target;

    if p48.attribute then
        Attributes.Set(target, p48.key, p49);
    else
        local v50;

        if p48.frame then
            local v51;

            if target == p48.target then
                v51 = p48.frame;
            else
                local copyFrames = p48.copyFrames;

                if not copyFrames then
                    copyFrames = {};
                    p48.copyFrames = copyFrames;
                end;

                v51 = copyFrames[target];

                if not v51 then
                    v51 = target[p48.key];
                    copyFrames[target] = v51;
                end;
            end;

            v50 = v51 * p49;
        else
            v50 = p49;
        end;

        target[p48.key] = v50;
    end;

    mirror(p48, p49);
end;

local function acquire(p52) -- Line: 201
    -- upvalues: u6 (copy), Get (copy), u7 (copy), Driven (copy)
    local v53 = u6[p52.target] or {};
    u6[p52.target] = v53;
    local v54 = (p52.attribute and "@" or ".") .. p52.key;
    local v55 = v53[v54];

    if v55 and p52.frame then
        p52.frame = v55.frame or p52.frame;
    end;

    if not v55 then
        local v56;

        if p52.attribute then
            v56 = Get(p52.target, p52.key);
        else
            v56 = p52.target[p52.key];

            if p52.frame then
                v56 = p52.frame:ToObjectSpace(v56);
            end;
        end;

        if not (p52.attribute or (p52.key ~= "Enabled" or u7[p52.target] == nil)) then
            v56 = u7[p52.target];
        end;

        v55 = {
            base = v56,
            frame = p52.frame,
            owners = {}
        };
        v53[v54] = v55;
    end;

    p52.stack = v55;
    p52.fieldId = v54;
    table.insert(v55.owners, p52);
    local v57;

    if p52.attribute then
        v57 = Get(p52.target, p52.key);
    else
        v57 = p52.target[p52.key];

        if p52.frame then
            v57 = p52.frame:ToObjectSpace(v57);
        end;
    end;

    p52.initial = v57;
    p52.drivenKey = p52.attribute and "@" .. p52.key or p52.key;
    Driven.Begin(p52.target, p52.drivenKey);
end;

local function write(p58, p59, p60) -- Line: 223
    -- upvalues: Attributes (copy), mirror (copy), Get (copy)
    p58.last = p59;

    if p58.stack.owners[#p58.stack.owners] == p58 then
        if p60 and p60 ~= 1 then
            p59 = p59 * p60;
        end;

        local target = p58.target;

        if p58.attribute then
            Attributes.Set(target, p58.key, p59);
        else
            local v61;

            if p58.frame then
                local v62;

                if target == p58.target then
                    v62 = p58.frame;
                else
                    local copyFrames = p58.copyFrames;

                    if not copyFrames then
                        copyFrames = {};
                        p58.copyFrames = copyFrames;
                    end;

                    v62 = copyFrames[target];

                    if not v62 then
                        v62 = target[p58.key];
                        copyFrames[target] = v62;
                    end;
                end;

                v61 = v62 * p59;
            else
                v61 = p59;
            end;

            target[p58.key] = v61;
        end;

        mirror(p58, p59);
        local v63;

        if p58.attribute then
            v63 = Get(p58.target, p58.key);
        else
            v63 = p58.target[p58.key];

            if p58.frame then
                v63 = p58.frame:ToObjectSpace(v63);
            end;
        end;

        p58.written = v63;
    end;
end;

local function release(p64) -- Line: 230
    -- upvalues: LiveSource (copy), Get (copy), Attributes (copy), mirror (copy), u7 (copy), u6 (copy), Driven (copy)
    if not p64.stack then
        return;
    end;

    local stack = p64.stack;
    local v65 = stack.owners[#stack.owners] == p64;
    local table_find_ret = table.find(stack.owners, p64);

    if table_find_ret then
        table.remove(stack.owners, table_find_ret);
    end;

    if v65 and p64.target.Parent then
        local Equal = LiveSource.Equal;
        local v66;

        if p64.attribute then
            v66 = Get(p64.target, p64.key);
        else
            v66 = p64.target[p64.key];

            if p64.frame then
                v66 = p64.frame:ToObjectSpace(v66);
            end;
        end;

        if Equal(v66, p64.written) then
            local v67 = stack.owners[#stack.owners];

            if v67 then
                local v68 = v67.last or v67.initial;
                local target = p64.target;

                if p64.attribute then
                    Attributes.Set(target, p64.key, v68);
                else
                    local v69;

                    if p64.frame then
                        local v70;

                        if target == p64.target then
                            v70 = p64.frame;
                        else
                            local copyFrames = p64.copyFrames;

                            if not copyFrames then
                                copyFrames = {};
                                p64.copyFrames = copyFrames;
                            end;

                            v70 = copyFrames[target];

                            if not v70 then
                                v70 = target[p64.key];
                                copyFrames[target] = v70;
                            end;
                        end;

                        v69 = v70 * v68;
                    else
                        v69 = v68;
                    end;

                    target[p64.key] = v69;
                end;

                mirror(p64, v68);
                local v71;

                if p64.attribute then
                    v71 = Get(p64.target, p64.key);
                else
                    v71 = p64.target[p64.key];

                    if p64.frame then
                        v71 = p64.frame:ToObjectSpace(v71);
                    end;
                end;

                v67.written = v71;
                v67.writtenPace = nil;
            else
                local v72 = Get(p64.source, "ResetOnFinish");

                if v72 == nil and true or v72 then
                    local v73 = not (p64.attribute or (p64.key ~= "Enabled" or u7[p64.target] == nil)) and true or stack.base;

                    if p64.kind == "Randomizer" then
                        local target = p64.target;

                        if p64.attribute then
                            Attributes.Set(target, p64.key, v73);
                        else
                            if p64.frame then
                                local v74;

                                if target == p64.target then
                                    v74 = p64.frame;
                                else
                                    local copyFrames = p64.copyFrames;

                                    if not copyFrames then
                                        copyFrames = {};
                                        p64.copyFrames = copyFrames;
                                    end;

                                    v74 = copyFrames[target];

                                    if not v74 then
                                        v74 = target[p64.key];
                                        copyFrames[target] = v74;
                                    end;
                                end;

                                v73 = v74 * v73;
                            end;

                            target[p64.key] = v73;
                        end;
                    else
                        if p64.kind == "Tween" and (Get(p64.source, "EffectDuration") == nil and Get(p64.source, "_START_VALUE")) then
                            v73 = p64.first or v73;
                        end;

                        local target = p64.target;

                        if p64.attribute then
                            Attributes.Set(target, p64.key, v73);
                        else
                            local v75;

                            if p64.frame then
                                local v76;

                                if target == p64.target then
                                    v76 = p64.frame;
                                else
                                    local copyFrames = p64.copyFrames;

                                    if not copyFrames then
                                        copyFrames = {};
                                        p64.copyFrames = copyFrames;
                                    end;

                                    v76 = copyFrames[target];

                                    if not v76 then
                                        v76 = target[p64.key];
                                        copyFrames[target] = v76;
                                    end;
                                end;

                                v75 = v76 * v73;
                            else
                                v75 = v73;
                            end;

                            target[p64.key] = v75;
                        end;

                        mirror(p64, v73);
                    end;
                end;
            end;
        end;
    end;

    if #stack.owners == 0 then
        u6[p64.target][p64.fieldId] = nil;
    end;

    Driven.End(p64.target, p64.drivenKey);
    p64.stack = nil;
end;

local function tweenValues(p77) -- Line: 271
    -- upvalues: Get (copy)
    local source = p77.source;
    local initial = p77.initial;
    local v78 = Get(source, "_START_VALUE");

    if v78 ~= nil then
        initial = v78;
    end;

    p77.first = initial;
    local first = p77.first;
    local v79 = Get(source, "_END_VALUE");

    if v79 == nil then
        v79 = first;
    end;

    p77.lastValue = v79;

    if typeof(p77.first) ~= typeof(p77.lastValue) then
        p77.lastValue = p77.first;
    end;
end;

local function tweenValue(p80, p81) -- Line: 279
    -- upvalues: EffectMath (copy)
    return EffectMath.Tween(p80.first, p80.lastValue, p81);
end;

local u82 = setmetatable({}, {
    __mode = "k"
});

local function renders(p83) -- Line: 284
    -- upvalues: Lighting (copy)
    local Parent = p83.Parent;
    local v84;

    if Parent == Lighting then
        v84 = true;
    elseif Parent == nil then
        v84 = false;
    else
        v84 = Parent == workspace.CurrentCamera;
    end;

    return v84;
end;

local function useLightingCopy(p85) -- Line: 288
    -- upvalues: Lighting (copy), u82 (copy)
    local target = p85.target;

    if target:IsA("PostEffect") then
        local Parent = target.Parent;
        local v86;

        if Parent == Lighting then
            v86 = true;
        elseif Parent == nil then
            v86 = false;
        else
            v86 = Parent == workspace.CurrentCamera;
        end;

        if not v86 then
            local v87 = u82[target];

            if not (v87 and v87.copy.Parent) then
                local success, result = pcall(target.Clone, target);

                if not (success and result) then
                    return;
                end;

                result:ClearAllChildren();

                for _, v in result:GetTags() do
                    result:RemoveTag(v);
                end;

                result.Archivable = false;
                result.Parent = Lighting;
                v87 = {
                    count = 0,
                    copy = result
                };
                u82[target] = v87;
            end;

            v87.count = v87.count + 1;
            p85.lighting = v87;
            p85.lightingEffect = target;
            p85.target = v87.copy;
        end;
    end;
end;

local function dropLightingCopy(p88) -- Line: 312
    -- upvalues: u82 (copy)
    local lighting = p88.lighting;
    p88.lighting = nil;
    lighting.count = lighting.count - 1;

    if lighting.count > 0 then
        return;
    end;

    if u82[p88.lightingEffect] == lighting then
        u82[p88.lightingEffect] = nil;
    end;

    lighting.copy:Destroy();
end;

local function shakeLength(p89) -- Line: 326
    -- upvalues: EffectMath (copy)
    local v90 = EffectMath.Number(p89, "FadeInTime", 0.3);
    local v91 = EffectMath.Number(p89, "FadeOutTime", 2);
    local v92 = EffectMath.Number(p89, "EmitDuration", 0);

    if v92 > 0 then
        return math.clamp(v92 + v91, 0.01, 600);
    end;

    local v93 = v90 + EffectMath.Number(p89, "SustainTime", 1) + v91;

    return math.clamp(v93, 0.01, 600);
end;

local function hasDuration(p94) -- Line: 334
    -- upvalues: Get (copy)
    return (Get(p94, "EffectDuration") ~= nil or Get(p94, "Duration") ~= nil) and true or Get(p94, "Lifetime") ~= nil;
end;

function u1.MotionDuration(p95, p96, p97) -- Line: 339
    -- upvalues: EffectCrater (copy), EffectBezier (copy), EffectCharge (copy), EffectMeshTrail (copy), EffectScatter (copy), EffectRegistry (copy), EffectBurst (copy), EffectLightning (copy), EffectMath (copy), shakeLength (copy), EffectAfterImage (copy), Get (copy)
    if p96 == "Shockwave" then
        return EffectCrater.Duration(p95, p97);
    end;

    if p96 == "Path" then
        return EffectBezier.Duration(p95);
    end;

    if p96 == "Charge" then
        return EffectCharge.Duration(p95, p97);
    end;

    if p96 == "MeshTrail" then
        return EffectMeshTrail.Duration(p95);
    end;

    if p96 == "Scatter" then
        return EffectScatter.Duration(p95);
    end;

    if EffectRegistry.Bursts[p96] then
        return EffectBurst.Duration(p95, p96);
    end;

    if p96 == "Lightning" then
        return EffectLightning.Duration(p95);
    end;

    if p96 == "Spin" then
        local v98 = EffectMath.Number(p95, "SpinDuration", 0.5);

        return math.clamp(v98, 0.01, 600);
    end;

    if p96 == "CameraShake" then
        return shakeLength(p95);
    end;

    if p96 == "AfterImage" then
        return EffectAfterImage.Duration(p95, p97);
    end;

    if p96 == "Hide" or p96 == "ColorTint" then
        local v99 = EffectMath.Number(p95, "EmitDuration", 0);

        if v99 > 0 then
            return math.clamp(v99, 0.01, 600);
        end;
    end;

    if p96 == "Screen" and (Get(p95, "EffectDuration") == nil and Get(p95, "Duration") == nil and Get(p95, "Lifetime") == nil) then
        return 0.01;
    end;

    local v100 = EffectMath.Sample(Get(p95, "Lifetime"), 0, 1, p97);
    local v101 = EffectMath.Sample(Get(p95, "Duration"), 0, v100, p97);
    local v102 = EffectMath.Sample(Get(p95, "EffectDuration"), 0, v101, p97);

    return math.clamp(v102, 0.01, 600);
end;

local function meshFlipbooks(p103, p104) -- Line: 381
    -- upvalues: Get (copy), EffectFlipbook (copy)
    local Start = p103:FindFirstChild("Start");
    local End = p103:FindFirstChild("End");

    if not (Start and (End and (Start:FindFirstChildOfClass("Decal") and Get(p103, "Flipbook") ~= true))) then
        return 0;
    end;

    local v105 = 0;

    for _, child in Start:GetChildren() do
        local v106 = child:IsA("Decal") and End:FindFirstChild(child.Name);

        if v106 and v106:IsA("Decal") then
            if Get(child, "FlipbookEnabled") and Get(child, "FlipbookTextures") ~= nil then
                local Length = EffectFlipbook.Length;
                local v107 = #EffectFlipbook.Decode(Get(child, "FlipbookTextures"));
                v105 = math.max(v105, Length(child, p104, v107));
            else
                local v108 = child;
                local v109 = 0;

                for _, child2 in child:GetChildren() do
                    if child2:IsA("Decal") then
                        v109 = v109 + 1;
                    end;
                end;

                if v109 > 0 then
                    v105 = math.max(v105, EffectFlipbook.Length(v108, p104, v109));
                end;
            end;
        end;
    end;

    return v105;
end;

function u1.Duration(p110, p111, p112) -- Line: 408
    -- upvalues: u1 (copy), EffectRegistry (copy), EffectMath (copy), meshFlipbooks (copy)
    local v113 = u1.MotionDuration(p110, p111, p112);

    if p111 == "Path" or (p111 == "Lightning" or (p111 == "Shockwave" or (p111 == "MeshTrail" or (p111 == "Scatter" or EffectRegistry.Bursts[p111])))) then
        return v113;
    end;

    if p111 == "Spin" then
        return v113 + math.max(0, EffectMath.Number(p110, "ResetDelay", 0));
    end;

    if p111 == "Mesh" then
        local v114 = meshFlipbooks(p110, v113);
        v113 = math.max(v113, v114) + math.max(0, EffectMath.Number(p110, "FlipbookFadeOffset", 0));
    end;

    return v113 + math.max(0, EffectMath.Number(p110, "DestroyDelay", 0));
end;

local function childTail(p115) -- Line: 430
    local v116 = 0;

    for _, v in p115.children or {} do
        v116 = math.max(v116, v.tail or 0);
    end;

    if not p115.childrenClosed then
        for _, v in p115.nestedTails or {} do
            v116 = math.max(v116, v);
        end;
    end;

    return v116;
end;

local function liveChildren(p117) -- Line: 442
    local env = p117.env;

    if not (env and p117.offspring) then
        return false;
    end;

    for _, v in env.records do
        if v.parentRecord == p117 and not v.dead then
            return true;
        end;
    end;

    for _, v in env.schedules do
        if v.parentRecord == p117 and not v.dead then
            return true;
        end;
    end;

    return false;
end;

local function waiting(p118) -- Line: 459
    -- upvalues: liveChildren (copy)
    if not liveChildren(p118) then
        return false;
    end;

    for _, v in p118.env.records do
        if v.parentRecord == p118 and not (v.dead or (v.kind == "Randomizer" or v.kind == "Native" and v.source:IsA("Trail"))) then
            return true;
        end;
    end;

    for _, v in p118.env.schedules do
        if v.parentRecord == p118 and not v.dead then
            return true;
        end;
    end;

    return false;
end;

local function othersPlaying(p119) -- Line: 480
    local env = p119.env;

    if not env then
        return false;
    end;

    for _, v in env.records do
        if v ~= p119 and not (v.dead or (v.kind == "Randomizer" or v.kind == "Native" and v.source:IsA("Trail"))) then
            local parentRecord = p119.parentRecord;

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

local function soundLength(p120) -- Line: 503
    -- upvalues: EffectMath (copy), Get (copy)
    local v121 = EffectMath.Number(p120, "EmitCount", 1);
    local math_floor_ret = math.floor(v121);
    local math_clamp_ret = math.clamp(math_floor_ret, 0, 10000);
    local v122 = EffectMath.Number(p120, "RepeatCount", 1);
    local math_floor_ret2 = math.floor(v122);
    local math_clamp_ret2 = math.clamp(math_floor_ret2, 0, 10000);

    if math_clamp_ret == 0 or math_clamp_ret2 == 0 then
        return 0;
    end;

    local v123 = EffectMath.Number(p120, "EmitDuration", 0);

    if v123 <= 0 then
        v123 = p120.TimeLength / math.max(0.01, p120.PlaybackSpeed);
    end;

    local Finite = EffectMath.Finite;
    local v124 = EffectMath.Sample(Get(p120, "EmitInterval"), 0, 0, 0.5);
    local math_max_ret = math.max(0, Finite(v124, 0));
    local Finite2 = EffectMath.Finite;
    local v125 = EffectMath.Sample(Get(p120, "RepeatInterval"), 0, 0, 0.5);
    local math_max_ret2 = math.max(0, Finite2(v125, 0));

    return (math_clamp_ret - 1) * math_max_ret + math_clamp_ret * (math_clamp_ret2 - 1) * math_max_ret2 + v123;
end;

local function forgeScreen(p126) -- Line: 517
    -- upvalues: Get (copy)
    local v127 = Get(p126, "EffectDuration") == nil and Get(p126, "Duration") == nil and Get(p126, "Lifetime") == nil and not p126:HasTag("VFXGodScreen");

    return v127;
end;

local function excluded(p128) -- Line: 520
    -- upvalues: Get (copy)
    return p128:HasTag("__forge_excludeFromEmit") or (Get(p128, "VFXGodExclude") == true and true or Get(p128, "VoidEmitterBlackList") == true);
end;

local function childEffects(p129) -- Line: 525
    -- upvalues: Get (copy), EffectRegistry (copy), Adornee (copy), EffectMath (copy), value (copy), EffectFlipbook (copy), soundLength (copy), u1 (copy)
    p129.children = {};
    p129.nestedTails = {};
    local v130 = {};
    local v131 = p129.copyRoot or p129.source;
    local v132;

    if p129.kind == "Screen" then
        local source = p129.source;
        v132 = Get(source, "EffectDuration") == nil and Get(source, "Duration") == nil and Get(source, "Lifetime") == nil and not source:HasTag("VFXGodScreen");
    else
        v132 = false;
    end;

    for i, v in p129.map or {} do
        if not (i == v131 or not v.Parent or (i:HasTag("__forge_excludeFromEmit") or (Get(i, "VFXGodExclude") == true or Get(i, "VoidEmitterBlackList") == true))) then
            local Parent = i.Parent;
            local v133 = v;
            local v134 = i;
            local v135 = false;
            local v136 = false;
            local v137 = false;

            while Parent and Parent ~= v131 do
                if not (v132 or Parent.Name ~= "EmitOnFinish" and Parent.Name ~= "EmitOnImpact") then
                    v135 = true;
                    break;
                end;

                if Parent:HasTag("__forge_excludeFromEmit") or (Get(Parent, "VFXGodExclude") == true and true or Get(Parent, "VoidEmitterBlackList") == true) then
                    v136 = true;
                    break;
                end;

                local v138 = EffectRegistry.Kind(Parent, Parent.Parent ~= v131);
                v136 = v138 and (v138 ~= "Native" or (Parent:IsA("Beam") or Parent:IsA("Sound"))) and true or v136;

                if Parent:IsA("BasePart") then
                    v137 = true;
                elseif v137 and (Parent.ClassName == "Attachment" and Parent:HasTag("Shockwave")) then
                    v136 = true;
                end;

                Parent = Parent.Parent;
            end;

            if not (v135 or v136) then
                local v139 = EffectRegistry.Kind(v134, v134.Parent ~= v131);

                if p129.kind ~= "Mesh" or (Adornee.Holder(v134) ~= v131 or v139 ~= "PositionAttach" and v139 ~= "CFrameAttach") then
                    local v140 = v133:IsA("Beam") or v133:IsA("Sound");

                    if v139 and (v139 ~= "Native" or v140) then
                        table.insert(v130, v133);
                        local v141 = EffectMath.Number(v134, "EmitDelay", 0);

                        if v133:IsA("Beam") then
                            local v142 = EffectMath.Sample(Get(v134, "Duration"), 0, 1, 0.5);
                            local math_max_ret = math.max(0, value(v134, "EffectDuration", v142, 0.5));
                            local math_max_ret2 = math.max(math_max_ret, EffectFlipbook.Length(v134, math_max_ret));
                            table.insert(p129.nestedTails, v141 + math_max_ret2);
                        elseif v133:IsA("Sound") then
                            local nestedTails = p129.nestedTails;
                            local v143 = v141 + soundLength(v134);
                            table.insert(nestedTails, v143);
                        else
                            local nestedTails = p129.nestedTails;
                            local v144 = v139 == "Randomizer" and (Get(v134, "EffectDuration") == nil and Get(v134, "Duration") == nil and Get(v134, "Lifetime") == nil) and 0 or v141 + u1.Duration(v134, v139, 0.5);
                            table.insert(nestedTails, v144);

                            if v139 ~= "Spin" then
                                local Descendants = v133:GetDescendants();
                                table.insert(Descendants, v133);

                                for _, v2 in Descendants do
                                    if v2:IsA("BasePart") or v2:IsA("FaceInstance") then
                                        v2.LocalTransparencyModifier = 1;
                                    end;
                                end;
                            end;
                        end;
                    elseif v133:IsA("ParticleEmitter") or (v133:IsA("Trail") or v133:IsA("Light")) then
                        local v145 = {
                            source = v134,
                            visual = v133,
                            start = EffectMath.Number(v134, "EmitDelay", 0),
                            duration = EffectMath.Number(v134, "EmitDuration", 0),
                            lit = not v133:IsA("Light") or v134.Enabled
                        };

                        if v133:IsA("Trail") then
                            v145.start = 0;
                        elseif v133:IsA("ParticleEmitter") then
                            v145.tail = v145.start + v145.duration + EffectMath.EmitterTail(v134, v145.duration, p129.seed);
                        end;

                        table.insert(p129.children, v145);
                    end;
                end;
            end;
        end;
    end;

    if #v130 > 0 and p129.EmitNested then
        p129.EmitNested(v130);
    end;
end;

local function updateChildren(p146) -- Line: 609
    -- upvalues: u1 (copy), EffectMath (copy), TimeScale (copy), Ground (copy)
    local groundDirty = p146.groundDirty;
    p146.groundDirty = nil;

    for _, v in p146.children or {} do
        local visual = v.visual;
        local source = v.source;

        if visual.Parent then
            if p146.childrenClosed then
                if visual.Enabled then
                    visual.Enabled = false;
                end;
            else
                local v147 = (p146.childClock or p146.age) - v.start;

                if v147 >= 0 and not v.started then
                    v.started = true;

                    if visual:IsA("ParticleEmitter") then
                        u1.FlushMoves();
                        local v148 = EffectMath.Number(source, "EmitCount", 1);
                        local math_floor_ret = math.floor(v148);
                        visual:Emit((math.clamp(math_floor_ret, 0, 10000)));
                    elseif visual:IsA("Trail") then
                        visual.Enabled = true;
                    end;
                end;

                if visual:IsA("ParticleEmitter") then
                    local v149;

                    if v147 >= 0 then
                        if v.duration > 0 and v147 < v.duration then
                            v149 = true;
                        else
                            v149 = p146.continuous and source.Enabled;
                        end;
                    else
                        v149 = false;
                    end;

                    if visual.Enabled ~= v149 then
                        visual.Enabled = v149;
                    end;

                    local v150 = p146.pace or 1;

                    if EffectMath.HasTimeScale(source) then
                        local v151 = EffectMath.EmitterTimeScale(source, math.max(0, v147), p146.seed) * v150;
                        local math_clamp_ret = math.clamp(v151, 0, 1);

                        if groundDirty or v.timeScale ~= math_clamp_ret then
                            visual.TimeScale = math_clamp_ret;
                            v.timeScale = math_clamp_ret;
                        end;
                    elseif visual == source then
                        TimeScale.Hold(visual, v150);
                    elseif v150 ~= 1 or v.paced then
                        local v152 = TimeScale.Base(source) * v150;
                        visual.TimeScale = math.clamp(v152, 0, 1);
                    end;

                    v.paced = v150 ~= 1;

                    if v.started and (visual ~= source and (v.ground or Ground.On(source))) then
                        u1.FlushMoves();
                        v.ground = v.ground or Ground.State(visual, p146.map, { p146.visual });
                        Ground.Step(v.ground, source, visual, v147, visual.Enabled, groundDirty);
                    end;
                elseif visual:IsA("Light") then
                    local v153;

                    if v147 >= 0 then
                        v153 = v.lit;
                    else
                        v153 = false;
                    end;

                    if visual.Enabled ~= v153 then
                        visual.Enabled = v153;
                    end;
                end;
            end;
        end;
    end;
end;

local u154 = { "Fire", "Smoke", "Sparkles", "Highlight" };
local u155 = setmetatable({}, {
    __mode = "k"
});

local function hide(p156, p157) -- Line: 705
    -- upvalues: u155 (copy)
    p156.hidden = {};
    local Descendants = p157:GetDescendants();
    table.insert(Descendants, p157);

    for _, v in Descendants do
        if v:IsA("BasePart") or v:IsA("FaceInstance") then
            local v158 = u155[v];

            if v158 then
                v158.count = v158.count + 1;
            else
                u155[v] = {
                    count = 1,
                    value = v.LocalTransparencyModifier
                };
                v.LocalTransparencyModifier = 1;
            end;

            table.insert(p156.hidden, v);
        end;
    end;
end;

local function unhide(p159) -- Line: 722
    -- upvalues: u155 (copy)
    for _, v in p159.hidden or {} do
        local v160 = u155[v];

        if v160 then
            v160.count = v160.count - 1;

            if v160.count <= 0 then
                u155[v] = nil;

                if v.Parent then
                    v.LocalTransparencyModifier = v160.value;
                end;
            end;
        end;
    end;

    p159.hidden = nil;
end;

local ChangeHistoryService = game:GetService("ChangeHistoryService");
local u161 = setmetatable({}, {
    __mode = "k"
});
local u162 = setmetatable({}, {
    __mode = "k"
});
local u163 = setmetatable({}, {
    __mode = "k"
});

function u1.ScaleOf(p164) -- Line: 743
    -- upvalues: u163 (copy)
    while p164 and (p164 ~= workspace and p164 ~= game) do
        if p164:IsA("Model") and not p164:IsA("WorldRoot") then
            return p164:GetScale();
        end;

        local v165 = u163[p164];

        if v165 then
            return v165.scale;
        end;

        p164 = p164.Parent;
    end;

    return 1;
end;

local function scalePivot(p166) -- Line: 757
    -- upvalues: u162 (copy), u163 (copy)
    local Parent = p166.Parent;

    while Parent and (Parent ~= workspace and Parent ~= game) do
        if u162[Parent] then
            return Parent:GetPivot().Position;
        end;

        local v167 = u163[Parent];

        if v167 then
            return v167.pivot;
        end;

        Parent = Parent.Parent;
    end;

    return nil;
end;

local function scaledSequence(p168, p169) -- Line: 771
    local v170 = {};

    for i, v in p168.Keypoints do
        v170[i] = NumberSequenceKeypoint.new(v.Time, v.Value * p169, v.Envelope * p169);
    end;

    return NumberSequence.new(v170);
end;

local u187 = {
    SpecialMesh = function(p171, p172) -- Line: 779, Name: SpecialMesh
        if p171.MeshType == Enum.MeshType.FileMesh then
            p171.Scale = p171.Scale * p172;
        end;

        p171.Offset = p171.Offset * p172;
    end,

    Attachment = function(p173, p174) -- Line: 785, Name: Attachment
        p173.Position = p173.Position * p174;
    end,

    ParticleEmitter = function(p175, p176) -- Line: 788, Name: ParticleEmitter
        -- upvalues: scaledSequence (copy)
        local Speed = p175.Speed;
        p175.Size = scaledSequence(p175.Size, p176);
        p175.Speed = NumberRange.new(Speed.Min * p176, Speed.Max * p176);
        p175.Acceleration = p175.Acceleration * p176;
    end,

    Beam = function(p177, p178) -- Line: 794, Name: Beam
        p177.Width0 = p177.Width0 * p178;
        p177.Width1 = p177.Width1 * p178;
        p177.CurveSize0 = p177.CurveSize0 * p178;
        p177.CurveSize1 = p177.CurveSize1 * p178;
    end,

    Trail = function(p179, p180) -- Line: 800, Name: Trail
        p179.MinLength = p179.MinLength * p180;
        p179.MaxLength = p179.MaxLength * p180;
    end,

    Fire = function(p181, p182) -- Line: 804, Name: Fire
        p181.Size = p181.Size * p182;
        p181.Heat = p181.Heat * p182;
    end,

    Smoke = function(p183, p184) -- Line: 808, Name: Smoke
        p183.Size = p183.Size * p184;
        p183.RiseVelocity = p183.RiseVelocity * p184;
    end,

    Texture = function(p185, p186) -- Line: 812, Name: Texture
        p185.StudsPerTileU = p185.StudsPerTileU * p186;
        p185.StudsPerTileV = p185.StudsPerTileV * p186;
        p185.OffsetStudsU = p185.OffsetStudsU * p186;
        p185.OffsetStudsV = p185.OffsetStudsV * p186;
    end
};
local u188 = {
    Decal = true,
    SurfaceAppearance = true,
    Sparkles = true,
    PointLight = true,
    SpotLight = true,
    SurfaceLight = true,
    Highlight = true,
    Folder = true,
    Configuration = true
};

local function plainScale(p189) -- Line: 820
    -- upvalues: u187 (copy), u188 (copy)
    for _, v in p189 do
        if not (u187[v.ClassName] or (u188[v.ClassName] or (v:IsA("ValueBase") or v:IsA("LuaSourceContainer")))) then
            return false;
        end;
    end;

    return true;
end;

local function rescaleCopy(p190, p191, p192) -- Line: 828
    -- upvalues: plainScale (copy), Driven (copy), u187 (copy), u163 (copy)
    local Parent = p190.Parent;

    if not (Parent and p190:IsA("BasePart")) then
        return;
    end;

    local Descendants = p190:GetDescendants();
    local v193 = plainScale(Descendants);
    table.insert(Descendants, p190);

    for _, v in Descendants do
        Driven.Begin(v, "*");
    end;

    if v193 then
        p190.Size = p190.Size * p191;
        local PivotOffset = p190.PivotOffset;

        if PivotOffset.Position ~= Vector3.new(0, 0, 0) then
            p190.PivotOffset = PivotOffset - PivotOffset.Position + PivotOffset.Position * p191;
        end;

        for _, v in Descendants do
            local v194 = u187[v.ClassName];

            if v194 then
                pcall(v194, v, p191);
            end;
        end;
    else
        local Model = Instance.new("Model");
        Model.Archivable = false;
        Model.Parent = Parent;
        p190.Parent = Model;
        Model.WorldPivot = p190.CFrame;
        pcall(Model.ScaleTo, Model, p191);
        p190.Parent = Parent;
        Model:Destroy();
    end;

    u163[p190] = {
        scale = p192,
        pivot = p190.Position
    };
    task.defer(function() -- Line: 862
        -- upvalues: Descendants (copy), Driven (ref)
        for _, v in Descendants do
            Driven.End(v, "*");
        end;
    end);
end;

local function recording() -- Line: 868
    -- upvalues: RunService (copy), ChangeHistoryService (copy)
    if RunService:IsRunning() or not RunService:IsStudio() then
        return false;
    end;

    local success, result = pcall(function() -- Line: 872
        -- upvalues: ChangeHistoryService (ref)
        return ChangeHistoryService:IsRecordingInProgress();
    end);

    if success then
        success = result == true;
    end;

    return success;
end;

local function spinParent(p195) -- Line: 877
    local v196 = p195:FindFirstAncestorOfClass("Attachment") or p195:FindFirstAncestorWhichIsA("BasePart");

    if v196 and v196:IsA("Terrain") then
        return nil;
    end;

    return v196;
end;

local function spinBusy(p197, p198) -- Line: 884
    -- upvalues: u161 (copy)
    local v199 = u161[p197];
    local v200;

    if v199 == nil or v199 == p198 then
        v200 = false;
    else
        v200 = (v199.spinHeld or v199.spinReserved) == true;
    end;

    return v200;
end;

function u1.ReserveSpin(p201) -- Line: 888
    -- upvalues: u161 (copy)
    local source = p201.source;
    local v202 = u161[source];
    local v203;

    if v202 == nil or v202 == p201 then
        v203 = false;
    else
        v203 = (v202.spinHeld or v202.spinReserved) == true;
    end;

    if v203 then
        p201.spinSkip = true;

        return;
    end;

    u161[source] = p201;
    p201.spinReserved = true;
end;

local function shifted(p204, p205) -- Line: 897
    return ((p204.Position - p205.Position).Magnitude > 0.0001 or p204.XVector:Dot(p205.XVector) < 0.999999) and true or p204.YVector:Dot(p205.YVector) < 0.999999;
end;

local function followMoves(p206, p207) -- Line: 900
    local placed = p206.placed;

    if not placed then
        return;
    end;

    local Pivot = p207:GetPivot();

    if ((Pivot.Position - placed.Position).Magnitude > 0.0001 or Pivot.XVector:Dot(placed.XVector) < 0.999999) and true or Pivot.YVector:Dot(placed.YVector) < 0.999999 then
        p206.pivot = Pivot * placed:Inverse() * p206.pivot;
        p206.placed = Pivot;
    end;
end;

local function releaseTrails(p208, p209) -- Line: 911
    -- upvalues: u6 (copy), u7 (copy), Driven (copy)
    for i, v in p208 do
        if not (u6[i] and u6[i][".Enabled"]) then
            pcall(function() -- Line: 914
                -- upvalues: i (copy), v (copy)
                i.Enabled = v;
            end);
        end;

        u7[i] = nil;
    end;

    local v210 = {};
    local u211 = {};

    for _, v in p209 do
        if v[2] == "Enabled" and p208[v[1]] ~= nil then
            table.insert(u211, v);
        else
            table.insert(v210, v);
        end;
    end;

    task.defer(function() -- Line: 928
        -- upvalues: u211 (copy), Driven (ref)
        for _, v in u211 do
            Driven.End(v[1], v[2]);
        end;
    end);

    return v210;
end;

local function stopTrails(p212) -- Line: 935
    -- upvalues: releaseTrails (copy)
    local trails = p212.trails;

    if not trails or next(trails) == nil then
        return;
    end;

    p212.trails = {};
    p212.drivenBy = releaseTrails(trails, p212.drivenBy or {});
end;

local function startSpin(u213) -- Line: 943
    -- upvalues: u161 (copy), EffectMath (copy), Get (copy), Driven (copy), RunService (copy), ChangeHistoryService (copy), EffectRegistry (copy), u6 (copy), u7 (copy), u162 (copy)
    local source = u213.source;
    u213.inert = nil;

    if not u213.spinSkip then
        local v214 = u161[source];
        local v215;

        if v214 == nil or v214 == u213 then
            v215 = false;
        else
            v215 = (v214.spinHeld or v214.spinReserved) == true;
        end;

        if not v215 then
            u161[source] = u213;
            u213.spinReserved = nil;
            u213.spinHeld = true;
            local v216;

            if EffectMath.Vector(source, "SpinRotation") == Vector3.new(0, 0, 0) and (EffectMath.Number(source, "Scale_Start", 1) == 1 and EffectMath.Number(source, "Scale_End", 1) == 1) then
                local v217 = Get(source, "SyncPosition");

                if v217 == nil then
                    v217 = false;
                end;

                v216 = v217 ~= true;
            else
                v216 = false;
            end;

            u213.still = v216;
            local Pivot = source:GetPivot();
            local Scale = source:GetScale();
            local v218 = source:FindFirstAncestorOfClass("Attachment") or source:FindFirstAncestorWhichIsA("BasePart");

            if v218 and v218:IsA("Terrain") then
                v218 = nil;
            end;

            u213.pivot = Pivot;
            u213.baseScale = Scale;
            u213.spinParent = v218;
            u213.placed = nil;
            u213.drivenBy = {};

            local function drive(p219, p220) -- Line: 959
                -- upvalues: Driven (ref), u213 (copy)
                Driven.Begin(p219, p220);
                table.insert(u213.drivenBy, { p219, p220 });
            end;

            local v221 = source:FindFirstAncestor("VoidEmitter_NativePreview") ~= nil and true or source:FindFirstAncestor("VoidEmitter_Preview") ~= nil;
            u213.trails = {};
            local v222, v223;

            if v221 then
                for i, v in EffectRegistry.SpinTrails(source) do
                    v222 = u6[v] and u6[v][".Enabled"];

                    if v222 then
                        v223 = v222.base;
                    else
                        v223 = v.Enabled;
                    end;

                    u213.trails[v] = v223;

                    if not v221 then
                        u7[v] = v223;
                        Driven.Begin(v, "Enabled");
                        table.insert(u213.drivenBy, { v, "Enabled" });
                    end;

                    v.Enabled = true;
                end;
            else
                local v224;

                if RunService:IsRunning() or not RunService:IsStudio() then
                    v224 = false;
                else
                    local v225;
                    v224, v225 = pcall(function() -- Line: 872
                        -- upvalues: ChangeHistoryService (ref)
                        return ChangeHistoryService:IsRecordingInProgress();
                    end);

                    if v224 then
                        v224 = v225 == true;
                    end;
                end;

                if not v224 then
                    for i, v in EffectRegistry.SpinTrails(source) do
                        v222 = u6[v] and u6[v][".Enabled"];

                        if v222 then
                            v223 = v222.base;
                        else
                            v223 = v.Enabled;
                        end;

                        u213.trails[v] = v223;

                        if not v221 then
                            u7[v] = v223;
                            Driven.Begin(v, "Enabled");
                            table.insert(u213.drivenBy, { v, "Enabled" });
                        end;

                        v.Enabled = true;
                    end;
                end;
            end;

            local v226 = EffectMath.Number(source, "Scale_Start", 1);
            local v227 = EffectMath.Number(source, "Scale_End", 1);

            if not (u213.still or v226 == v227 and math.abs(v226 - u213.baseScale) <= 1e-6) then
                u162[source] = true;
                Driven.Begin(source, "*");
                table.insert(u213.drivenBy, { source, "*" });

                for _, descendant in source:GetDescendants() do
                    Driven.Begin(descendant, "*");
                    table.insert(u213.drivenBy, { descendant, "*" });
                end;
            end;

            return;
        end;
    end;

    u213.inert = true;
end;

local function endSpin(u228) -- Line: 986
    -- upvalues: u161 (copy), Get (copy), releaseTrails (copy), EffectMath (copy), Driven (copy), RunService (copy), ChangeHistoryService (copy)
    local source = u228.source;

    if u161[source] == u228 then
        u161[source] = nil;
    end;

    u228.spinReserved = nil;
    u228.spinSkip = nil;

    if not u228.spinHeld then
        return;
    end;

    u228.spinHeld = nil;
    local u229 = u228.trails or {};
    local u230 = u228.drivenBy or {};
    local u231 = not u228.still;

    if u231 then
        local v232 = Get(source, "ResetOnFinish");
        u231 = (v232 == nil and true or v232) ~= false;
    end;

    local spinParent2 = u228.spinParent;
    local baseScale = u228.baseScale;
    u228.trails = nil;
    u228.drivenBy = nil;

    local function finish() -- Line: 1000
        -- upvalues: releaseTrails (ref), u229 (copy), u230 (copy), u231 (copy), u228 (copy), source (copy), spinParent2 (copy), EffectMath (ref), baseScale (copy), Driven (ref)
        local u233 = releaseTrails(u229, u230);

        if u231 then
            pcall(function() -- Line: 1003
                -- upvalues: u228 (ref), source (ref), spinParent2 (ref), EffectMath (ref), baseScale (ref)
                local v234 = u228;
                local v235 = source;
                local placed = v234.placed;

                if placed then
                    local Pivot = v235:GetPivot();

                    if ((Pivot.Position - placed.Position).Magnitude > 0.0001 or Pivot.XVector:Dot(placed.XVector) < 0.999999) and true or Pivot.YVector:Dot(placed.YVector) < 0.999999 then
                        v234.pivot = Pivot * placed:Inverse() * v234.pivot;
                        v234.placed = Pivot;
                    end;
                end;

                source:PivotTo(spinParent2 and EffectMath.Origin(spinParent2) or u228.pivot);
                local v236 = source:GetScale() - baseScale;

                if math.abs(v236) > 1e-6 then
                    source:ScaleTo(baseScale);
                end;
            end);
        end;

        task.defer(function() -- Line: 1011
            -- upvalues: u233 (copy), Driven (ref)
            for _, v in u233 do
                Driven.End(v[1], v[2]);
            end;
        end);
    end;

    local v237;

    if RunService:IsRunning() or not RunService:IsStudio() then
        v237 = false;
    else
        local v238;
        v237, v238 = pcall(function() -- Line: 872
            -- upvalues: ChangeHistoryService (ref)
            return ChangeHistoryService:IsRecordingInProgress();
        end);

        if v237 then
            v237 = v238 == true;
        end;
    end;

    if not v237 then
        finish();

        return;
    end;

    local u239 = {
        spinHeld = true
    };
    u161[source] = u239;
    task.spawn(function() -- Line: 1023
        -- upvalues: RunService (ref), ChangeHistoryService (ref), finish (copy), u161 (ref), source (copy), u239 (copy)
        while true do
            local v240;

            if RunService:IsRunning() or not RunService:IsStudio() then
                v240 = false;
            else
                local v241;
                v240, v241 = pcall(function() -- Line: 872
                    -- upvalues: ChangeHistoryService (ref)
                    return ChangeHistoryService:IsRecordingInProgress();
                end);

                if v240 then
                    v240 = v241 == true;
                end;
            end;

            if not v240 then
                finish();

                if u161[source] == u239 then
                    u161[source] = nil;
                end;

                return;
            end;

            task.wait(0.1);
        end;
    end);
end;

local v248 = {
    Clone = clone,

    Forget = function(p242) -- Line: 93, Name: forget
        -- upvalues: Driven (copy)
        if p242 then
            Driven.MirrorMap(p242, false);
        end;
    end,

    Place = placePart,
    Children = childEffects,
    UpdateChildren = updateChildren,

    Close = function(p243) -- Line: 665, Name: closeChildren
        -- upvalues: EffectMath (copy), u154 (copy)
        if p243.childrenClosed then
            return;
        end;

        p243.childrenClosed = true;
        local v244 = p243.childClock or p243.age;

        for _, v in p243.children or {} do
            if v.tail and v.visual:IsA("ParticleEmitter") then
                local math_max_ret = math.max(0, v244 - v.start);
                local tail = v.tail;
                local v245 = v244 + EffectMath.EmitterTail(v.source, math_max_ret, p243.seed);
                v.tail = math.min(tail, v245);
            end;
        end;

        if p243.visual then
            for _, descendant in p243.visual:GetDescendants() do
                local v246 = descendant;

                for _, v in u154 do
                    if v246:IsA(v) then
                        v246.Enabled = false;
                        break;
                    end;
                end;
            end;
        end;

        if not p243.env then
            return;
        end;

        for _, v in p243.env.records do
            if not (v.dead or (v.kind ~= "Native" or v.source:IsA("Sound"))) then
                local parentRecord = v.parentRecord;
                local v247 = v;

                while parentRecord and parentRecord ~= p243 do
                    parentRecord = parentRecord.parentRecord;
                end;

                if parentRecord == p243 then
                    v247.closed = true;
                end;
            end;
        end;
    end,

    Tail = childTail,
    Target = Target,
    LiveChildren = liveChildren
};
EffectBezier.Kit = v248;
EffectLightning.Kit = v248;
EffectCrater.Kit = v248;
EffectAfterImage.Kit = v248;
EffectOutlineRim.Kit = v248;
EffectCharge.Kit = v248;
u1.LiveChildren = liveChildren;

local function shakeSample(p249, p250) -- Line: 1049
    -- upvalues: EffectMath (copy)
    local source = p249.source;

    if p249.dead then
        return Vector3.new(0, 0, 0), Vector3.new(0, 0, 0);
    end;

    local age = p249.age;
    local v251 = EffectMath.Number(source, "FadeInTime", 0.3);
    local v252 = EffectMath.Number(source, "FadeOutTime", 2);
    local v253 = EffectMath.Number(source, "EmitDuration", 0);
    local v254 = v253 > 0 and v253 - v251 or EffectMath.Number(source, "SustainTime", 1);
    local v255 = age >= v251 and 1 or age / math.max(1e-6, v251);

    if v251 + v254 < age then
        v255 = math.min(v255, v252 <= 0 and 0 or 1 - (age - v251 - v254) / v252);
    end;

    local math_max_ret = math.max(0, v255);
    local v256 = (age + p249.shakeOffset) / math.max(1e-6, EffectMath.Number(source, "Frequency", 0.2)) % 10000;
    local v257 = math.noise(v256, 0) / 2;
    local v258 = math.noise(0, v256) / 2;
    local v259 = math.noise(v256, v256) / 2;
    local v260 = Vector3.new(v257, v258, v259) * EffectMath.Number(source, "Amplitude", 2.5) * math_max_ret;
    local v261 = source:FindFirstAncestorOfClass("Attachment") or source:FindFirstAncestorWhichIsA("BasePart");

    if v261 then
        local v262 = (p250.Position - EffectMath.Origin(v261).Position).Magnitude / math.max(1e-6, EffectMath.Number(source, "Falloff", 30));
        v260 = v260 * (1 - math.clamp(v262, 0, 1));
    end;

    return v260 * EffectMath.Vector(source, "PositionInfluence", Vector3.new(1, 1, 1)), v260 * EffectMath.Vector(source, "RotationInfluence", Vector3.new(0.2, 0.2, 0.2));
end;

local CFrame_new_ret = CFrame.new(0, 10000000, 0);
local u263 = { "BasePart", "Model", "Trail", "Sound", "Fire", "Smoke", "Sparkles", "LuaSourceContainer" };
local u264 = {};
local u265 = nil;
local u266 = false;

local function poolHome() -- Line: 1083
    -- upvalues: u265 (ref)
    if not (u265 and u265.Parent) then
        u265 = Instance.new("Folder");
        u265.Name = "VoidEmitter_CopyPool";
        u265.Archivable = false;
        u265.Parent = workspace:FindFirstChild("Thrown") or workspace.Terrain;
    end;

    return u265;
end;

local function dropPool(p267) -- Line: 1091
    -- upvalues: u264 (copy)
    local v268 = u264[p267];

    if not v268 then
        return;
    end;

    u264[p267] = nil;

    for _, v in v268.free do
        v.visual:Destroy();
    end;
end;

local function poolOf(p269) -- Line: 1101
    -- upvalues: u264 (copy), u263 (copy)
    local v270 = #p269:GetDescendants();
    local v271 = u264[p269];

    if v271 and v271.count == v270 then
        return v271;
    end;

    local v272 = u264[p269];

    if v272 then
        u264[p269] = nil;

        for _, v in v272.free do
            v.visual:Destroy();
        end;
    end;

    local v273 = true;

    for _, descendant in p269:GetDescendants() do
        local v274 = descendant;

        for _, v in u263 do
            if v274:IsA(v) then
                v273 = false;
                break;
            end;
        end;
    end;

    local v275 = {
        out = 0,
        peak = 0,
        free = {},
        count = v270,
        safe = v273,
        used = os.clock(),
        rooted = p269:IsDescendantOf(game)
    };
    u264[p269] = v275;

    return v275;
end;

local function trimPools() -- Line: 1121
    -- upvalues: u266 (ref), u264 (copy), trimPools (copy)
    u266 = false;
    local os_clock_ret = os.clock();

    for i, v in u264 do
        if os_clock_ret - v.used >= 30 or not i.Parent then
            local v276 = u264[i];

            if v276 then
                u264[i] = nil;

                for _, v2 in v276.free do
                    v2.visual:Destroy();
                end;
            end;
        end;
    end;

    if next(u264) ~= nil then
        u266 = true;
        task.delay(30, trimPools);
    end;
end;

local function takeCopy(p277, p278) -- Line: 1134
    -- upvalues: poolOf (copy), u265 (ref), LiveSource (copy), u163 (copy), Driven (copy)
    local v279 = poolOf(p277);
    v279.used = os.clock();
    v279.out = v279.out + 1;
    v279.peak = math.max(v279.peak, v279.out);

    while #v279.free > 0 do
        local table_remove_ret = table.remove(v279.free);
        local visual = table_remove_ret.visual;

        if visual.Parent == u265 and (not p277:IsA("MeshPart") or visual.MeshId == p277.MeshId) then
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
            u163[visual] = nil;
            visual.Parent = p278;
            Driven.MirrorMap(table_remove_ret.map, true);

            return visual, table_remove_ret.map, v279;
        end;

        visual:Destroy();
    end;

    return nil, nil, v279;
end;

function u1.ClearPools() -- Line: 1163
    -- upvalues: u264 (copy), u265 (ref)
    for i in u264 do
        local v280 = u264[i];

        if v280 then
            u264[i] = nil;

            for _, v in v280.free do
                v.visual:Destroy();
            end;
        end;
    end;

    if u265 then
        u265:Destroy();
        u265 = nil;
    end;
end;

function u1.DropLostPools() -- Line: 1172
    -- upvalues: u264 (copy)
    for i, v in u264 do
        if v.rooted and not i:IsDescendantOf(game) then
            local v281 = u264[i];

            if v281 then
                u264[i] = nil;

                for _, v2 in v281.free do
                    v2.visual:Destroy();
                end;
            end;
        end;
    end;
end;

local function parkCopy(p282) -- Line: 1179
    -- upvalues: u264 (copy), liveChildren (copy), CFrame_new_ret (copy), u265 (ref), u266 (ref), trimPools (copy)
    local fromPart = p282.fromPart;
    local visual = p282.visual;
    local map = p282.map;
    local v283 = u264[fromPart];

    if not (v283 and (v283.safe and (fromPart.Parent and (visual.Parent and (map and not (p282.legacyFrames or (p282.meshDropped or liveChildren(p282)))))))) then
        return false;
    end;

    if #v283.free >= math.clamp(v283.peak, 12, 128) or v283.count ~= #fromPart:GetDescendants() then
        return false;
    end;

    local v284 = {};

    for _, v in map do
        v284[v] = true;
    end;

    for _, descendant in visual:GetDescendants() do
        if v284[descendant] then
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

    if not (u265 and u265.Parent) then
        u265 = Instance.new("Folder");
        u265.Name = "VoidEmitter_CopyPool";
        u265.Archivable = false;
        u265.Parent = workspace:FindFirstChild("Thrown") or workspace.Terrain;
    end;

    visual.Parent = u265;
    table.insert(v283.free, {
        visual = visual,
        map = map
    });

    if not u266 then
        u266 = true;
        task.delay(30, trimPools);
    end;

    return true;
end;

local function ownMesh(p285) -- Line: 1213
    -- upvalues: Get (copy)
    if Get(p285, "Part_Transparency_EasingStyle") ~= nil then
        return true;
    end;

    while p285 and p285 ~= game do
        if Get(p285, "VFXGodCreator") ~= nil then
            return true;
        end;

        p285 = p285.Parent;
    end;

    return false;
end;

local function decalsOf(p286) -- Line: 1226
    local decalList = p286.decalList;

    if not decalList then
        decalList = {};

        for i, v in p286.map do
            if i:IsA("Decal") then
                table.insert(decalList, { i, v });
            end;
        end;

        p286.decalList = decalList;
    end;

    return decalList;
end;

local u287 = setmetatable({}, {
    __mode = "k"
});

local function gradientColor(p288, p289, p290, p291) -- Line: 1241
    -- upvalues: u287 (copy), EffectMath (copy)
    local v292 = p288[p289];

    if not v292 or v292.Value ~= p290 then
        local v293 = u287[p290];

        if not v293 then
            v293 = {};

            for i = 0, 64 do
                v293[i + 1] = EffectMath.ColorAt(p290, i / 64);
                local _ = i;
            end;

            u287[p290] = v293;
        end;

        v292 = {
            Value = p290,
            Samples = v293
        };
        p288[p289] = v292;
    end;

    local v294 = math.clamp(p291, 0, 1) * 64;
    local math_floor_ret = math.floor(v294);

    return v292.Samples[math_floor_ret + 1]:Lerp(v292.Samples[math.min(math_floor_ret + 2, 65)], v294 - math_floor_ret);
end;

local function put(p295, p296, p297, p298) -- Line: 1262
    local writes = p295.writes;

    if not writes then
        writes = {};
        p295.writes = writes;
    end;

    local v299 = writes[p296];

    if not v299 then
        v299 = {};
        writes[p296] = v299;
    end;

    if v299[p297] ~= p298 then
        v299[p297] = p298;
        p296[p297] = p298;
    end;
end;

local function channel(p300, p301) -- Line: 1280
    -- upvalues: EffectMath (copy), Get (copy)
    local v302 = EffectMath.Names(p301);
    local v303 = Get(p300, p301);
    local v304 = Get(p300, v302.Start);
    local v305 = Get(p300, v302.End);
    local v306 = Get(p300, v302.Curve);
    local v307 = Get(p300, v302.Duration);
    local v308 = {};
    local v309;

    if v304 == nil and v305 == nil then
        v309 = v303;
    else
        v309 = nil;
    end;

    v308.own = v309;
    v308.first = v304;
    v308.last = v305;
    v308.ease = EffectMath.Easer(v306, p300, p301, EffectMath.OUT_CUBIC);
    v308.span = EffectMath.Finite(v307, nil);
    v308.keyed = (v303 ~= nil or (v304 ~= nil or v305 ~= nil)) and true or v306 ~= nil;
    v308.timed = (v306 ~= nil or Get(p300, v302.Style) ~= nil) and true or v307 ~= nil;

    return v308;
end;

local function eased(p310, p311, p312) -- Line: 1295
    return p310.ease(p311 / math.max(0.001, p310.span or p312));
end;

local function blended(p313, p314, p315, p316, p317, p318, p319, p320) -- Line: 1298
    -- upvalues: EffectMath (copy), eased (copy)
    if p313.own == nil then
        return (p320 or EffectMath.Lerp)(EffectMath.Sample(p313.first, 0, p318, p314.seed), EffectMath.Sample(p313.last, 1, p319, p314.seed), eased(p313, p315, p316));
    end;

    return EffectMath.Sample(p313.own, p317, p318, p314.seed);
end;

local function layer(p321, p322, p323, p324, p325) -- Line: 1304
    -- upvalues: EffectMath (copy)
    if p321.own == nil then
        return EffectMath.Sample(p321.first, 0, p324, p322), EffectMath.Sample(p321.last, 1, p325, p322);
    end;

    local v326 = EffectMath.Sample(p321.own, p323, p324, p322);

    return v326, v326;
end;

local function legacyFade(p327, p328, p329, p330, p331) -- Line: 1311
    -- upvalues: Get (copy), EffectMath (copy)
    local v332 = Get(p327, p329 .. p330 .. "Transparency");

    if v332 == nil and p329 == "Mesh_" == p328 then
        v332 = Get(p327, p330 .. "Transparency");
    end;

    return EffectMath.Finite(v332, p331);
end;

local u333 = setmetatable({}, {
    __mode = "k"
});

local function meshPlan(p334, p335) -- Line: 1319
    -- upvalues: u333 (copy), Attributes (copy), Get (copy), channel (copy), EffectMath (copy)
    local source = p334.source;
    local fromPart = p334.fromPart;
    local v336 = u333[fromPart];
    local v337 = Attributes.Snapshot(source);
    local v338 = fromPart:FindFirstChildOfClass("Decal") ~= nil;

    if v336 and (not p335 and (v337 and (v336.snapshot == v337 and (v336.source == source and v336.decalMesh == v338)))) then
        return v336;
    end;

    local v339 = Get(source, "Flipbook") == true and true or not v338;
    local v340 = v338 and 1 or 0;
    local v341 = channel(source, "Decal_Color");
    local v342 = channel(source, "Decal_Transparency");
    local v343;

    if typeof(v341.own) == "ColorSequence" then
        v343 = v341.own;
    else
        v343 = nil;
    end;

    local v344 = {
        source = source,
        snapshot = v337,
        decalMesh = v338,
        sync = Get(source, "SyncPosition") == true,
        around = Get(source, "RotAroundOrigin") == true,
        cframe = channel(source, "Part_CFrame"),
        spin = channel(source, "Part_RotSpeed"),
        size = channel(source, "Part_Size"),
        color = channel(source, "Part_Color"),
        transparency = channel(source, "Part_Transparency")
    };
    local v345 = Get(source, "Mesh_StartTransparency");

    if v345 == nil and v339 == true then
        v345 = Get(source, "StartTransparency");
    end;

    v344.partFirst = EffectMath.Finite(v345, v340);
    local v346 = Get(source, "Mesh_EndTransparency");

    if v346 == nil and v339 == true then
        v346 = Get(source, "EndTransparency");
    end;

    v344.partLast = EffectMath.Finite(v346, v340);
    v344.scale = channel(source, "Mesh_Scale");
    v344.offset = channel(source, "Mesh_Offset");
    v344.vertexColor = channel(source, "Mesh_VertexColor");
    local v347 = Get(source, "Decal_StartTransparency");

    if v347 == nil and v339 == false then
        v347 = Get(source, "StartTransparency");
    end;

    v344.decalFirst = EffectMath.Finite(v347, 0);
    local v348 = Get(source, "Decal_EndTransparency");

    if v348 == nil and v339 == false then
        v348 = Get(source, "EndTransparency");
    end;

    v344.decalLast = EffectMath.Finite(v348, 1);
    v344.fadeOffset = EffectMath.Number(source, "FlipbookFadeOffset", 0);
    v344.decalColor = v341;
    v344.decalGradient = v343;
    v344.decalTransparency = v342;
    v344.decalShared = v342.keyed or v343 ~= nil;
    v344.decals = {};
    u333[fromPart] = v344;

    return v344;
end;

local function decalPlan(p349, p350) -- Line: 1359
    -- upvalues: Attributes (copy), Get (copy), channel (copy)
    local v351 = p349.decals[p350];
    local v352 = Attributes.Snapshot(p350);

    if v351 and (v352 and v351.snapshot == v352) then
        return v351;
    end;

    local v353 = {
        snapshot = v352,
        flipbook = Get(p350, "FlipbookEnabled"),
        uv = (typeof(Get(p350, "UVOffset_Start")) == "Vector2" or (typeof(Get(p350, "UVOffset_End")) == "Vector2" or typeof(Get(p350, "UVScale_Start")) == "Vector2")) and true or typeof(Get(p350, "UVScale_End")) == "Vector2",
        color = channel(p350, "Color"),
        transparency = channel(p350, "Transparency")
    };
    p349.decals[p350] = v353;

    return v353;
end;

local function decalFade(p354, p355, p356, p357, p358, p359, p360, p361) -- Line: 1378
    -- upvalues: EffectMath (copy), eased (copy)
    local v362, v363;

    if p357 then
        v362 = p354.decalFirst;
        v363 = p354.decalLast;
    else
        v362 = p356.Transparency;
        v363 = v362;
    end;

    local decalTransparency = p354.decalTransparency;
    local transparency = p355.transparency;
    local seed = p358.seed;
    local v364, v365;

    if decalTransparency.own == nil then
        v364 = EffectMath.Sample(decalTransparency.first, 0, v362, seed);
        v365 = EffectMath.Sample(decalTransparency.last, 1, v363, seed);
    else
        v364 = EffectMath.Sample(decalTransparency.own, p361, v362, seed);
        v365 = v364;
    end;

    local seed2 = p358.seed;
    local v366, v367;

    if transparency.own == nil then
        v366 = EffectMath.Sample(transparency.first, 0, v364, seed2);
        v367 = EffectMath.Sample(transparency.last, 1, v365, seed2);
    else
        v366 = EffectMath.Sample(transparency.own, p361, v364, seed2);
        v367 = v366;
    end;

    if transparency.timed or not decalTransparency.timed then
        return EffectMath.Lerp(v366, v367, eased(transparency, p359, p360));
    end;

    return EffectMath.Lerp(v366, v367, eased(decalTransparency, p359, p360));
end;

local function aroundPart(p368, p369) -- Line: 1395
    -- upvalues: Get (copy), EffectMath (copy)
    local source = p368.source;
    local Parent = source.Parent;
    local v370 = source:FindFirstAncestorOfClass("Attachment");

    if v370 then
        Parent = v370;
    elseif not (Parent and Parent:IsA("BasePart")) then
        Parent = p368.fromPart;
    end;

    local v371 = Get(source, "Direction");
    local v372 = (typeof(v371) ~= "Vector3" or (v371.Magnitude <= 0.001 or v371.Magnitude >= (1 / 0))) and Vector3.new(0, 1, 0) or v371.Unit;
    local v373 = EffectMath.Number(source, "AroundPartSpreadAngle", 180);
    local math_clamp_ret = math.clamp(v373, 0, 180);

    if math_clamp_ret > 0 then
        local math_rad_ret = math.rad(math_clamp_ret);
        local v374 = p369:NextNumber(math.cos(math_rad_ret), 1);
        local math_max_ret = math.max(0, 1 - v374 * v374);
        local math_sqrt_ret = math.sqrt(math_max_ret);
        local v375 = p369:NextNumber(0, 6.283185307179586);
        local Unit = v372:Cross(math.abs(v372.Y) > 0.99 and Vector3.new(1, 0, 0) or Vector3.new(0, 1, 0)).Unit;
        local Unit2 = Unit:Cross(v372).Unit;
        v372 = v372 * v374 + Unit * (math.cos(v375) * math_sqrt_ret) + Unit2 * (math.sin(v375) * math_sqrt_ret);
    end;

    local v376 = EffectMath.Number(source, "RandomLengthMin", 4);
    local math_clamp_ret2 = math.clamp(v376, 0, 1000000);
    local v377 = EffectMath.Number(source, "RandomLengthMax", 8);
    local math_clamp_ret3 = math.clamp(v377, 0, 1000000);

    if math_clamp_ret3 >= math_clamp_ret2 then
        local v378 = math_clamp_ret2;
        math_clamp_ret2 = math_clamp_ret3;
        math_clamp_ret3 = v378;
    end;

    local v379 = EffectMath.Origin(Parent);
    local v380 = CFrame.new(v379.Position + v372 * p369:NextNumber(math_clamp_ret3, math_clamp_ret2)) * p368.fromPart.CFrame.Rotation;
    p368.meshParent = Parent;
    p368.meshAround = v379:ToObjectSpace(v380);
end;

local function meshEnd(p381) -- Line: 1428
    -- upvalues: EffectRegistry (copy)
    local Parent = p381.Parent;
    local v382;

    if Parent == nil then
        v382 = false;
    else
        v382 = Parent:IsA("Model");

        if v382 then
            if (p381.Name == "Start" or p381.Name == "End") and Parent:FindFirstChild(p381.Name) == p381 then
                v382 = EffectRegistry.Kind(Parent) == "Mesh";
            else
                v382 = false;
            end;
        end;
    end;

    return v382;
end;

local function pivotModelOf(p383) -- Line: 1432
    -- upvalues: meshEnd (copy)
    if not p383 or p383:IsA("WorldRoot") then
        return nil;
    end;

    if p383:IsA("Model") then
        return p383;
    end;

    local Parent = p383.Parent;

    if p383:IsA("BasePart") and (Parent and (Parent:IsA("Model") and not (Parent:IsA("WorldRoot") or Parent.PrimaryPart ~= p383 and not meshEnd(p383)))) then
        return Parent;
    end;

    return nil;
end;

local function pivoted(p384) -- Line: 1445
    -- upvalues: u8 (copy)
    if next(u8) == nil then
        return false;
    end;

    while p384 do
        if u8[p384] then
            return true;
        end;

        p384 = p384.Parent;
    end;

    return false;
end;

local function holdPivot(p385, p386) -- Line: 1458
    -- upvalues: u8 (copy), Driven (copy)
    local v387 = u8[p386];

    if not v387 then
        v387 = {
            base = p386:GetPivot(),
            owners = {}
        };
        u8[p386] = v387;
    end;

    table.insert(v387.owners, p385);
    p385.pivotModel = p386;
    p385.pivotStack = v387;
    local Pivot = p386:GetPivot();
    local v388;

    if p385.target:IsA("BasePart") then
        v388 = p385.target.CFrame;
    else
        v388 = Pivot;
    end;

    p385.pivotFromFollower = v388:ToObjectSpace(Pivot);
    Driven.Begin(p386, "WorldPivot");
end;

local function movePivot(p389) -- Line: 1471
    -- upvalues: Adornee (copy)
    local pivotModel = p389.pivotModel;
    local pivotStack = p389.pivotStack;

    if not pivotModel.Parent or pivotStack.owners[#pivotStack.owners] ~= p389 then
        return;
    end;

    local v390;

    if p389.kind == "CFrameAttach" then
        local v391 = Adornee.Frame(p389.attachTo);
        local v392;

        if typeof(p389.attachOffset) == "CFrame" then
            v392 = p389.attachOffset;
        else
            v392 = CFrame.identity;
        end;

        v390 = v391 * v392;
    else
        local Rotation = (pivotModel:GetPivot() * p389.pivotFromFollower:Inverse()).Rotation;
        v390 = CFrame.new(Adornee.Frame(p389.attachTo).Position + (typeof(p389.attachOffset) ~= "Vector3" and Vector3.new(0, 0, 0) or p389.attachOffset)) * Rotation;
    end;

    local v393 = v390 * p389.pivotFromFollower;

    if not pivotModel:GetPivot():FuzzyEq(v393, 0.00001) then
        pivotModel:PivotTo(v393);
    end;

    pivotStack.written = pivotModel:GetPivot();
end;

local function meshOriginOf(p394) -- Line: 1506
    -- upvalues: EffectMath (copy)
    local v395 = EffectMath.Origin(p394.meshParent);

    if p394.meshAround then
        return v395 * p394.meshAround;
    end;

    return v395;
end;

function u1.Create(u396, p397) -- Line: 1514
    -- upvalues: EffectMath (copy), takeCopy (copy), clone (copy), ownMesh (copy), Get (copy), EffectFlipbook (copy), aroundPart (copy), u1 (copy), EffectBezier (copy), EffectCharge (copy), EffectMeshTrail (copy), EffectScatter (copy), EffectRegistry (copy), EffectBurst (copy), startSpin (copy), hide (copy), EffectLightning (copy), EffectCrater (copy), Target (copy), u9 (copy), worldFrames (copy), u14 (copy), useLightingCopy (copy), acquire (copy), CameraMotion (copy), shakeSample (copy), EffectAfterImage (copy), EffectOutlineRim (copy), EffectHide (copy), EffectColorTint (copy), Adornee (copy), pivotModelOf (copy), holdPivot (copy), childEffects (copy)
    local source = u396.source;
    local kind = u396.kind;
    u396.folder = p397;
    u396.origin = EffectMath.Frame(source);
    u396.seed = u396.seed or math.random();
    u396.age = 0;
    u396.realAge = 0;
    u396.pacedAge = 0;

    if kind == "Mesh" then
        local Start = source:FindFirstChild("Start");
        local End = source:FindFirstChild("End");
        u396.fromPart = Start;
        u396.toPart = End;
        local v398 = u396.fromPart and (u396.fromPart:IsA("BasePart") and u396.toPart) and u396.toPart:IsA("BasePart");
        assert(v398, "Mesh needs Start and End parts");
        local v399, v400, v401 = takeCopy(u396.fromPart, p397);
        u396.visual = v399;
        u396.map = v400;
        u396.copyPool = v401;

        if not u396.visual then
            local v402, v403 = clone(u396.fromPart, p397);
            u396.visual = v402;
            u396.map = v403;
        end;

        local fromPart = u396.fromPart;
        u396.holder = u396.visual;
        u396.copyRoot = fromPart;
        local EmitOnFinish = u396.visual:FindFirstChild("EmitOnFinish");

        if EmitOnFinish and EmitOnFinish:IsA("Folder") then
            EmitOnFinish:Destroy();
        end;

        u396.writes = {};
        u396.decalColor = {};
        u396.holding = nil;
        u396.legacyFrames = nil;
        u396.childFlipbooks = nil;
        u396.decalList = nil;
        u396.meshes = nil;
        u396.ownMesh = ownMesh(source);

        local function byNumber(p404, p405) -- Line: 1538
            return (tonumber(p404.Name:match("%d+")) or 0) < (tonumber(p405.Name:match("%d+")) or 0);
        end;

        if Get(source, "Flipbook") == true then
            local v406 = {};

            for _, child in u396.fromPart:GetChildren() do
                if child:IsA("Decal") then
                    table.insert(v406, child);
                end;
            end;

            table.sort(v406, byNumber);
            u396.legacyFrames = v406;
            u396.legacyDecal = Instance.new("Decal");
            u396.legacyDecal.Parent = u396.visual;
        else
            for _, child in u396.fromPart:GetChildren() do
                if child:IsA("Decal") and not Get(child, "FlipbookEnabled") then
                    local v407 = EffectFlipbook.InnerFrames(child);

                    if v407 then
                        for i, v in v407 do
                            v407[i] = ("rbxassetid://%.0f"):format(EffectFlipbook.FrameId(v));
                        end;

                        u396.childFlipbooks = u396.childFlipbooks or {};
                        u396.childFlipbooks[child] = v407;
                    end;
                end;
            end;
        end;

        local Random_new_ret = Random.new((math.floor(u396.seed * 1000000)));
        local v408 = EffectMath.Vector(source, "MinInitRot");
        local v409 = EffectMath.Vector(source, "MaxInitRot");
        local v410 = Random_new_ret:NextNumber(v408.X, v409.X);
        local v411 = Random_new_ret:NextNumber(v408.Y, v409.Y);
        local Vector3_new_ret = Vector3.new(v410, v411, Random_new_ret:NextNumber(v408.Z, v409.Z));
        u396.meshTurn = EffectMath.Rotation(Vector3_new_ret);
        local math_sign_ret = math.sign(Vector3_new_ret.X);
        local math_sign_ret2 = math.sign(Vector3_new_ret.Y);
        local math_sign_ret3 = math.sign(Vector3_new_ret.Z);
        u396.meshAxes = Vector3.new(math_sign_ret, math_sign_ret2, math_sign_ret3);
        local v412 = EffectMath.Vector(source, "SpreadAngle");
        local CFrame_fromOrientation = CFrame.fromOrientation;
        local v413 = Random_new_ret:NextNumber(-v412.X, v412.X);
        local math_rad_ret = math.rad(v413);
        local v414 = Random_new_ret:NextNumber(-v412.Y, v412.Y);
        u396.meshSpread = CFrame_fromOrientation(math_rad_ret, math.rad(v414), 0);
        local NumberRange_new_ret = NumberRange.new(0);
        u396.meshSpin = { EffectMath.Range(source, "Part_RotSpeed_Start", NumberRange_new_ret, Random_new_ret), EffectMath.Range(source, "Part_RotSpeed_End", NumberRange_new_ret, Random_new_ret) };
        u396.meshParent = source:FindFirstAncestorOfClass("Attachment") or u396.fromPart;

        if Get(source, "AroundPart") == true then
            aroundPart(u396, Random_new_ret);
        end;

        local v415 = EffectMath.Origin(u396.meshParent);

        if u396.meshAround then
            v415 = v415 * u396.meshAround;
        end;

        u396.meshOrigin = v415;
        u396.meshBase = u1.ScaleOf(source);
        u396.meshScale = u396.meshBase;
        local v416 = u396.fromPart:FindFirstChildOfClass("SpecialMesh");
        local v417 = u396.toPart:FindFirstChildOfClass("SpecialMesh");
        local v418 = u396.visual:FindFirstChildOfClass("SpecialMesh");
        local v419;

        if v418 == nil then
            v419 = false;
        else
            v419 = not (v416 and v417);
        end;

        u396.meshDropped = v419;

        if u396.meshDropped then
            v418.Parent = nil;
        end;
    elseif kind == "Path" then
        EffectBezier.Create(u396);
    elseif kind == "Charge" then
        EffectCharge.Create(u396);
    elseif kind == "MeshTrail" then
        EffectMeshTrail.Create(u396);
    elseif kind == "Scatter" then
        EffectScatter.Create(u396);
    elseif EffectRegistry.Bursts[kind] then
        EffectBurst.Create(u396);
    elseif kind == "Spin" then
        startSpin(u396);
    elseif kind == "Screen" then
        local v420, v421 = clone(source, p397);
        u396.visual = v420;
        u396.map = v421;
        u396.holder = u396.visual;
        u396.copyRoot = source;
        u396.writes = {};
        u396.holding = nil;
        hide(u396, source);
        local v422 = Get(source, "EffectDuration") == nil and Get(source, "Duration") == nil and Get(source, "Lifetime") == nil and not source:HasTag("VFXGodScreen");

        if v422 then
            u396.finishPlayed = true;
        end;
    elseif kind == "Lightning" then
        EffectLightning.Create(u396);
    elseif kind == "Shockwave" then
        EffectCrater.Create(u396);
    elseif kind == "Tween" or kind == "Randomizer" then
        u396.target = Target(source);
        u396.key = source.Name;
        u396.attribute = source:HasTag("AttributeTweener") or source:HasTag("AttributeRandomizer");
        local target = u396.target;

        if target then
            if u396.target == workspace or u396.target == game then
                target = false;
            else
                target = not u9[u396.key];
            end;
        end;

        if target and not u396.attribute then
            local v423;
            target, v423 = pcall(function() -- Line: 1623
                -- upvalues: u396 (copy)
                return u396.target[u396.key];
            end);

            if target and (typeof(v423) == "CFrame" and not worldFrames(source, v423)) then
                u396.frame = v423;
            end;
        end;

        if target then
            local v424 = Get(source, "_END_VALUE");
            local v425 = Get(source, "_START_VALUE");

            if v425 == nil then
                if u396.attribute then
                    v425 = Get(u396.target, u396.key);
                else
                    v425 = u396.target[u396.key];

                    if u396.frame then
                        v425 = u396.frame:ToObjectSpace(v425);
                    end;
                end;
            end;

            if v424 == nil or kind == "Randomizer" and Get(source, "_START_VALUE") == nil then
                target = false;
            elseif typeof(v425) ~= typeof(v424) then
                target = false;
                local v426 = ("is skipped: Start is a %s, End is a %s"):format(typeof(v425), (typeof(v424)));

                if not u14[source] then
                    u14[source] = true;
                    warn(("VoidEmitter: %s %s"):format(source:GetFullName(), v426));
                end;
            end;
        end;

        if target then
            if kind == "Tween" and not u396.attribute then
                useLightingCopy(u396);
            end;

            acquire(u396);
            local source2 = u396.source;
            local initial = u396.initial;
            local v427 = Get(source2, "_START_VALUE");

            if v427 == nil then
                v427 = initial;
            end;

            u396.first = v427;
            local first = u396.first;
            local v428 = Get(source2, "_END_VALUE");

            if v428 == nil then
                v428 = first;
            end;

            u396.lastValue = v428;

            if typeof(u396.first) ~= typeof(u396.lastValue) then
                u396.lastValue = u396.first;
            end;
        else
            u396.inert = true;
        end;
    elseif kind == "CameraShake" then
        u396.shakeOffset = u396.seed * 2000 - 1000;
        CameraMotion.Add(u396, function(p429) -- Line: 1655
            -- upvalues: shakeSample (ref), u396 (copy)
            return shakeSample(u396, p429);
        end, true);
    elseif kind == "AfterImage" then
        EffectAfterImage.Create(u396);
    elseif kind == "OutlineRim" then
        EffectOutlineRim.Create(u396);
    elseif kind == "Hide" then
        EffectHide.Create(u396);
    elseif kind == "ColorTint" then
        EffectColorTint.Create(u396);
    elseif kind == "PositionAttach" or kind == "CFrameAttach" then
        local AttachTo = source:FindFirstChild("AttachTo");
        u396.attachTo = AttachTo and (AttachTo:IsA("ObjectValue") and AttachTo.Value) or nil;
        local v430 = Adornee.Of(source);
        u396.target = v430 or Adornee.Holder(source);
        u396.attachOffset = Get(source, "Offset");
        local v431;

        if v430 and not v430:IsA("Model") then
            v431 = nil;
        else
            v431 = pivotModelOf(u396.target);
        end;

        local v432 = Adornee.Follows(u396.attachTo);

        if v432 then
            if u396.attachTo == u396.target then
                v432 = false;
            else
                local v433;

                if u396.target == nil then
                    v433 = false;
                else
                    v433 = u396.attachTo:IsA("Attachment") and u396.attachTo:IsDescendantOf(u396.target);
                end;

                v432 = not v433;
            end;
        end;

        local v434 = u396.target and u396.target:IsA("BasePart");

        if v431 and (v432 and not u396.attachTo:IsDescendantOf(v431)) then
            holdPivot(u396, v431);
        elseif v432 and (v434 and (not v431 or EffectRegistry.Kind(v431) ~= "Mesh")) then
            u396.key = kind == "CFrameAttach" and "CFrame" or "Position";
            u396.attribute = false;
            acquire(u396);
        else
            u396.inert = true;
        end;
    end;

    childEffects(u396);
end;

function u1.Update(u435, p436, p437, p438) -- Line: 1690
    -- upvalues: u1 (copy), LiveSource (copy), meshPlan (copy), EffectMath (copy), scalePivot (copy), rescaleCopy (copy), u163 (copy), Driven (copy), u8 (copy), eased (copy), u2 (copy), u3 (copy), put (copy), blended (copy), gradientColor (copy), EffectFlipbook (copy), decalsOf (copy), decalPlan (copy), decalFade (copy), RunService (copy), ChangeHistoryService (copy), Get (copy), stopTrails (copy), EffectScreen (copy), placePart (copy), EffectBezier (copy), EffectCharge (copy), EffectMeshTrail (copy), EffectRegistry (copy), EffectBurst (copy), EffectLightning (copy), EffectCrater (copy), EffectAfterImage (copy), EffectOutlineRim (copy), EffectHide (copy), EffectColorTint (copy), movePivot (copy), Adornee (copy), Attributes (copy), mirror (copy), updateChildren (copy)
    local v439 = p438 or p436;
    u435.realAge = (u435.realAge or 0) + v439;
    u435.pacedAge = (u435.pacedAge or 0) + v439 * (u435.timeScale or 1);
    local source = u435.source;
    local kind = u435.kind;
    local age = u435.age;
    local v440 = kind == "Shockwave" and 1 or u1.MotionDuration(source, kind, u435.seed);
    local math_clamp_ret = math.clamp(age / v440, 0, 1);

    if p437 then
        u435.groundDirty = true;
        local map = u435.map;

        if map and type(p437) == "table" then
            for i in p437 do
                local v441 = map[i];

                if v441 and (i.Parent and v441.Parent) then
                    LiveSource.Copy(i, v441);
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
        local fromPart = u435.fromPart;
        local toPart = u435.toPart;
        local visual = u435.visual;
        u435.childClock = u435.realAge;

        if p437 then
            u435.writes = {};
            u435.decalColor = {};
        end;

        local v442 = meshPlan(u435, p437);

        if p437 then
            local v443 = EffectMath.Origin(u435.meshParent);

            if u435.meshAround then
                v443 = v443 * u435.meshAround;
            end;

            u435.meshOrigin = v443;
        end;

        local v444 = u1.ScaleOf(source);
        local v445 = false;

        if p437 or math.abs(v444 / u435.meshScale - 1) <= 1e-6 then
            if p437 and (u163[visual] or math.abs(v444 / u435.meshBase - 1) > 1e-6) then
                u163[visual] = {
                    scale = v444 / u435.meshBase,
                    pivot = visual.Position
                };
            end;
        else
            v445 = true;
            local v446 = v444 / u435.meshScale;
            local v447 = scalePivot(source);

            if v447 then
                u435.meshOrigin = CFrame.new(v447 + (u435.meshOrigin.Position - v447) * v446) * u435.meshOrigin.Rotation;
            end;

            if u435.meshAround then
                u435.meshAround = CFrame.new(u435.meshAround.Position * v446) * u435.meshAround.Rotation;
            end;

            rescaleCopy(visual, v446, v444 / u435.meshBase);
        end;

        if p437 or v445 then
            u435.meshScale = v444;
        end;

        local meshes = u435.meshes;

        if p437 or not meshes then
            meshes = { fromPart:FindFirstChildOfClass("SpecialMesh") or false, toPart:FindFirstChildOfClass("SpecialMesh") or false, visual:FindFirstChildOfClass("SpecialMesh") or false };
            u435.meshes = meshes;
        end;

        local v448 = meshes[1] or nil;
        local v449 = meshes[2] or nil;
        local v450 = Driven.Is(fromPart, "CFrame", true) or Driven.Is(toPart, "CFrame", true);

        if p437 or (v445 or (not u435.meshShape or (Driven.Is(fromPart, "Size", true) or (Driven.Is(toPart, "Size", true) or v450)))) then
            local v451 = {
                offset = fromPart.CFrame:ToObjectSpace(toPart.CFrame),
                from = fromPart.Size,
                to = toPart.Size
            };
            local v452;

            if v448 then
                v452 = v448.Scale;
            else
                v452 = v448;
            end;

            v451.scaleFrom = v452;
            local v453;

            if v449 then
                v453 = v449.Scale;
            else
                v453 = v449;
            end;

            v451.scaleTo = v453;
            u435.meshShape = v451;
        end;

        local meshShape = u435.meshShape;
        local v454;

        if v442.sync then
            if u435.meshParent.Parent then
                v454 = EffectMath.Origin(u435.meshParent);

                if u435.meshAround then
                    v454 = v454 * u435.meshAround;
                end;

                u435.meshOrigin = v454;
            end;
        else
            local v455;

            if next(u8) == nil then
                v455 = false;
            else
                local v456 = source;

                while true do
                    if not source then
                        source = v456;
                        v455 = false;
                        break;
                    end;

                    if u8[source] then
                        source = v456;
                        v455 = true;
                        break;
                    end;

                    source = source.Parent;
                end;
            end;

            if v455 then
                if u435.meshParent.Parent then
                    v454 = EffectMath.Origin(u435.meshParent);

                    if u435.meshAround then
                        v454 = v454 * u435.meshAround;
                    end;

                    u435.meshOrigin = v454;
                end;
            end;
        end;

        local meshOrigin = u435.meshOrigin;
        local v457 = CFrame.identity:Lerp(meshShape.offset, eased(v442.cframe, age, v440));
        local v458;

        if v442.spin.own == nil then
            if u435.meshSpin[1] == u435.meshSpin[2] then
                v458 = u435.meshSpin[1];
            else
                v458 = EffectMath.Lerp(u435.meshSpin[1], u435.meshSpin[2], eased(v442.spin, age, v440));
            end;
        else
            v458 = EffectMath.Sample(v442.spin.own, math_clamp_ret, 0, u435.seed);
        end;

        local v459 = u435.meshAxes * v458 * v439 * (u435.timeScale or 1);
        u435.meshTurn = u435.meshTurn * CFrame.fromOrientation(v459.X, v459.Y, v459.Z);
        local meshTurn = u435.meshTurn;
        local v460 = meshOrigin * u435.meshSpread * (v442.around and meshTurn * v457 or v457 * meshTurn) * meshTurn;

        if v460 ~= u435.finishCFrame or (p437 or (v445 or v450)) then
            table.insert(u2, visual);
            table.insert(u3, v460);
            u435.finishCFrame = v460;
        end;

        put(u435, visual, "Size", EffectMath.Size(blended(v442.size, u435, age, v440, math_clamp_ret, meshShape.from, meshShape.to)));
        local color = v442.color;

        if color.keyed then
            if typeof(color.own) == "ColorSequence" then
                local own = color.own;
                local v461;

                if color.timed then
                    v461 = color.ease(age / math.max(0.001, color.span or v440)) or math_clamp_ret;
                else
                    v461 = math_clamp_ret;
                end;

                put(u435, visual, "Color", gradientColor(u435, "colorGradient", own, v461));
            else
                put(u435, visual, "Color", blended(color, u435, age, v440, math_clamp_ret, fromPart.Color, toPart.Color));
            end;
        end;

        put(u435, visual, "Transparency", blended(v442.transparency, u435, age, v440, math_clamp_ret, v442.partFirst, v442.partLast));
        local v462 = meshes[3] or nil;

        if v448 and (v449 and v462) then
            put(u435, v462, "Scale", blended(v442.scale, u435, age, v440, math_clamp_ret, meshShape.scaleFrom or v448.Scale, meshShape.scaleTo or v449.Scale));

            if v442.offset.keyed then
                put(u435, v462, "Offset", blended(v442.offset, u435, age, v440, math_clamp_ret, v448.Offset, v449.Offset));
            end;

            if v442.vertexColor.keyed then
                put(u435, v462, "VertexColor", blended(v442.vertexColor, u435, age, v440, math_clamp_ret, v448.VertexColor, v449.VertexColor));
            end;

            EffectFlipbook.Apply(source, v462, age, v440);
            EffectFlipbook.Apply(v448, v462, age, v440);
        end;

        EffectFlipbook.Apply(source, visual, age, v440);
        EffectFlipbook.Apply(fromPart, visual, age, v440);

        if u435.legacyFrames then
            local legacyFrames = u435.legacyFrames;
            local legacyDecal = u435.legacyDecal;
            local v463 = EffectMath.Ease(nil, age / math.max(0.001, v440), nil, nil, EffectMath.OUT_CUBIC);
            local math_round_ret = math.round(#legacyFrames * v463);
            local v464 = legacyFrames[math.max(math_round_ret, 1)];

            if v464 then
                put(u435, legacyDecal, "Texture", v464.Texture);
                put(u435, legacyDecal, "Color3", v464.Color3);
                put(u435, legacyDecal, "ZIndex", v464.ZIndex);
            end;

            local decalFirst = v442.decalFirst;
            local decalLast = v442.decalLast;
            local fadeOffset = v442.fadeOffset;

            if fadeOffset <= 0 then
                put(u435, legacyDecal, "Transparency", EffectMath.Lerp(decalFirst, decalLast, v463));
            elseif decalFirst ~= decalLast then
                put(u435, legacyDecal, "Transparency", EffectMath.Lerp(decalFirst, decalLast, EffectMath.Ease(nil, age / math.max(0.001, v440 + fadeOffset), nil, nil, EffectMath.OUT_CUBIC)));
            end;
        else
            local decalGradient = v442.decalGradient;

            for _, v in decalsOf(u435) do
                local v465 = v[1];
                local v466 = v[2];
                local v467 = decalPlan(v442, v465);

                if v467.uv and v466.Parent then
                    EffectFlipbook.UV(v465, v466, age, v440);
                end;

                if v465.Parent == fromPart and v466.Parent then
                    local dest = v.dest;

                    if dest == nil or p437 then
                        dest = toPart:FindFirstChild(v465.Name) or false;
                        v.dest = dest;
                    end;

                    local v468;

                    if dest == false then
                        v468 = false;
                    else
                        v468 = dest:IsA("Decal");
                    end;

                    if v468 or (v442.decalShared or v467.transparency.keyed) then
                        local v469 = v468 and u435.childFlipbooks and u435.childFlipbooks[v465];

                        if decalGradient then
                            local math_max_ret = math.max(v465.Color3.R, v465.Color3.G, v465.Color3.B);
                            local v470;

                            if v442.decalColor.timed then
                                local decalColor = v442.decalColor;
                                v470 = decalColor.ease(age / math.max(0.001, decalColor.span or v440)) or math_clamp_ret;
                            else
                                v470 = math_clamp_ret;
                            end;

                            put(u435, v466, "Color3", EffectMath.Glow(gradientColor(u435, "decalGradient", decalGradient, v470), math_max_ret > 1 and math_max_ret and math_max_ret or 1));
                        elseif v468 and u435.ownMesh then
                            put(u435, v466, "Color3", blended(v467.color, u435, age, v440, math_clamp_ret, v465.Color3, dest.Color3, EffectMath.Blend));
                        elseif v468 and v465.Color3 ~= dest.Color3 then
                            local v471 = u435.decalColor[v466] or v465.Color3;
                            local color2 = v467.color;
                            local v472 = color2.ease(age / math.max(0.001, color2.span or v440));

                            for i = 1, (v467.flipbook or v469) and 1 or 2 do
                                v471 = EffectMath.Blend(v471, dest.Color3, v472);
                                local _ = i;
                            end;

                            u435.decalColor[v466] = v471;
                            put(u435, v466, "Color3", v471);
                        end;

                        put(u435, v466, "Transparency", decalFade(v442, v467, v465, v468, u435, age, v440, math_clamp_ret));

                        if v468 then
                            EffectFlipbook.Apply(v465, v466, age, v440);

                            if v469 then
                                local v473 = EffectFlipbook.Index(v465, age, v440, #v469, v466);

                                if v473 then
                                    put(u435, v466, "Texture", v469[v473]);
                                end;
                            end;
                        end;
                    end;
                end;
            end;
        end;
    elseif kind == "Spin" then
        if u435.spinHeld and not u435.still then
            local v474;

            if RunService:IsRunning() or not RunService:IsStudio() then
                v474 = false;
            else
                local v475;
                v474, v475 = pcall(function() -- Line: 872
                    -- upvalues: ChangeHistoryService (ref)
                    return ChangeHistoryService:IsRecordingInProgress();
                end);

                if v474 then
                    v474 = v475 == true;
                end;
            end;

            if not v474 then
                local math_max_ret = math.max(1e-6, v440);
                local spinParent2 = u435.spinParent;
                local v476 = false;
                local v477 = Get(source, "SyncPosition");

                if v477 == nil then
                    v477 = false;
                end;

                if v477 == true then
                    if spinParent2 == nil then
                        v476 = false;
                    else
                        v476 = spinParent2.Parent ~= nil;
                    end;
                end;

                local v478 = not v476 and u435.placed;

                if v478 then
                    local Pivot = source:GetPivot();

                    if ((Pivot.Position - v478.Position).Magnitude > 0.0001 or Pivot.XVector:Dot(v478.XVector) < 0.999999) and true or Pivot.YVector:Dot(v478.YVector) < 0.999999 then
                        u435.pivot = Pivot * v478:Inverse() * u435.pivot;
                        u435.placed = Pivot;
                    end;
                end;

                local v479;

                if v476 then
                    v479 = EffectMath.Origin(spinParent2);
                else
                    v479 = u435.pivot;
                end;

                source:PivotTo(v479 * EffectMath.Rotation(EffectMath.Vector(source, "SpinRotation") * math.min(age, math_max_ret)));
                local v480 = EffectMath.Number(source, "Scale_Start", 1);
                local v481 = EffectMath.Number(source, "Scale_End", 1);
                local v482 = v480 == v481 and v480 and v480 or EffectMath.Lerp(v480, v481, EffectMath.Curve(source, "Scale", u435.pacedAge / math_max_ret, EffectMath.OUT_CUBIC));
                local math_max_ret2 = math.max(0.001, v482);
                local v483 = source:GetScale() - math_max_ret2;

                if math.abs(v483) > 1e-6 then
                    source:ScaleTo(math_max_ret2);
                end;

                u435.placed = source:GetPivot();

                if math_max_ret <= age then
                    stopTrails(u435);
                end;
            end;
        end;
    elseif kind == "Screen" then
        if u435.screenVisual ~= u435.visual then
            local visual = u435.visual;
            u435.screenVisual = visual;

            if EffectScreen.Follows(source) then
                local v484, v485 = EffectScreen.Placement(u435.source, u435.source.Size.Z);

                if v484 then
                    u435.visual.Size = v485;
                    placePart(u435.visual, v484);
                end;

                EffectScreen.Follow(visual, function() -- Line: 1908
                    -- upvalues: u435 (copy), visual (copy), EffectScreen (ref), placePart (ref)
                    if u435.dead or (u435.visual ~= visual or not visual.Parent) then
                        EffectScreen.Unfollow(visual);

                        return;
                    end;

                    local v486 = u435;
                    local v487, v488 = EffectScreen.Placement(v486.source, v486.source.Size.Z);

                    if not v487 then
                        return;
                    end;

                    v486.visual.Size = v488;
                    placePart(v486.visual, v487);
                end);
            end;
        end;

        local v489 = Get(source, "EffectDuration") == nil and Get(source, "Duration") == nil and Get(source, "Lifetime") == nil and not source:HasTag("VFXGodScreen");

        if not v489 then
            if p437 then
                u435.writes = {};
            end;

            put(u435, u435.visual, "Transparency", EffectMath.Animated(source, "Transparency", age, v440, EffectMath.Animated(source, "Part_Transparency", age, v440, source.Transparency, u435.seed), u435.seed));

            for i, v in u435.map do
                if i:IsA("Decal") and v.Parent then
                    put(u435, v, "Transparency", EffectMath.Animated(i, "Transparency", age, v440, i.Transparency, u435.seed));
                    EffectFlipbook.Apply(i, v, age, v440);
                    EffectFlipbook.UV(i, v, age, v440);
                end;
            end;
        end;
    elseif kind == "Path" then
        EffectBezier.Update(u435, p436, p437, v439);
    elseif kind == "Charge" then
        EffectCharge.Update(u435, p436, p437);
    elseif kind == "MeshTrail" then
        EffectMeshTrail.Update(u435, p436, p437);
    elseif EffectRegistry.Bursts[kind] then
        EffectBurst.Update(u435, p436, p437);
    else
        if kind == "Lightning" then
            EffectLightning.Update(u435, p436, p437, v439);

            return;
        end;

        if kind == "Shockwave" then
            EffectCrater.Update(u435, p436, p437, v439 * (u435.timeScale or 1));

            return;
        end;

        if kind == "AfterImage" then
            EffectAfterImage.Update(u435, p436, p437);
        elseif kind == "OutlineRim" then
            EffectOutlineRim.Update(u435, p436, p437);
        elseif kind == "Hide" then
            EffectHide.Update(u435);
        elseif kind == "ColorTint" then
            EffectColorTint.Update(u435);
        elseif kind ~= "PositionAttach" and kind ~= "CFrameAttach" or u435.inert then
            if not (kind ~= "Tween" and kind ~= "Randomizer" or u435.inert) then
                if p437 then
                    local source2 = u435.source;
                    local initial = u435.initial;
                    local v490 = Get(source2, "_START_VALUE");

                    if v490 == nil then
                        v490 = initial;
                    end;

                    u435.first = v490;
                    local first = u435.first;
                    local v491 = Get(source2, "_END_VALUE");

                    if v491 == nil then
                        v491 = first;
                    end;

                    u435.lastValue = v491;

                    if typeof(u435.first) ~= typeof(u435.lastValue) then
                        u435.lastValue = u435.first;
                    end;
                end;

                local v492 = kind == "Randomizer" and EffectMath.Ease(Get(source, "Weight_Curve"), u435.seed, source, "Weight") or EffectMath.Ease(Get(source, "Easing_Curve"), math_clamp_ret, source, "Easing");
                local v493 = u435.key == "TextureSpeed" and not u435.attribute and (u435.pace or 1) or 1;

                if v492 ~= u435.alpha or (p437 or v493 ~= (u435.writtenPace or 1)) then
                    u435.alpha = v492;
                    u435.writtenPace = v493;
                    local v494 = EffectMath.Tween(u435.first, u435.lastValue, v492);
                    u435.last = v494;

                    if u435.stack.owners[#u435.stack.owners] == u435 then
                        if v493 and v493 ~= 1 then
                            v494 = v494 * v493;
                        end;

                        local target = u435.target;

                        if u435.attribute then
                            Attributes.Set(target, u435.key, v494);
                        else
                            local v495;

                            if u435.frame then
                                local v496;

                                if target == u435.target then
                                    v496 = u435.frame;
                                else
                                    local copyFrames = u435.copyFrames;

                                    if not copyFrames then
                                        copyFrames = {};
                                        u435.copyFrames = copyFrames;
                                    end;

                                    v496 = copyFrames[target];

                                    if not v496 then
                                        v496 = target[u435.key];
                                        copyFrames[target] = v496;
                                    end;
                                end;

                                v495 = v496 * v494;
                            else
                                v495 = v494;
                            end;

                            target[u435.key] = v495;
                        end;

                        mirror(u435, v494);
                        local v497;

                        if u435.attribute then
                            v497 = Get(u435.target, u435.key);
                        else
                            v497 = u435.target[u435.key];

                            if u435.frame then
                                v497 = u435.frame:ToObjectSpace(v497);
                            end;
                        end;

                        u435.written = v497;
                    end;
                end;
            end;
        else
            if p437 then
                u435.attachOffset = Get(source, "Offset");
            end;

            if u435.attachTo.Parent then
                if u435.pivotModel then
                    movePivot(u435);
                elseif kind == "CFrameAttach" then
                    local v498 = Adornee.Frame(u435.attachTo) * (typeof(u435.attachOffset) == "CFrame" and u435.attachOffset or CFrame.identity);
                    u435.last = v498;

                    if u435.stack.owners[#u435.stack.owners] == u435 then
                        local target = u435.target;

                        if u435.attribute then
                            Attributes.Set(target, u435.key, v498);
                        else
                            local v499;

                            if u435.frame then
                                local v500;

                                if target == u435.target then
                                    v500 = u435.frame;
                                else
                                    local copyFrames = u435.copyFrames;

                                    if not copyFrames then
                                        copyFrames = {};
                                        u435.copyFrames = copyFrames;
                                    end;

                                    v500 = copyFrames[target];

                                    if not v500 then
                                        v500 = target[u435.key];
                                        copyFrames[target] = v500;
                                    end;
                                end;

                                v499 = v500 * v498;
                            else
                                v499 = v498;
                            end;

                            target[u435.key] = v499;
                        end;

                        mirror(u435, v498);
                        local v501;

                        if u435.attribute then
                            v501 = Get(u435.target, u435.key);
                        else
                            v501 = u435.target[u435.key];

                            if u435.frame then
                                v501 = u435.frame:ToObjectSpace(v501);
                            end;
                        end;

                        u435.written = v501;
                    end;
                else
                    local v502 = Adornee.Frame(u435.attachTo).Position + (typeof(u435.attachOffset) == "Vector3" and (u435.attachOffset or Vector3.new(0, 0, 0)) or Vector3.new(0, 0, 0));
                    u435.last = v502;

                    if u435.stack.owners[#u435.stack.owners] == u435 then
                        local target = u435.target;

                        if u435.attribute then
                            Attributes.Set(target, u435.key, v502);
                        else
                            local v503;

                            if u435.frame then
                                local v504;

                                if target == u435.target then
                                    v504 = u435.frame;
                                else
                                    local copyFrames = u435.copyFrames;

                                    if not copyFrames then
                                        copyFrames = {};
                                        u435.copyFrames = copyFrames;
                                    end;

                                    v504 = copyFrames[target];

                                    if not v504 then
                                        v504 = target[u435.key];
                                        copyFrames[target] = v504;
                                    end;
                                end;

                                v503 = v504 * v502;
                            else
                                v503 = v502;
                            end;

                            target[u435.key] = v503;
                        end;

                        mirror(u435, v502);
                        local v505;

                        if u435.attribute then
                            v505 = Get(u435.target, u435.key);
                        else
                            v505 = u435.target[u435.key];

                            if u435.frame then
                                v505 = u435.frame:ToObjectSpace(v505);
                            end;
                        end;

                        u435.written = v505;
                    end;
                end;
            end;
        end;
    end;

    updateChildren(u435);
end;

local function speedRamp(p506) -- Line: 1994
    -- upvalues: EffectMath (copy)
    return EffectMath.Number(p506, "Speed_Start", 1) ~= EffectMath.Number(p506, "Speed_End", 1) and EffectMath.Number(p506, "Speed_Duration", 0.1) or 0;
end;

function u1.TimeScale(p507, p508, p509, p510) -- Line: 1998
    -- upvalues: Get (copy), u1 (copy), EffectMath (copy)
    local v511 = Get(p507, "TimeScale");
    local v512 = Get(p507, "TimeScale_Start");
    local v513 = Get(p507, "TimeScale_End");

    if v511 == nil and (v512 == nil and v513 == nil) then
        return 1, false;
    end;

    local v514 = u1.MotionDuration(p507, p510 or "Mesh", p509);
    local v515 = EffectMath.Animated(p507, "TimeScale", p508, v514, 1, p509, EffectMath.OUT_CUBIC, 1);
    local v516 = (typeof(v515) ~= "number" or v515 ~= v515) and 1 or v515;
    local v517 = (v512 ~= nil or v513 ~= nil) and true or typeof(v511) == "NumberSequence";
    local math_clamp_ret = math.clamp(v516, 0, 100);

    if v517 then
        v517 = p508 < EffectMath.Finite(Get(p507, "TimeScale_Duration"), v514);
    end;

    return math_clamp_ret, v517;
end;

local u518 = {
    Charge = true,
    MeshTrail = true,
    Shockwave = true,
    Screen = true,
    CameraShake = true
};

local function dropPivot(p519) -- Line: 1489
    -- upvalues: Driven (copy), u8 (copy), Get (copy)
    local pivotModel = p519.pivotModel;
    local pivotStack = p519.pivotStack;
    p519.pivotModel = nil;
    p519.pivotStack = nil;
    Driven.End(pivotModel, "WorldPivot");
    local table_find_ret = table.find(pivotStack.owners, p519);

    if table_find_ret then
        table.remove(pivotStack.owners, table_find_ret);
    end;

    if #pivotStack.owners > 0 then
        return;
    end;

    u8[pivotModel] = nil;
    local v520 = pivotStack.written == nil and true or pivotModel:GetPivot() == pivotStack.written;

    if pivotModel.Parent and v520 then
        local v521 = Get(p519.source, "ResetOnFinish");

        if v521 == nil and true or v521 then
            pivotModel:PivotTo(pivotStack.base);
        end;
    end;
end;

local u522 = {
    AfterImage = true,
    OutlineRim = true,
    Hide = true,
    ColorTint = true,
    PositionAttach = true,
    CFrameAttach = true
};

for i in EffectRegistry.Bursts do
    u518[i] = true;
end;

function u1.Finished(p523) -- Line: 2016
    -- upvalues: u518 (copy), Get (copy), othersPlaying (copy), EffectMath (copy), u522 (copy), childTail (copy), EffectAfterImage (copy), u1 (copy), waiting (copy)
    local kind = p523.kind;
    local v524 = u518[kind];

    if v524 then
        if (p523.timeScale or 1) <= 1e-9 then
            v524 = not p523.timeScaleRamping;
        else
            v524 = false;
        end;
    end;

    if not p523.managed then
        if kind == "Tween" or (kind == "Randomizer" or kind == "CameraShake") then
            local source = p523.source;

            if v524 then
                return true;
            end;

            if kind == "Randomizer" and (Get(source, "EffectDuration") == nil and Get(source, "Duration") == nil and Get(source, "Lifetime") == nil) then
                return not othersPlaying(p523);
            end;

            if kind == "Tween" and ((p523.speed or 1) <= 1e-9 and (not p523.reverse or Get(source, "EffectDuration") == nil)) and (p523.elapsed or 0) >= (EffectMath.Number(source, "Speed_Start", 1) == EffectMath.Number(source, "Speed_End", 1) and 0 or (EffectMath.Number(source, "Speed_Duration", 0.1) or 0)) then
                return true;
            end;

            if p523.reverse then
                return p523.age <= 0;
            end;

            return p523.age >= p523.duration;
        end;

        if p523.continuous and u522[kind] then
            return false;
        end;

        local v525 = p523.childClock or p523.age;
        local v526;

        if p523.reverse and p523.age <= 0 then
            v526 = true;
        else
            v526 = not p523.reverse;

            if v526 then
                if p523.age >= p523.duration then
                    v526 = childTail(p523) <= v525;
                else
                    v526 = false;
                end;
            end;
        end;

        p523.ready = v526;

        if v524 and childTail(p523) <= v525 then
            p523.ready = true;
        end;

        if p523.stopEmission and u522[kind] then
            p523.ready = kind ~= "AfterImage" and true or EffectAfterImage.Faded(p523);
        end;

        if kind == "Mesh" and (not p523.ready and (p523.speed or 1) <= 1e-9) then
            local v527 = p523.elapsed or 0;
            local source = p523.source;

            if (EffectMath.Number(source, "Speed_Start", 1) == EffectMath.Number(source, "Speed_End", 1) and 0 or (EffectMath.Number(source, "Speed_Duration", 0.1) or 0)) <= v527 and (not p523.timeScaleRamping and childTail(p523) <= v525) then
                p523.ready = true;
            end;
        end;

        if kind == "Spin" then
            local source = p523.source;

            if (EffectMath.Number(source, "SpinSpeed_Start", 0) == EffectMath.Number(source, "SpinSpeed_End", 1) and 0 or (EffectMath.Number(source, "SpinSpeed_Duration", 0.1) or 0)) > (p523.elapsed or 0) or p523.timeScaleRamping then
                p523.ready = false;
            elseif (p523.speed or 1) <= 0 then
                p523.ready = true;
            end;

            if p523.still then
                p523.ready = not p523.continuous and not p523.company;
            end;
        end;
    end;

    if v524 and p523.managed then
        p523.ready = true;
    end;

    if not p523.ready then
        p523.holding = nil;

        return false;
    end;

    if p523.EmitFinish and kind == "Mesh" then
        u1.FlushMoves();
        local v528;

        if p523.visual and p523.visual.Parent then
            v528 = p523.visual or nil;
        else
            v528 = nil;
        end;

        p523.EmitFinish(p523.finishCFrame, p523.visual and p523.visual.Size, v528);
    end;

    if kind == "Mesh" or (kind == "Screen" or (kind == "Scatter" or p523.childrenClosed)) then
        p523.holding = waiting(p523);

        if p523.holding then
            return false;
        end;
    end;

    local group = p523.group;

    if group then
        for i = 1, #group do
            local v529 = group[i];

            if not (v529.dead or v529.ready and not v529.holding) then
                return false;
            end;

            local _ = i;
        end;
    end;

    if kind ~= "Path" then
        return true;
    end;

    local v530 = group or p523;

    if not v530.releaseAt then
        v530.releaseAt = (p523.elapsed or 0) + math.max(0, EffectMath.Number(p523.source, "DestroyDelay", 0));
    end;

    return (p523.elapsed or 0) >= v530.releaseAt;
end;

function u1.Remove(p531) -- Line: 2111
    -- upvalues: u1 (copy), TimeScale (copy), CameraMotion (copy), EffectScreen (copy), release (copy), u82 (copy), dropPivot (copy), EffectLightning (copy), EffectCrater (copy), EffectBezier (copy), EffectMeshTrail (copy), EffectRegistry (copy), EffectBurst (copy), EffectHide (copy), EffectColorTint (copy), endSpin (copy), unhide (copy), Driven (copy), parkCopy (copy)
    if p531.dead then
        return;
    end;

    if p531.kind == "Mesh" then
        u1.FlushMoves();
    end;

    for _, v in p531.children or {} do
        if v.visual == v.source then
            TimeScale.Release(v.visual);
        end;
    end;

    if p531.kind == "CameraShake" then
        CameraMotion.Remove(p531);
    end;

    if p531.screenVisual then
        EffectScreen.Unfollow(p531.screenVisual);
    end;

    if p531.stack then
        release(p531);
    end;

    if p531.lighting then
        local lighting = p531.lighting;
        p531.lighting = nil;
        lighting.count = lighting.count - 1;

        if lighting.count <= 0 then
            if u82[p531.lightingEffect] == lighting then
                u82[p531.lightingEffect] = nil;
            end;

            lighting.copy:Destroy();
        end;
    end;

    if p531.pivotModel then
        dropPivot(p531);
    end;

    if p531.kind == "Lightning" then
        EffectLightning.Remove(p531);
    elseif p531.kind == "Shockwave" then
        EffectCrater.Remove(p531);
    elseif p531.kind == "Path" then
        EffectBezier.Remove(p531);
    elseif p531.kind == "MeshTrail" then
        EffectMeshTrail.Remove(p531);
    elseif EffectRegistry.Bursts[p531.kind] then
        EffectBurst.Remove(p531);
    elseif p531.kind == "Hide" then
        EffectHide.Remove(p531);
    elseif p531.kind == "ColorTint" then
        EffectColorTint.Remove(p531);
    elseif p531.kind == "Spin" then
        endSpin(p531);
    end;

    unhide(p531);
    local map = p531.map;

    if map then
        Driven.MirrorMap(map, false);
    end;

    if p531.copyPool then
        local copyPool = p531.copyPool;
        copyPool.out = copyPool.out - 1;
        p531.copyPool = nil;
    end;

    p531.afterImage = nil;
    p531.outlineRim = nil;

    if p531.holder and (p531.kind ~= "Mesh" or not (p531.finished and parkCopy(p531))) then
        p531.holder:Destroy();
    end;
end;

return u1;