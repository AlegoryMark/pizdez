-- ModuleScript: MechCache
-- Path: ReplicatedStorage/Resources/MechCache

-- Decompiled with Potassium's decompiler.

local u1 = {};
local u2 = setmetatable({}, {
    __mode = "k"
});
local u3 = {
    Root = { "MasterBone", "Root" },
    UpperTorso = { "MasterBone", "Root", "UpperTorso" },
    Waist = { "MasterBone", "Root", "Waist" },
    Head = { "MasterBone", "Root", "UpperTorso", "Head" },
    ["Eye.L"] = { "MasterBone", "Root", "UpperTorso", "Head" },
    ["Eye.R"] = { "MasterBone", "Root", "UpperTorso", "Head" },
    ["UpperArm.L"] = { "MasterBone", "Root", "UpperTorso", "UpperArm.L" },
    ["UpperArm.R"] = { "MasterBone", "Root", "UpperTorso", "UpperArm.R" },
    ["LowerArm.L"] = { "MasterBone", "Root", "UpperTorso", "UpperArm.L", "LowerArm.L" },
    ["LowerArm.R"] = { "MasterBone", "Root", "UpperTorso", "UpperArm.R", "LowerArm.R" },
    ["Hand.L"] = { "MasterBone", "Root", "UpperTorso", "UpperArm.L", "LowerArm.L", "Hand.L" },
    ["Hand.R"] = { "MasterBone", "Root", "UpperTorso", "UpperArm.R", "LowerArm.R", "Hand.R" },
    ["UpperLeg.L"] = { "MasterBone", "Root", "Waist", "UpperLeg.L" },
    ["UpperLeg.R"] = { "MasterBone", "Root", "Waist", "UpperLeg.R" },
    ["LowerLeg.L"] = { "MasterBone", "Root", "Waist", "UpperLeg.L", "LowerLeg.L" },
    ["LowerLeg.R"] = { "MasterBone", "Root", "Waist", "UpperLeg.R", "LowerLeg.R" },
    ["Foot.L"] = { "MasterBone", "Root", "Waist", "UpperLeg.L", "LowerLeg.L", "Foot.L" },
    ["Foot.R"] = { "MasterBone", "Root", "Waist", "UpperLeg.R", "LowerLeg.R", "Foot.R" },
    ["Foot.Sole.Extra.L"] = { { "MasterBone", "Root", "Waist", "UpperLeg.L", "LowerLeg.L", "Foot.L", "Foot.Front.Extra.L", "Foot.Front.Extra.001.L", "Foot.Sole.L", "Foot.Sole.Extra.L" }, { "MasterBone", "Root", "Waist", "UpperLeg.L", "LowerLeg.L", "Foot.L" } },
    ["Foot.Sole.L.001"] = { { "MasterBone", "Root", "Waist", "UpperLeg.L", "LowerLeg.L", "Foot.L", "Foot.Front.Extra.L", "Foot.Front.Extra.001.L", "Foot.Sole.L", "Foot.Sole.L.001" }, { "MasterBone", "Root", "Waist", "UpperLeg.L", "LowerLeg.L", "Foot.L" } },
    ["Foot.Sole.R.001"] = { { "MasterBone", "Root", "Waist", "UpperLeg.R", "LowerLeg.R", "Foot.R", "Foot.Front.Extra.R", "Foot.Front.Extra.001.R", "Foot.Sole.R", "Foot.Sole.R.001" }, { "MasterBone", "Root", "Waist", "UpperLeg.R", "LowerLeg.R", "Foot.R" } },
    ["LowerLeg.Back.Propulsor.Left.L"] = { { "MasterBone", "Root", "Waist", "UpperLeg.L", "LowerLeg.L", "LowerLeg.Back.Propulsor.Left.L" }, { "MasterBone", "Root", "Waist", "UpperLeg.L", "LowerLeg.L" } },
    ["LowerLeg.Back.Propulsor.Right.L"] = { { "MasterBone", "Root", "Waist", "UpperLeg.L", "LowerLeg.L", "LowerLeg.Back.Propulsor.Right.L" }, { "MasterBone", "Root", "Waist", "UpperLeg.L", "LowerLeg.L" } },
    ["LowerLeg.Back.Propulsor.Left.R"] = { { "MasterBone", "Root", "Waist", "UpperLeg.R", "LowerLeg.R", "LowerLeg.Back.Propulsor.Left.R" }, { "MasterBone", "Root", "Waist", "UpperLeg.R", "LowerLeg.R" } },
    ["LowerLeg.Back.Propulsor.Right.R"] = { { "MasterBone", "Root", "Waist", "UpperLeg.R", "LowerLeg.R", "LowerLeg.Back.Propulsor.Right.R" }, { "MasterBone", "Root", "Waist", "UpperLeg.R", "LowerLeg.R" } },
    ["Jetpack.Main"] = { "MasterBone", "Root", "UpperTorso", "Jetpack.Main" },
    ["Jetpack.Propulsive.L"] = { { "MasterBone", "Root", "UpperTorso", "Jetpack.Main", "Jetpack.Propulsive.L" }, { "MasterBone", "Root", "UpperTorso", "Jetpack.Main" } },
    ["Jetpack.Propulsive.R"] = { { "MasterBone", "Root", "UpperTorso", "Jetpack.Main", "Jetpack.Propulsive.R" }, { "MasterBone", "Root", "UpperTorso", "Jetpack.Main" } },
    ["UpperWing.L"] = { "MasterBone", "Root", "UpperTorso", "Jetpack.Main", "UpperWing.L" },
    ["UpperWing.R"] = { "MasterBone", "Root", "UpperTorso", "Jetpack.Main", "UpperWing.R" },
    ["UpperWing.Top.L"] = { "MasterBone", "Root", "UpperTorso", "Jetpack.Main", "UpperWing.L", "UpperWing.Top.L" },
    ["UpperWing.Top.R"] = { "MasterBone", "Root", "UpperTorso", "Jetpack.Main", "UpperWing.R", "UpperWing.Top.R" },
    ["UpperWing.Middle.Top.L"] = { "MasterBone", "Root", "UpperTorso", "Jetpack.Main", "UpperWing.L", "UpperWing.Middle.Top.L" },
    ["UpperWing.Middle.Top.R"] = { "MasterBone", "Root", "UpperTorso", "Jetpack.Main", "UpperWing.R", "UpperWing.Middle.Top.R" },
    ["UpperWing.Middle.001.L"] = { "MasterBone", "Root", "UpperTorso", "Jetpack.Main", "UpperWing.L", "UpperWing.Middle.Top.L", "UpperWing.Middle.001.L" },
    ["UpperWing.Middle.001.R"] = { "MasterBone", "Root", "UpperTorso", "Jetpack.Main", "UpperWing.R", "UpperWing.Middle.Top.R", "UpperWing.Middle.001.R" },
    ["UpperWing.Bottom.Top.L"] = { "MasterBone", "Root", "UpperTorso", "Jetpack.Main", "UpperWing.L", "UpperWing.Top.L", "UpperWing.Bottom.Top.L" },
    ["UpperWing.Bottom.Top.R"] = { "MasterBone", "Root", "UpperTorso", "Jetpack.Main", "UpperWing.R", "UpperWing.Top.R", "UpperWing.Bottom.Top.R" },
    ["UpperWing.Middle.Middle.004.L"] = { "MasterBone", "Root", "UpperTorso", "Jetpack.Main", "UpperWing.L", "UpperWing.Middle.Middle.001.L", "UpperWing.Middle.Middle.002.L", "UpperWing.Middle.Middle.003.L", "UpperWing.Middle.Middle.004.L" },
    ["UpperWing.Middle.Middle.004.R"] = { "MasterBone", "Root", "UpperTorso", "Jetpack.Main", "UpperWing.R", "UpperWing.Middle.Middle.001.R", "UpperWing.Middle.Middle.002.R", "UpperWing.Middle.Middle.003.R", "UpperWing.Middle.Middle.004.R" },
    ["Sword.root"] = { { "MasterBone", "Root", "UpperTorso", "UpperArm.R", "LowerArm.R", "Hand.R", "Sword.rootSWORD" }, { "MasterBone", "Root", "UpperTorso", "UpperArm.R", "LowerArm.R", "Hand.R", "Sword.root" } },
    ["Sword.rootSWORD"] = { "MasterBone", "Root", "UpperTorso", "UpperArm.R", "LowerArm.R", "Hand.R", "Sword.rootSWORD" },
    ["Bone.037"] = { { "MasterBone", "Root", "UpperTorso", "UpperArm.R", "LowerArm.R", "Hand.R", "Sword.rootSWORD", "Bone.037SWORD" }, { "MasterBone", "Root", "UpperTorso", "UpperArm.R", "LowerArm.R", "Hand.R", "Sword.root", "Bone.037" } },
    ["Bone.034"] = { { "MasterBone", "Root", "UpperTorso", "UpperArm.R", "LowerArm.R", "Hand.R", "Sword.rootSWORD", "Bone.037SWORD", "Bone.034SWORD" }, { "MasterBone", "Root", "UpperTorso", "UpperArm.R", "LowerArm.R", "Hand.R", "Sword.root", "Bone.037", "Bone.034" } },
    Bone = { { "MasterBone", "Root", "UpperTorso", "UpperArm.R", "LowerArm.R", "Hand.R", "Sword.rootSWORD", "Bone.037SWORD", "Bone.034SWORD", "BoneSWORD" }, { "MasterBone", "Root", "UpperTorso", "UpperArm.R", "LowerArm.R", "Hand.R", "Sword.root", "Bone.037", "Bone.034", "Bone" } },
    ["Bone.007"] = { { "MasterBone", "Root", "UpperTorso", "UpperArm.R", "LowerArm.R", "Hand.R", "Sword.rootSWORD", "Bone.037SWORD", "Bone.034SWORD", "BoneSWORD", "Bone.007SWORD" }, { "MasterBone", "Root", "UpperTorso", "UpperArm.R", "LowerArm.R", "Hand.R", "Sword.root", "Bone.037", "Bone.034", "Bone", "Bone.007" } },
    ["Bone.038"] = { "MasterBone", "Root", "UpperTorso", "UpperArm.R", "LowerArm.R", "Bone.039", "Bone.040", "Bone.038" },
    ["Middle.Finger.002.L"] = { "MasterBone", "Root", "UpperTorso", "UpperArm.L", "LowerArm.L", "Hand.L", "Middle.Finger.L", "Middle.Joint.L", "Middle.Finger.001.L", "Middle.Joint.001.L", "Middle.Finger.002.L" },
    ["Middle.Finger.002.R"] = { "MasterBone", "Root", "UpperTorso", "UpperArm.R", "LowerArm.R", "Hand.R", "Middle.Finger.R", "Middle.Joint.R", "Middle.Finger.001.R", "Middle.Joint.001.R", "Middle.Finger.002.R" }
};

