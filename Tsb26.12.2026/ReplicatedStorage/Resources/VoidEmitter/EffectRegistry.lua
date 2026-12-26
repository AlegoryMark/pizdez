-- ModuleScript: EffectRegistry
-- Path: ReplicatedStorage/Resources/VoidEmitter/EffectRegistry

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
    PositionAttach = true,
    CFrameAttach = true
};

local function excluded(p5) -- Line: 13
    -- upvalues: Get (copy)
    return p5:HasTag("__forge_excludeFromEmit") or (Get(p5, "VFXGodExclude") == true and true or Get(p5, "VoidEmitterBlackList") == true);
end;

local function shockAttachment(p6) -- Line: 19
    local v7;

    if p6.ClassName == "Attachment" then
        v7 = p6:HasTag("Shockwave");
    else
        v7 = false;
    end;

    return v7;
end;

local function underShockwave(p8) -- Line: 22
    local Parent = p8.Parent;

    while Parent do
        local v9;

        if Parent.ClassName == "Attachment" then
            v9 = Parent:HasTag("Shockwave");
        else
            v9 = false;
        end;

        if v9 then
            return true;
        end;

        Parent = Parent.Parent;
    end;

    return false;
end;

local function ownScreen(p10) -- Line: 32
    -- upvalues: Get (copy)
    local v11 = p10:HasTag("VFXGodScreen");

    if not v11 then
        if Get(p10, "PartDistance") == nil and Get(p10, "PartScale") == nil then
            v11 = false;
        else
            v11 = Get(p10, "EffectDuration") ~= nil;
        end;
    end;

    return v11;
end;

local function shockwave(p12) -- Line: 37
    local Parent = p12.Parent;

    if Parent and (Parent.Name == "Rings" or (Parent.Name == "Lines" or Parent.Name == "Debris")) then
        local Parent2 = Parent.Parent;

        while Parent2 do
            if Parent2:HasTag("Shockwave") then
                return true;
            end;

            Parent2 = Parent2.Parent;
        end;
    end;

    for _, child in p12:GetChildren() do
        if child:IsA("Attachment") and (child:HasTag("Shockwave") and not (child:FindFirstChild("Rings", true) or (child:FindFirstChild("Lines", true) or child:FindFirstChild("Debris", true)))) then
            return true;
        end;
    end;

    return false;
end;

local function timed(p13) -- Line: 60
    -- upvalues: u3 (copy), Get (copy)
    for _, v in u3 do
        if Get(p13, v) ~= nil then
            return true;
        end;
    end;

    return false;
end;

