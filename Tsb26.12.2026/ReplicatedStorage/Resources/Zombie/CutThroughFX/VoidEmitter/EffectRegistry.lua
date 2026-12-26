-- ModuleScript: EffectRegistry
-- Path: ReplicatedStorage/Resources/Zombie/CutThroughFX/VoidEmitter/EffectRegistry

-- Decompiled with Potassium's decompiler.

local ParticleRuntime = require(script.Parent.ParticleRuntime);
local Get = require(script.Parent.Runtime.Attributes).Get;
local u1 = {};
local u2 = {
    ParticleEmitter = true,
    Beam = true,
    Trail = true,
    Sound = true,
    PointLight = true,
    SpotLight = true,
    SurfaceLight = true
};
local u3 = { "EffectDuration", "Duration", "EmitDuration", "EmitCount", "EmitLifetime" };
local u4 = {
    AfterImage = true,
    OutlineRim = true,
    Hide = true,
    ColorTint = true,
    PositionAttach = true,
    CFrameAttach = true
};
local u5 = {
    SparkBurst = true,
    SpikeBurst = true,
    RisingOrbs = true,
    RockBurst = true
};
u1.Bursts = u5;

local function excluded(p6) -- Line: 14
    -- upvalues: Get (copy)
    return p6:HasTag("__forge_excludeFromEmit") or (Get(p6, "VFXGodExclude") == true and true or Get(p6, "VoidEmitterBlackList") == true);
end;

local function shockAttachment(p7) -- Line: 19
    local v8;

    if p7.ClassName == "Attachment" then
        v8 = p7:HasTag("Shockwave");
    else
        v8 = false;
    end;

    return v8;
end;

local function underShockwave(p9) -- Line: 22
    local Parent = p9.Parent;

    while Parent do
        local v10;

        if Parent.ClassName == "Attachment" then
            v10 = Parent:HasTag("Shockwave");
        else
            v10 = false;
        end;

        if v10 then
            return true;
        end;

        Parent = Parent.Parent;
    end;

    return false;
end;

local function ownScreen(p11) -- Line: 32
    -- upvalues: Get (copy)
    local v12 = p11:HasTag("VFXGodScreen") or (Get(p11, "PartDistance") ~= nil or Get(p11, "PartScale") ~= nil or p11:HasTag("ScreenEffect")) and Get(p11, "EffectDuration") ~= nil;

    return v12;
end;

local u13 = { "Rings", "Lines", "Debris", "Crater2", "Crater3", "SpinBomb" };

local function holdsCraterMode(p14) -- Line: 38
    -- upvalues: u13 (copy)
    for _, v in u13 do
        if p14:FindFirstChild(v, true) then
            return true;
        end;
    end;

    return false;
end;

local function shockwave(p15) -- Line: 46
    -- upvalues: u13 (copy)
    local Parent = p15.Parent;

    if Parent and table.find(u13, Parent.Name) then
        local Parent2 = Parent.Parent;

        while Parent2 do
            if Parent2:HasTag("Shockwave") then
                return true;
            end;

            Parent2 = Parent2.Parent;
        end;
    end;

    for _, child in p15:GetChildren() do
        if child:IsA("Attachment") and child:HasTag("Shockwave") then
            local v16 = child;
            local v17 = false;

            for _, v in u13 do
                if v16:FindFirstChild(v, true) then
                    v17 = true;
                    break;
                end;
            end;

            if not v17 then
                return true;
            end;
        end;
    end;

    return false;
end;

local function timed(p18) -- Line: 64
    -- upvalues: u3 (copy), Get (copy)
    for _, v in u3 do
        if Get(p18, v) ~= nil then
            return true;
        end;
    end;

    return false;
end;