local function resolveRootPart(p4) -- Line: 110
    if typeof(p4) ~= "Instance" then
        return nil;
    end;

    if p4:IsA("BasePart") then
        return p4;
    end;

    if p4:FindFirstChild("Mech") then
        p4 = p4.Mech;
    end;

    if p4:IsA("Model") then
        return p4:FindFirstChild("RootPart") or p4.PrimaryPart;
    end;

    return nil;
end;

local function resolvePath(p5, p6) -- Line: 131
    for _, v in ipairs(p6) do
        if not p5 then
            return nil;
        end;

        p5 = p5:FindFirstChild(v);
    end;

    return p5;
end;

local function resolveAnyPath(p7, p8) -- Line: 144
    -- upvalues: resolvePath (copy)
    if typeof(p8[1]) ~= "table" then
        return resolvePath(p7, p8);
    end;

    for _, v in ipairs(p8) do
        local v9 = resolvePath(p7, v);

        if v9 then
            return v9;
        end;
    end;

    return nil;
end;

local function addIfFound(p10, p11) -- Line: 159
    if p11 then
        table.insert(p10, p11);
    end;
end;

local function buildCategories(p12) -- Line: 165
    local v13 = {
        ["Jetpack.Main"] = {}
    };
    local v14 = v13["Jetpack.Main"];
    local v15 = p12["Jetpack.Propulsive.L"];

    if v15 then
        table.insert(v14, v15);
    end;

    local v16 = v13["Jetpack.Main"];
    local v17 = p12["Jetpack.Propulsive.R"];

    if v17 then
        table.insert(v16, v17);
    end;

    local v18 = v13["Jetpack.Main"];
    local v19 = p12["UpperWing.Top.L"];

    if v19 then
        table.insert(v18, v19);
    end;

    local v20 = v13["Jetpack.Main"];
    local v21 = p12["UpperWing.Top.R"];

    if v21 then
        table.insert(v20, v21);
    end;

    v13["UpperLeg.L"] = {};
    local v22 = v13["UpperLeg.L"];
    local v23 = p12["LowerLeg.Back.Propulsor.Left.L"];

    if v23 then
        table.insert(v22, v23);
    end;

    local v24 = v13["UpperLeg.L"];
    local v25 = p12["LowerLeg.Back.Propulsor.Right.L"];

    if v25 then
        table.insert(v24, v25);
    end;

    local v26 = v13["UpperLeg.L"];
    local v27 = p12["Foot.Sole.Extra.L"];

    if v27 then
        table.insert(v26, v27);
    end;

    v13["UpperLeg.R"] = {};
    local v28 = v13["UpperLeg.R"];
    local v29 = p12["LowerLeg.Back.Propulsor.Left.R"];

    if v29 then
        table.insert(v28, v29);
    end;

    local v30 = v13["UpperLeg.R"];
    local v31 = p12["LowerLeg.Back.Propulsor.Right.R"];

    if v31 then
        table.insert(v30, v31);
    end;

    local v32 = v13["UpperLeg.R"];
    local v33 = p12["Foot.Sole.R.001"];

    if v33 then
        table.insert(v32, v33);
    end;

    v13["Jetpack.Propulsive.Holder.Bottom"] = {};
    local v34 = v13["Jetpack.Propulsive.Holder.Bottom"];
    local v35 = p12["Jetpack.Propulsive.L"];

    if v35 then
        table.insert(v34, v35);
    end;

    local v36 = v13["Jetpack.Propulsive.Holder.Bottom"];
    local v37 = p12["Jetpack.Propulsive.R"];

    if v37 then
        table.insert(v36, v37);
    end;

    return v13;