function u1.Kind(p14, p15) -- Line: 69
    -- upvalues: Get (copy), shockwave (copy), ParticleRuntime (copy), u3 (copy), u2 (copy)
    if p14:IsA("LuaSourceContainer") or Get(p14, "FXKind") then
        return nil;
    end;

    if p14:HasTag("BezierParticle") then
        return "Path";
    end;

    if p14:HasTag("LightningBolt") then
        return "Lightning";
    end;

    if p14:HasTag("CameraShake") then
        return "CameraShake";
    end;

    if p14:HasTag("Charge") then
        return "Charge";
    end;

    if p14:HasTag("MeshTrail") then
        return "MeshTrail";
    end;

    if p14:HasTag("Scatter") then
        return "Scatter";
    end;

    if p14:IsA("RayValue") then
        return p14:HasTag("AfterImage") and "AfterImage" or (p14:HasTag("OutlineRim") and "OutlineRim" or (p14:HasTag("Hide") and "Hide" or (p14:HasTag("PositionAttach") and "PositionAttach" or (p14:HasTag("CFrameAttach") and "CFrameAttach" or ((p14:HasTag("PropertyRandomizer") or p14:HasTag("AttributeRandomizer")) and "Randomizer" or "Tween")))));
    end;

    if p14:IsA("Model") then
        local Start = p14:FindFirstChild("Start");
        local End = p14:FindFirstChild("End");

        if Start and (End and (Start:IsA("BasePart") and End:IsA("BasePart"))) then
            return "Mesh";
        end;

        if Get(p14, "SpinRotation") ~= nil or (Get(p14, "Scale_Start") ~= nil or Get(p14, "Scale_End") ~= nil) then
            return "Spin";
        end;
    end;

    if p14:IsA("BasePart") then
        if p15 == nil then
            if (Get(p14, "PartDistance") ~= nil and true or Get(p14, "PartScale") ~= nil) and (Get(p14, "Enabled") == true or Get(p14, "EffectDuration") ~= nil) or p14:HasTag("VFXGodScreen") then
                return "Screen";
            end;
        else
            local v16 = p14:HasTag("VFXGodScreen");

            if not v16 then
                if Get(p14, "PartDistance") == nil and Get(p14, "PartScale") == nil then
                    v16 = false;
                else
                    v16 = Get(p14, "EffectDuration") ~= nil;
                end;
            end;

            if v16 then
                return "Screen";
            end;
        end;

        if shockwave(p14) then
            return "Shockwave";
        end;

        if p15 == false and Get(p14, "Enabled") then
            local Parent = p14.Parent;
            local v17;

            while true do
                if not Parent then
                    v17 = false;
                    break;
                end;

                local v18;

                if Parent.ClassName == "Attachment" then
                    v18 = Parent:HasTag("Shockwave");
                else
                    v18 = false;
                end;

                if v18 then
                    v17 = true;
                    break;
                end;

                Parent = Parent.Parent;
            end;

            if not (v17 or ParticleRuntime.IsEmitter(p14)) then
                return "Screen";
            end;
        end;
    end;

    if p15 ~= nil and p14:IsA("Light") then
        local v19 = false;

        for _, v in u3 do
            if Get(p14, v) ~= nil then
                v19 = true;
                break;
            end;
        end;

        if not v19 then
            return nil;
        end;
    end;

    return u2[p14.ClassName] and "Native" or nil;
end;

local function authored(p20) -- Line: 152
    -- upvalues: Get (copy)
    while p20 and p20 ~= game do
        if Get(p20, "VFXGodCreator") ~= nil then
            return true;
        end;

        p20 = p20.Parent;
    end;

    return false;
end;

local function ownNative(p21) -- Line: 162
    -- upvalues: authored (copy), u3 (copy), Get (copy)
    if authored(p21) then
        return true;
    end;

    if not (p21:IsA("Trail") or p21:IsA("Light")) then
        return (Get(p21, "EffectDuration") ~= nil or Get(p21, "Duration") ~= nil) and true or Get(p21, "EmitLifetime") ~= nil;
    end;

    for _, v in u3 do
        if Get(p21, v) ~= nil then
            return true;
        end;
    end;

    return false;
end;

local function opens(p22, p23, p24) -- Line: 173
    -- upvalues: ownNative (copy)
    if p23 == nil then
        if p24 then
            p24 = p22:IsA("BasePart");
        end;

        return not p24;
    end;

    local v25;

    if p23 == "Native" then
        v25 = not p22:IsA("Beam") and not ownNative(p22);
    else
        v25 = false;
    end;

    return v25;
end;