function u1.Kind(p19, p20) -- Line: 72
    -- upvalues: Get (copy), u5 (copy), ownScreen (copy), shockwave (copy), ParticleRuntime (copy), u3 (copy), u2 (copy)
    if p19:IsA("LuaSourceContainer") or Get(p19, "FXKind") then
        return nil;
    end;

    if p19:HasTag("BezierParticle") then
        return "Path";
    end;

    if p19:HasTag("LightningBolt") then
        return "Lightning";
    end;

    if p19:HasTag("CameraShake") then
        return "CameraShake";
    end;

    if p19:HasTag("Charge") then
        return "Charge";
    end;

    if p19:HasTag("MeshTrail") then
        return "MeshTrail";
    end;

    if p19:HasTag("Scatter") then
        return "Scatter";
    end;

    for i in u5 do
        if p19:HasTag(i) then
            return i;
        end;
    end;

    if p19:IsA("RayValue") then
        return p19:HasTag("AfterImage") and "AfterImage" or (p19:HasTag("OutlineRim") and "OutlineRim" or (p19:HasTag("Hide") and "Hide" or (p19:HasTag("ColorTint") and "ColorTint" or (p19:HasTag("PositionAttach") and "PositionAttach" or (p19:HasTag("CFrameAttach") and "CFrameAttach" or ((p19:HasTag("PropertyRandomizer") or p19:HasTag("AttributeRandomizer")) and "Randomizer" or "Tween"))))));
    end;

    if p19:IsA("Model") then
        local Start = p19:FindFirstChild("Start");
        local End = p19:FindFirstChild("End");

        if Start and (End and (Start:IsA("BasePart") and End:IsA("BasePart"))) then
            return "Mesh";
        end;

        if Get(p19, "SpinRotation") ~= nil or (Get(p19, "Scale_Start") ~= nil or Get(p19, "Scale_End") ~= nil) then
            return "Spin";
        end;
    end;

    if p19:IsA("BasePart") then
        if p20 == nil then
            if ((Get(p19, "PartDistance") ~= nil or Get(p19, "PartScale") ~= nil) and true or p19:HasTag("ScreenEffect")) and (Get(p19, "Enabled") == true or Get(p19, "EffectDuration") ~= nil) or p19:HasTag("VFXGodScreen") then
                return "Screen";
            end;
        elseif ownScreen(p19) then
            return "Screen";
        end;

        if shockwave(p19) then
            return "Shockwave";
        end;

        if p20 == false and Get(p19, "Enabled") then
            local Parent = p19.Parent;
            local v21;

            while true do
                if not Parent then
                    v21 = false;
                    break;
                end;

                local v22;

                if Parent.ClassName == "Attachment" then
                    v22 = Parent:HasTag("Shockwave");
                else
                    v22 = false;
                end;

                if v22 then
                    v21 = true;
                    break;
                end;

                Parent = Parent.Parent;
            end;

            if not (v21 or ParticleRuntime.IsEmitter(p19)) then
                return "Screen";
            end;
        end;
    end;

    if p20 ~= nil and p19:IsA("Light") then
        local v23 = false;

        for _, v in u3 do
            if Get(p19, v) ~= nil then
                v23 = true;
                break;
            end;
        end;

        if not v23 then
            return nil;
        end;
    end;

    return u2[p19.ClassName] and "Native" or nil;
end;

local function authored(p24) -- Line: 160
    -- upvalues: Get (copy)
    while p24 and p24 ~= game do
        if Get(p24, "VFXGodCreator") ~= nil then
            return true;
        end;

        p24 = p24.Parent;
    end;

    return false;
end;

local function ownNative(p25) -- Line: 170
    -- upvalues: authored (copy), u3 (copy), Get (copy)
    if authored(p25) then
        return true;
    end;

    if not (p25:IsA("Trail") or p25:IsA("Light")) then
        return (Get(p25, "EffectDuration") ~= nil or Get(p25, "Duration") ~= nil) and true or Get(p25, "EmitLifetime") ~= nil;
    end;

    for _, v in u3 do
        if Get(p25, v) ~= nil then
            return true;
        end;
    end;

    return false;
end;

local function opens(p26, p27, p28) -- Line: 181
    -- upvalues: ownNative (copy)
    if p27 == nil then
        if p28 then
            p28 = p26:IsA("BasePart");
        end;

        return not p28;
    end;

    local v29;

    if p27 == "Native" then
        v29 = not p26:IsA("Beam") and not ownNative(p26);
    else
        v29 = false;
    end;

    return v29;
end;