end;

local function buildMechHits(p38) -- Line: 191
    -- upvalues: buildCategories (copy)
    local v39 = {
        ["Eye.L"] = p38.Head,
        ["Eye.R"] = p38.Head,
        ["Foot.Sole.Extra.L"] = p38["Foot.L"],
        ["Foot.Sole.R.001"] = p38["Foot.R"],
        ["Jetpack.Propulsive.L"] = p38["Jetpack.Propulsive.L"],
        ["Jetpack.Propulsive.R"] = p38["Jetpack.Propulsive.R"],
        ["LowerArm.L"] = p38["LowerArm.L"],
        ["LowerArm.R"] = p38["LowerArm.R"],
        ["LowerLeg.Back.Propulsor.Left.L"] = p38["LowerLeg.Back.Propulsor.Left.L"],
        ["LowerLeg.Back.Propulsor.Left.R"] = p38["LowerLeg.Back.Propulsor.Left.R"],
        ["LowerLeg.Back.Propulsor.Right.L"] = p38["LowerLeg.Back.Propulsor.Right.L"],
        ["LowerLeg.Back.Propulsor.Right.R"] = p38["LowerLeg.Back.Propulsor.Right.R"],
        ["UpperWing.Top.L"] = p38["UpperWing.Top.L"],
        ["UpperWing.Top.R"] = p38["UpperWing.Top.R"]
    };
    v39.Categories = buildCategories(v39);

    return v39;