function u1.SpinTrails(p26) -- Line: 179
    -- upvalues: Get (copy), u1 (copy), ownNative (copy)
    local u27 = {};

    local function visit(p28, p29) -- Line: 181
        -- upvalues: Get (ref), u27 (copy), u1 (ref), ownNative (ref), visit (copy)
        for _, child in p28:GetChildren() do
            if not (child:HasTag("__forge_excludeFromEmit") or (Get(child, "VFXGodExclude") == true or Get(child, "VoidEmitterBlackList") == true)) then
                if child:IsA("Trail") then
                    table.insert(u27, child);
                elseif not (child:IsA("Folder") and child.Name == "EmitOnFinish" or child:IsA("LuaSourceContainer")) then
                    local v30 = u1.Kind(child, true);
                    local v31;

                    if v30 == nil then
                        local v32;

                        if p29 then
                            v32 = child:IsA("BasePart");
                        else
                            v32 = p29;
                        end;

                        v31 = not v32;
                    elseif v30 == "Native" then
                        v31 = not child:IsA("Beam") and not ownNative(child);
                    else
                        v31 = false;
                    end;

                    if v31 then
                        local v33;

                        if p29 then
                            v33 = p29;
                        elseif child.ClassName == "Attachment" then
                            v33 = child:HasTag("Shockwave");
                        else
                            v33 = false;
                        end;

                        visit(child, v33);
                    end;
                end;
            end;
        end;
    end;

    local Parent = p26.Parent;
    local v34;

    while true do
        if not Parent then
            v34 = false;
            break;
        end;

        local v35;

        if Parent.ClassName == "Attachment" then
            v35 = Parent:HasTag("Shockwave");
        else
            v35 = false;
        end;

        if v35 then
            v34 = true;
            break;
        end;

        Parent = Parent.Parent;
    end;

    visit(p26, v34);

    return u27;
end;

local function inFinishFolder(p36, p37) -- Line: 202
    local Parent = p36.Parent;

    while Parent and Parent ~= p37 do
        if Parent.Name == "EmitOnFinish" then
            return true;
        end;

        Parent = Parent.Parent;
    end;

    return false;
end;

local function perCopy(p38, p39) -- Line: 212
    if p39 == "Mesh" then
        return p38:FindFirstChild("Start");
    end;

    if p39 == "Path" or (p39 == "Lightning" or (p39 == "Charge" or (p39 == "MeshTrail" or p39 == "Scatter"))) then
        local v40 = p39 == "Scatter" and p38:FindFirstChildOfClass("Model");

        if v40 then
            return v40;
        end;

        local v41 = p38:FindFirstChildOfClass("Part");

        if v41 then
            return v41;
        end;

        for _, child in p38:GetChildren() do
            if child:IsA("BasePart") and (child.Name ~= "End" and child.Name ~= "HitVFX") then
                return child;
            end;
        end;

        if p39 == "MeshTrail" then
            return p38:FindFirstChildOfClass("Model");
        end;
    end;

    return nil;
end;

local function rays(p42, p43, p44, p45, p46) -- Line: 239
    -- upvalues: perCopy (copy), u1 (copy), Get (copy)
    local v47 = perCopy(p42, p43);

    for _, descendant in p42:GetDescendants() do
        if not p45[descendant] and descendant:IsA("RayValue") then
            local v48 = u1.Kind(descendant, true);

            if v48 and (v48 ~= "Native" and (not p46 or p46[v48])) then
                local Parent = descendant.Parent;
                local v49 = descendant;
                local v50;

                while true do
                    if not Parent or Parent == p42 then
                        v50 = false;
                        break;
                    end;

                    if Parent.Name == "EmitOnFinish" then
                        v50 = true;
                        break;
                    end;

                    Parent = Parent.Parent;
                end;

                if not (v50 or v47 and v49:IsDescendantOf(v47) or (v49:HasTag("__forge_excludeFromEmit") or (Get(v49, "VFXGodExclude") == true or Get(v49, "VoidEmitterBlackList") == true))) then
                    p45[v49] = true;
                    table.insert(p44, {
                        source = v49,
                        kind = v48
                    });
                end;
            end;
        end;
    end;
end;

local function randomizers(p51, p52, p53) -- Line: 258
    -- upvalues: u1 (copy), Get (copy)
    for _, child in p51:GetChildren() do
        if not (p53[child] or (not child:IsA("RayValue") or u1.Kind(child, true) ~= "Randomizer") or (child:HasTag("__forge_excludeFromEmit") or (Get(child, "VFXGodExclude") == true or Get(child, "VoidEmitterBlackList") == true))) then
            p53[child] = true;
            table.insert(p52, {
                kind = "Randomizer",
                source = child
            });
        end;
    end;