function u1.SpinTrails(p30) -- Line: 187
    -- upvalues: Get (copy), u1 (copy), ownNative (copy)
    local u31 = {};

    local function visit(p32, p33) -- Line: 189
        -- upvalues: Get (ref), u31 (copy), u1 (ref), ownNative (ref), visit (copy)
        for _, child in p32:GetChildren() do
            if not (child:HasTag("__forge_excludeFromEmit") or (Get(child, "VFXGodExclude") == true or Get(child, "VoidEmitterBlackList") == true)) then
                if child:IsA("Trail") then
                    table.insert(u31, child);
                elseif not (child:IsA("Folder") and child.Name == "EmitOnFinish" or child:IsA("LuaSourceContainer")) then
                    local v34 = u1.Kind(child, true);
                    local v35;

                    if v34 == nil then
                        local v36;

                        if p33 then
                            v36 = child:IsA("BasePart");
                        else
                            v36 = p33;
                        end;

                        v35 = not v36;
                    elseif v34 == "Native" then
                        v35 = not child:IsA("Beam") and not ownNative(child);
                    else
                        v35 = false;
                    end;

                    if v35 then
                        local v37;

                        if p33 then
                            v37 = p33;
                        elseif child.ClassName == "Attachment" then
                            v37 = child:HasTag("Shockwave");
                        else
                            v37 = false;
                        end;

                        visit(child, v37);
                    end;
                end;
            end;
        end;
    end;

    local Parent = p30.Parent;
    local v38;

    while true do
        if not Parent then
            v38 = false;
            break;
        end;

        local v39;

        if Parent.ClassName == "Attachment" then
            v39 = Parent:HasTag("Shockwave");
        else
            v39 = false;
        end;

        if v39 then
            v38 = true;
            break;
        end;

        Parent = Parent.Parent;
    end;

    visit(p30, v38);

    return u31;
end;

local function inFinishFolder(p40, p41) -- Line: 210
    local Parent = p40.Parent;

    while Parent and Parent ~= p41 do
        if Parent.Name == "EmitOnFinish" then
            return true;
        end;

        Parent = Parent.Parent;
    end;

    return false;
end;

local function perCopy(p42, p43) -- Line: 220
    -- upvalues: u5 (copy)
    if p43 == "Mesh" then
        return p42:FindFirstChild("Start");
    end;

    if p43 == "Path" or (p43 == "Lightning" or (p43 == "Charge" or (p43 == "MeshTrail" or (p43 == "Scatter" or u5[p43])))) then
        local v44 = p43 == "Scatter" and p42:FindFirstChildOfClass("Model");

        if v44 then
            return v44;
        end;

        local v45 = p42:FindFirstChildOfClass("Part");

        if v45 then
            return v45;
        end;

        for _, child in p42:GetChildren() do
            if child:IsA("BasePart") and (child.Name ~= "End" and child.Name ~= "HitVFX") then
                return child;
            end;
        end;

        if p43 == "MeshTrail" then
            return p42:FindFirstChildOfClass("Model");
        end;
    end;

    return nil;
end;

local function movesMesh(p46, p47, p48, p49) -- Line: 246
    if p47 ~= "Mesh" or p48 ~= "PositionAttach" and p48 ~= "CFrameAttach" then
        return false;
    end;

    local Parent = p46.Parent;

    while Parent and Parent:IsA("Folder") do
        Parent = Parent.Parent;
    end;

    return Parent == p49;
end;

local function rays(p50, p51, p52, p53, p54) -- Line: 256
    -- upvalues: perCopy (copy), u1 (copy), movesMesh (copy), Get (copy)
    local v55 = perCopy(p50, p51);

    for _, descendant in p50:GetDescendants() do
        if not p53[descendant] and descendant:IsA("RayValue") then
            local v56 = u1.Kind(descendant, true);

            if v56 and (v56 ~= "Native" and (not p54 or p54[v56])) then
                local Parent = descendant.Parent;
                local v57 = descendant;
                local v58;

                while true do
                    if not Parent or Parent == p50 then
                        v58 = false;
                        break;
                    end;

                    if Parent.Name == "EmitOnFinish" then
                        v58 = true;
                        break;
                    end;

                    Parent = Parent.Parent;
                end;

                if not (v58 or v55 and (v57:IsDescendantOf(v55) and not movesMesh(v57, p51, v56, v55)) or (v57:HasTag("__forge_excludeFromEmit") or (Get(v57, "VFXGodExclude") == true or Get(v57, "VoidEmitterBlackList") == true))) then
                    p53[v57] = true;
                    table.insert(p52, {
                        source = v57,
                        kind = v56
                    });
                end;
            end;
        end;
    end;