end;

local function buildMechSlice(p40) -- Line: 214
    return {
        Bone = p40.Bone,
        ["Bone.007"] = p40["Bone.007"],
        ["Bone.034"] = p40["Bone.034"],
        ["Eye.L"] = p40.Head,
        ["Eye.R"] = p40.Head,
        ["Foot.Sole.Extra.L"] = p40["Foot.L"],
        ["Foot.Sole.L.001"] = p40["Foot.L"],
        ["Foot.Sole.R.001"] = p40["Foot.R"],
        ["Jetpack.Propulsive.L"] = p40["Jetpack.Main"],
        ["Jetpack.Propulsive.R"] = p40["Jetpack.Main"],
        ["LowerArm.L"] = p40["LowerArm.L"],
        ["LowerArm.R"] = p40["LowerArm.R"],
        ["LowerLeg.Back.Propulsor.Left.L"] = p40["LowerLeg.L"],
        ["LowerLeg.Back.Propulsor.Left.R"] = p40["LowerLeg.R"],
        ["LowerLeg.Back.Propulsor.Right.L"] = p40["LowerLeg.L"],
        ["LowerLeg.Back.Propulsor.Right.R"] = p40["LowerLeg.R"],
        ["Sword.root"] = p40["Sword.root"],
        ["UpperWing.Middle.Top.L"] = p40["UpperWing.Middle.Top.L"],
        ["UpperWing.Middle.Top.R"] = p40["UpperWing.Middle.Top.R"],
        ["UpperWing.Top.L"] = p40["UpperWing.Top.L"],
        ["UpperWing.Top.R"] = p40["UpperWing.Top.R"]
    };
end;

local function indexCache(p41, p42, p43) -- Line: 242
    -- upvalues: u2 (copy)
    u2[p42] = p43;
    local Parent = p42.Parent;

    if Parent then
        u2[Parent] = p43;

        if Parent.Parent then
            u2[Parent.Parent] = p43;
        end;
    end;

    if typeof(p41) == "Instance" then
        u2[p41] = p43;
    end;
end;