end;

local function traverse(p54, p55, p56, p57, p58) -- Line: 267
    -- upvalues: Get (copy), u1 (copy), traverse (copy), ownNative (copy), rays (copy), randomizers (copy), authored (copy), u4 (copy)
    if p56[p54] or (p54:IsA("LuaSourceContainer") or (Get(p54, "FXKind") or (p54:FindFirstChild("VFXGodSettings") or p54:FindFirstChild("PartIcleProperties")))) then
        return false;
    end;

    p56[p54] = true;

    if p54:HasTag("__forge_excludeFromEmit") or (Get(p54, "VFXGodExclude") == true and true or Get(p54, "VoidEmitterBlackList") == true) then
        return false;
    end;

    local v59 = u1.Kind(p54, p57);
    local v60;

    if p58 then
        v60 = p58;
    elseif p54.ClassName == "Attachment" then
        v60 = p54:HasTag("Shockwave");
    else
        v60 = false;
    end;

    if not v59 then
        if not p55 and p54:IsA("Light") then
            return true;
        end;

        if p55 then
            if p58 then
                p58 = p54:IsA("BasePart");
            end;

            if p58 then
                return false;
            end;
        end;

        for _, child in p54:GetChildren() do
            if traverse(child, p55, p56, true, v60) then
                return true;
            end;
        end;

        return false;
    end;

    if not p55 then
        return true;
    end;

    local v61;

    if v59 == "Native" then
        if v59 == nil then
            if p58 then
                p58 = p54:IsA("BasePart");
            end;

            v61 = not p58;
        elseif v59 == "Native" then
            v61 = not p54:IsA("Beam") and not ownNative(p54);
        else
            v61 = false;
        end;
    else
        v61 = false;
    end;

    local v62 = {
        source = p54,
        kind = v59,
        root = not p57 or nil
    };
    local v63;

    if v59 == "Screen" then
        local v64 = p54:HasTag("VFXGodScreen");

        if not v64 then
            if Get(p54, "PartDistance") == nil and Get(p54, "PartScale") == nil then
                v64 = false;
            else
                v64 = Get(p54, "EffectDuration") ~= nil;
            end;
        end;

        v63 = not v64 or nil;
    else
        v63 = nil;
    end;

    v62.forgeScreen = v63;
    v62.finishInline = v61 or nil;
    table.insert(p55, v62);

    if v59 ~= "Spin" then
        if v59 == "Screen" then
            return false;
        end;

        if v59 == "Native" then
            if p54:IsA("Beam") then
                return false;
            end;

            if v61 then
                for _, child in p54:GetChildren() do
                    traverse(child, p55, p56, true, v60);
                end;

                return false;
            end;
        else
            if v59 == "Shockwave" then
                randomizers(p54, p55, p56);

                return false;
            end;

            if not (v59 ~= "Mesh" and (v59 ~= "Path" and v59 ~= "Lightning") or authored(p54)) then
                randomizers(p54, p55, p56);
                rays(p54, v59, p55, p56, u4);

                return false;
            end;
        end;

        rays(p54, v59, p55, p56);

        return false;
    end;

    local v65 = p54:FindFirstChildWhichIsA("BasePart");
    local v66 = v65 and v65:FindFirstChild("EmitOnFinish") or p54:FindFirstChild("EmitOnFinish");

    if v66 and v66:IsA("Folder") then
        p56[v66] = true;
    end;

    local v67 = u1.SpinTrails(p54);

    for _, v in v67 do
        p56[v] = true;
    end;

    for _, v in v67 do
        local v68 = not v:IsA("Beam") and not ownNative(v);

        if v68 then
            local v69 = v;

            for _, child in v:GetChildren() do
                local Parent = v69.Parent;
                local v70;

                while true do
                    if not Parent then
                        v70 = false;
                        break;
                    end;

                    local v71;

                    if Parent.ClassName == "Attachment" then
                        v71 = Parent:HasTag("Shockwave");
                    else
                        v71 = false;
                    end;

                    if v71 then
                        v70 = true;
                        break;
                    end;

                    Parent = Parent.Parent;
                end;

                traverse(child, p55, p56, true, v70);
            end;
        else
            rays(v, "Native", p55, p56);
        end;
    end;

    for _, child in p54:GetChildren() do
        traverse(child, p55, p56, true, v60);
    end;

    return false;