end;

local function randomizers(p59, p60, p61) -- Line: 275
    -- upvalues: u1 (copy), Get (copy)
    for _, child in p59:GetChildren() do
        if not (p61[child] or (not child:IsA("RayValue") or u1.Kind(child, true) ~= "Randomizer") or (child:HasTag("__forge_excludeFromEmit") or (Get(child, "VFXGodExclude") == true or Get(child, "VoidEmitterBlackList") == true))) then
            p61[child] = true;
            table.insert(p60, {
                kind = "Randomizer",
                source = child
            });
        end;
    end;
end;

local function traverse(p62, p63, p64, p65, p66) -- Line: 283
    -- upvalues: Get (copy), u1 (copy), traverse (copy), ownNative (copy), ownScreen (copy), rays (copy), randomizers (copy), authored (copy), u4 (copy)
    if p64[p62] or (p62:IsA("LuaSourceContainer") or (Get(p62, "FXKind") or (p62:FindFirstChild("VFXGodSettings") or p62:FindFirstChild("PartIcleProperties")))) then
        return false;
    end;

    p64[p62] = true;

    if p62:HasTag("__forge_excludeFromEmit") or (Get(p62, "VFXGodExclude") == true and true or Get(p62, "VoidEmitterBlackList") == true) then
        return false;
    end;

    local v67 = u1.Kind(p62, p65);
    local v68;

    if p66 then
        v68 = p66;
    elseif p62.ClassName == "Attachment" then
        v68 = p62:HasTag("Shockwave");
    else
        v68 = false;
    end;

    if not v67 then
        if not p63 and p62:IsA("Light") then
            return true;
        end;

        if p63 then
            if p66 then
                p66 = p62:IsA("BasePart");
            end;

            if p66 then
                return false;
            end;
        end;

        for _, child in p62:GetChildren() do
            if traverse(child, p63, p64, true, v68) then
                return true;
            end;
        end;

        return false;
    end;

    if not p63 then
        return true;
    end;

    local v69;

    if v67 == "Native" then
        if v67 == nil then
            if p66 then
                p66 = p62:IsA("BasePart");
            end;

            v69 = not p66;
        elseif v67 == "Native" then
            v69 = not p62:IsA("Beam") and not ownNative(p62);
        else
            v69 = false;
        end;
    else
        v69 = false;
    end;

    local v70 = {
        source = p62,
        kind = v67,
        root = not p65 or nil
    };
    local v71;

    if v67 == "Screen" then
        v71 = not ownScreen(p62) or nil;
    else
        v71 = nil;
    end;

    v70.forgeScreen = v71;
    v70.finishInline = v69 or nil;
    table.insert(p63, v70);

    if v67 ~= "Spin" then
        if v67 == "Screen" then
            return false;
        end;

        if v67 == "Native" then
            if p62:IsA("Beam") then
                return false;
            end;

            if v69 then
                for _, child in p62:GetChildren() do
                    traverse(child, p63, p64, true, v68);
                end;

                return false;
            end;
        else
            if v67 == "Shockwave" then
                randomizers(p62, p63, p64);

                return false;
            end;

            if not (v67 ~= "Mesh" and (v67 ~= "Path" and v67 ~= "Lightning") or authored(p62)) then
                randomizers(p62, p63, p64);
                rays(p62, v67, p63, p64, u4);

                return false;
            end;
        end;

        rays(p62, v67, p63, p64);

        return false;
    end;

    local v72 = p62:FindFirstChildWhichIsA("BasePart");
    local v73 = v72 and v72:FindFirstChild("EmitOnFinish") or p62:FindFirstChild("EmitOnFinish");

    if v73 and v73:IsA("Folder") then
        p64[v73] = true;
    end;

    local v74 = u1.SpinTrails(p62);

    for _, v in v74 do
        p64[v] = true;
    end;

    for _, v in v74 do
        local v75 = not v:IsA("Beam") and not ownNative(v);

        if v75 then
            local v76 = v;

            for _, child in v:GetChildren() do
                local Parent = v76.Parent;
                local v77;

                while true do
                    if not Parent then
                        v77 = false;
                        break;
                    end;

                    local v78;

                    if Parent.ClassName == "Attachment" then
                        v78 = Parent:HasTag("Shockwave");
                    else
                        v78 = false;
                    end;

                    if v78 then
                        v77 = true;
                        break;
                    end;

                    Parent = Parent.Parent;
                end;

                traverse(child, p63, p64, true, v77);
            end;
        else
            rays(v, "Native", p63, p64);
        end;
    end;

    for _, child in p62:GetChildren() do
        traverse(child, p63, p64, true, v68);
    end;

    return false;