function u1.Set(p44) -- Line: 259
    -- upvalues: resolveRootPart (copy), u2 (copy), u3 (copy), resolveAnyPath (copy), buildCategories (copy), buildMechHits (copy), buildMechSlice (copy)
    if tostring(p44) == "HumanoidRootPart" then
        p44 = p44.Parent;
    end;

    local v45 = resolveRootPart(p44);

    if not v45 then
        return nil;
    end;

    if u2[v45] then
        return u2[v45];
    end;

    local u46 = {
        RootPart = v45
    };

    for i, v in pairs(u3) do
        u46[i] = resolveAnyPath(v45, v);
    end;

    u46.Toe = u46["Foot.L"];
    u46["Sole R"] = u46["Foot.R"];
    u46["Sole L"] = u46["Foot.L"];
    u46["Extra R"] = u46["LowerLeg.R"];
    u46["Extra L"] = u46["LowerLeg.L"];
    u46["LowerlegBackPropulsor L1"] = u46["LowerLeg.Back.Propulsor.Left.L"];
    u46["LowerlegBackPropulsor L2"] = u46["LowerLeg.Back.Propulsor.Right.L"];
    u46["LowerlegBackPropulsor R1"] = u46["LowerLeg.Back.Propulsor.Left.R"];
    u46["LowerlegBackPropulsor R2"] = u46["LowerLeg.Back.Propulsor.Right.R"];
    u46.Categories = buildCategories(u46);
    u46.MechHits = buildMechHits(u46);
    u46.MechSlice = buildMechSlice(u46);
    u2[v45] = u46;
    local Parent = v45.Parent;

    if Parent then
        u2[Parent] = u46;

        if Parent.Parent then
            u2[Parent.Parent] = u46;
        end;
    end;

    if typeof(p44) == "Instance" then
        u2[p44] = u46;
    end;

    v45.Destroying:Once(function() -- Line: 294
        -- upvalues: u2 (ref), u46 (copy)
        for i, v in pairs(u2) do
            if v == u46 then
                u2[i] = nil;
            end;
        end;
    end);

    return u46;
end;

function u1.Get(p47) -- Line: 305
    -- upvalues: u2 (copy), resolveRootPart (copy), u1 (copy)
    if typeof(p47) == "Instance" then
        if tostring(p47) == "HumanoidRootPart" or tostring(p47) == "RootPart" then
            p47 = p47.Parent;
        end;

        if tostring(p47) == "Mech" then
            p47 = p47.Parent;
        end;

        local v48 = u2[p47];

        if v48 then
            return v48;
        end;

        local v49 = resolveRootPart(p47);

        if v49 and u2[v49] then
            return u2[v49];
        end;
    end;

    return u1.Set(p47);
end;

local function resetVFX(p50) -- Line: 331
    for _, descendant in ipairs(p50:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            descendant.Enabled = false;
            local Attribute = descendant:GetAttribute("_defRate");

            if Attribute == nil then
                descendant:SetAttribute("_defRate", descendant.Rate);
            else
                descendant.Rate = Attribute;
            end;
        elseif descendant:IsA("Beam") or descendant:IsA("Trail") then
            descendant.Enabled = false;
        end;
    end;
end;

function u1.ResetVFX(p51) -- Line: 347
    -- upvalues: resetVFX (copy)
    if p51 then
        resetVFX(p51);
    end;
end;

function u1.GetVFX(p52, p53, p54, p55) -- Line: 355
    -- upvalues: u1 (copy), resetVFX (copy)
    local v56 = u1.Get(p52);

    if not v56 then
        return nil, false;
    end;

    if not p55 then
        return nil, false;
    end;

    v56._vfxPool = v56._vfxPool or {};
    local v57 = v56._vfxPool[p53];

    if v57 and v57.Parent then
        resetVFX(v57);

        return v57, true;
    end;

    local v58 = p54:Clone();
    v58.Parent = p55;
    v56._vfxPool[p53] = v58;

    return v58, false;
end;

function u1.GetVFXChildren(p59, p60, p61, p62) -- Line: 376
    -- upvalues: u1 (copy), resetVFX (copy)
    local v63 = u1.Get(p59);

    if not v63 then
        return {}, false;
    end;

    if not (p62 and p61) then
        return {}, false;
    end;

    v63._vfxChildPool = v63._vfxChildPool or {};
    local v64 = v63._vfxChildPool[p60];

    if v64 and (v64[1] and v64[1].Parent == p62) then
        for _, v in ipairs(v64) do
            resetVFX(v);
        end;

        return v64, true;
    end;

    local v65 = {};

    for _, child in ipairs(p61:GetChildren()) do
        local v66 = child:Clone();
        v66.Parent = p62;
        table.insert(v65, v66);
    end;

    v63._vfxChildPool[p60] = v65;

    return v65, false;
end;

return u1;