end;

function u1.List(p72) -- Line: 363
    -- upvalues: traverse (copy)
    local v73 = {};
    local v74 = {};

    for _, v in p72 do
        local Parent = v.Parent;
        local v75;

        while true do
            if not Parent then
                v75 = false;
                break;
            end;

            local v76;

            if Parent.ClassName == "Attachment" then
                v76 = Parent:HasTag("Shockwave");
            else
                v76 = false;
            end;

            if v76 then
                v75 = true;
                break;
            end;

            Parent = Parent.Parent;
        end;

        traverse(v, v73, v74, false, v75);
    end;

    return v73;
end;

function u1.Has(p77) -- Line: 370
    -- upvalues: traverse (copy)
    local Parent = p77.Parent;
    local v78 = {};
    local v79;

    while true do
        if not Parent then
            v79 = false;
            break;
        end;

        local v80;

        if Parent.ClassName == "Attachment" then
            v80 = Parent:HasTag("Shockwave");
        else
            v80 = false;
        end;

        if v80 then
            v79 = true;
            break;
        end;

        Parent = Parent.Parent;
    end;

    return traverse(p77, nil, v78, false, v79);
end;

function u1.Collect(p81) -- Line: 373
    -- upvalues: u1 (copy)
    local v82 = {};

    for _, v in p81 do
        if v ~= game and (v ~= workspace and u1.Has(v)) then
            table.insert(v82, v);
        end;
    end;

    return v82;
end;

local u83 = {
    Beam = true,
    Trail = true,
    ParticleEmitter = true,
    PointLight = true,
    SpotLight = true,
    SurfaceLight = true
};
local u84 = {
    Tween = true,
    Randomizer = true,
    AfterImage = true,
    OutlineRim = true,
    Hide = true,
    PositionAttach = true,
    CFrameAttach = true
};

function u1.PlayedBy(p85) -- Line: 393
    -- upvalues: Get (copy), u1 (copy), perCopy (copy), u83 (copy), u84 (copy)
    if typeof(p85) ~= "Instance" or (p85 == game or p85 == workspace) or (p85:HasTag("__forge_excludeFromEmit") or (Get(p85, "VFXGodExclude") == true or Get(p85, "VoidEmitterBlackList") == true)) then
        return nil;
    end;

    local v86 = p85;

    while p85 and (p85 ~= workspace and p85 ~= game) do
        local v87 = u1.Kind(p85, true);

        if v87 == "Screen" then
            return p85;
        end;

        if v87 and v87 ~= "Native" then
            local v88 = perCopy(p85, v87);

            if v88 and (v86 == v88 or v86:IsDescendantOf(v88)) then
                return p85;
            end;

            local v89;

            if v87 == "Mesh" then
                v89 = p85:FindFirstChild("End");
            else
                v89 = false;
            end;

            if v89 and (v86 == v89 or v86:IsDescendantOf(v89)) then
                return p85;
            end;
        end;

        p85 = p85.Parent;
    end;

    local v90 = u1.Kind(v86, true);

    if v90 ~= "Native" then
        if v90 and not u84[v90] then
            return v86;
        end;

        return nil;
    end;

    if u83[v86.ClassName] then
        if v86.Enabled then
            return nil;
        end;

        return v86;
    end;

    if v86:IsA("Sound") and not v86.Playing then
        return v86;
    end;

    return nil;
end;

return u1;