end;

function u1.List(p79) -- Line: 377
    -- upvalues: traverse (copy)
    local v80 = {};
    local v81 = {};

    for _, v in p79 do
        local Parent = v.Parent;
        local v82;

        while true do
            if not Parent then
                v82 = false;
                break;
            end;

            local v83;

            if Parent.ClassName == "Attachment" then
                v83 = Parent:HasTag("Shockwave");
            else
                v83 = false;
            end;

            if v83 then
                v82 = true;
                break;
            end;

            Parent = Parent.Parent;
        end;

        traverse(v, v80, v81, false, v82);
    end;

    return v80;
end;

function u1.Has(p84) -- Line: 384
    -- upvalues: traverse (copy)
    local Parent = p84.Parent;
    local v85 = {};
    local v86;

    while true do
        if not Parent then
            v86 = false;
            break;
        end;

        local v87;

        if Parent.ClassName == "Attachment" then
            v87 = Parent:HasTag("Shockwave");
        else
            v87 = false;
        end;

        if v87 then
            v86 = true;
            break;
        end;

        Parent = Parent.Parent;
    end;

    return traverse(p84, nil, v85, false, v86);
end;

function u1.Collect(p88) -- Line: 387
    -- upvalues: u1 (copy)
    local v89 = {};

    for _, v in p88 do
        if v ~= game and (v ~= workspace and u1.Has(v)) then
            table.insert(v89, v);
        end;
    end;

    return v89;
end;

local u90 = {
    Beam = true,
    Trail = true,
    ParticleEmitter = true,
    PointLight = true,
    SpotLight = true,
    SurfaceLight = true
};
local u91 = {
    Tween = true,
    Randomizer = true,
    AfterImage = true,
    OutlineRim = true,
    Hide = true,
    ColorTint = true,
    PositionAttach = true,
    CFrameAttach = true
};
u1.Drivers = u91;

function u1.PlayedBy(p92) -- Line: 402
    -- upvalues: Get (copy), u1 (copy), perCopy (copy), u90 (copy), u91 (copy)
    if typeof(p92) ~= "Instance" or (p92 == game or p92 == workspace) or (p92:HasTag("__forge_excludeFromEmit") or (Get(p92, "VFXGodExclude") == true or Get(p92, "VoidEmitterBlackList") == true)) then
        return nil;
    end;

    local v93 = p92;

    while p92 and (p92 ~= workspace and p92 ~= game) do
        local v94 = u1.Kind(p92, true);

        if v94 == "Screen" then
            return p92;
        end;

        if v94 and v94 ~= "Native" then
            local v95 = perCopy(p92, v94);

            if v95 and (v93 == v95 or v93:IsDescendantOf(v95)) then
                return p92;
            end;

            local v96;

            if v94 == "Mesh" then
                v96 = p92:FindFirstChild("End");
            else
                v96 = false;
            end;

            if v96 and (v93 == v96 or v93:IsDescendantOf(v96)) then
                return p92;
            end;
        end;

        p92 = p92.Parent;
    end;

    local v97 = u1.Kind(v93, true);

    if v97 ~= "Native" then
        if v97 and not u91[v97] then
            return v93;
        end;

        return nil;
    end;

    if u90[v93.ClassName] then
        if v93.Enabled then
            return nil;
        end;

        return v93;
    end;

    if v93:IsA("Sound") and not v93.Playing then
        return v93;
    end;

    return nil;
end;

u1.Paced = {
    Mesh = true,
    MeshTrail = true,
    Charge = true,
    Path = true,
    Spin = true,
    Lightning = true,
    Shockwave = true,
    Screen = true,
    CameraShake = true,
    SparkBurst = true,
    SpikeBurst = true,
    RisingOrbs = true,
    RockBurst = true
};

return u1;