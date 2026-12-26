-- ModuleScript: ZombieBreak
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/ZombieBreak

-- Decompiled with Potassium's decompiler.

local v1 = {};
local library = require(game.ReplicatedStorage.library);
local Maid = library.Maid;
local _ = library.EFP;
local u2 = {};
u2.__index = u2;
local Random_new_ret = Random.new();
local TweenService = game:GetService("TweenService");
local RunService = game:GetService("RunService");
local Debris = game:GetService("Debris");
local AssetService = game:GetService("AssetService");
local ContentProvider = game:GetService("ContentProvider");

local function zblog(p3) -- Line: 18
end;

local u4 = { "bounce", "arc" };
local u5 = { "rbxassetid://82367180774446", "rbxassetid://138283977997248" };
local u6 = {
    arc = {
        min = 0.72,
        max = 1.5,
        perStud = 0.04
    },
    orbit = {
        min = 0.9,
        max = 2.3,
        perStud = 0.05
    },
    snap = {
        min = 0.78,
        max = 1.3,
        perStud = 0.035
    },
    bounce = {
        min = 1.1,
        max = 1.4,
        perStud = 0.05
    }
};
local Trail = script:FindFirstChild("Trail");
local u7 = {
    ["Left Leg"] = {
        start = 1,
        duration = 74
    },
    ["Right Leg"] = {
        start = 30,
        duration = 83
    },
    Torso = {
        start = 49,
        duration = 80
    },
    ["Right Arm"] = {
        start = 82,
        duration = 64
    },
    ["Left Arm"] = {
        start = 128,
        duration = 74
    },
    Head = {
        start = 168,
        duration = 83
    }
};
local u8 = {
    ["Left Leg"] = {
        start = 2,
        duration = 64
    },
    ["Right Leg"] = {
        start = 8,
        duration = 70
    },
    Torso = {
        start = 14,
        duration = 76
    },
    ["Right Arm"] = {
        start = 20,
        duration = 82
    },
    ["Left Arm"] = {
        start = 26,
        duration = 88
    },
    Head = {
        start = 32,
        duration = 94
    }
};
local u9 = false;
local u10 = 1;

local function rankForBodyPart(p11) -- Line: 57
    return (p11 == "Left Leg" or p11 == "Right Leg") and 0 or (p11 == "Torso" and 1 or ((p11 == "Left Arm" or p11 == "Right Arm") and 2 or (p11 == "Head" and 3 or 1)));
end;

local function gatherAccessories(p12) -- Line: 76
    local u13 = {};

    local function collect(p14) -- Line: 78
        -- upvalues: u13 (copy)
        for _, child in ipairs(p14:GetChildren()) do
            if child:IsA("Accessory") then
                table.insert(u13, child);
            end;
        end;
    end;

    collect(p12);
    local FakeHead = p12:FindFirstChild("FakeHead");

    if FakeHead then
        collect(FakeHead);
    end;

    return u13;
end;

local function findAccessoryAnchor(p15, p16) -- Line: 91
    local v17 = p15:FindFirstChildWhichIsA("Attachment");

    if v17 then
        for _, child in ipairs(p16:GetChildren()) do
            if child:IsA("BasePart") then
                local v18 = child:FindFirstChild(v17.Name);

                if v18 and v18:IsA("Attachment") then
                    return child;
                end;
            end;
        end;
    end;

    return p16:FindFirstChild("Torso") or p16.PrimaryPart;
end;

local function buildAccessoryModel(p19, p20, p21) -- Line: 106
    -- upvalues: findAccessoryAnchor (copy)
    local Handle = p19:FindFirstChild("Handle");

    if not (Handle and Handle:IsA("BasePart")) then
        return;
    end;

    local v22 = findAccessoryAnchor(Handle, p20);

    if not v22 then
        return;
    end;

    local u23 = Handle:Clone();
    task.delay(13, function() -- Line: 117
        -- upvalues: u23 (copy)
        if u23 and u23.Parent then
            u23:Destroy();
        end;
    end);

    for _, child in ipairs(u23:GetChildren()) do
        if child:IsA("Attachment") or (child:IsA("JointInstance") or (child:IsA("BodyMover") or child:IsA("Constraint"))) then
            child:Destroy();
        end;
    end;

    u23.Name = "AccPiece";
    u23.CFrame = Handle.CFrame;
    u23.Anchored = false;
    u23.CanCollide = false;
    u23.Massless = false;
    local Model = Instance.new("Model");
    Model.Name = "Acc_" .. p19.Name;
    local Part = Instance.new("Part");
    Part.Name = "root";
    Part.Size = Vector3.new(0.2, 0.2, 0.2);
    Part.Transparency = 1;
    Part.CanCollide = false;
    Part.Massless = true;
    Part.CFrame = Handle.CFrame;
    Part.Parent = Model;
    Model.PrimaryPart = Part;
    u23.Parent = Model;
    local Weld = Instance.new("Weld");
    Weld.Name = u23.Name;
    Weld.Part0 = Part;
    Weld.Part1 = u23;
    Weld.C0 = Part.CFrame:ToObjectSpace(u23.CFrame);
    Weld.Parent = Part;
    local Weld2 = Instance.new("Weld");
    Weld2.Name = "RootWeld";
    Weld2.Part0 = v22;
    Weld2.Part1 = Part;
    Weld2.C0 = v22.CFrame:ToObjectSpace(Part.CFrame);
    Weld2.Parent = Model;
    Model:SetAttribute("Accessory", true);
    local Name = v22.Name;
    Model:SetAttribute("AnchorRank", (Name == "Left Leg" or Name == "Right Leg") and 0 or (Name == "Torso" and 1 or ((Name == "Left Arm" or Name == "Right Arm") and 2 or (Name == "Head" and 3 or 1))));
    Model:SetAttribute("AnchorName", v22.Name);
    local ObjectValue = Instance.new("ObjectValue");
    ObjectValue.Name = "SourceHandle";
    ObjectValue.Value = Handle;
    ObjectValue.Parent = Model;
    Model.Parent = p21;

    if Handle:GetAttribute("OrigTransparency") == nil then
        Handle:SetAttribute("OrigTransparency", Handle.Transparency);
    end;

    Handle.Transparency = 1;
end;

local function buildWholePieceModel(p24, p25, p26) -- Line: 176
    if not (p24 and p24:IsA("BasePart")) then
        return;
    end;

    local u27 = p24:Clone();
    task.delay(13, function() -- Line: 180
        -- upvalues: u27 (copy)
        if u27 and u27.Parent then
            u27:Destroy();
        end;
    end);

    for _, child in ipairs(u27:GetChildren()) do
        if child:IsA("Attachment") or (child:IsA("JointInstance") or (child:IsA("BodyMover") or child:IsA("Constraint"))) then
            child:Destroy();
        end;
    end;

    u27.Name = "WholePiece";
    u27.CFrame = p24.CFrame;
    u27.Anchored = false;
    u27.CanCollide = false;
    u27.Massless = false;
    local Model = Instance.new("Model");
    Model.Name = p24.Name;
    local Part = Instance.new("Part");
    Part.Name = "root";
    Part.Size = Vector3.new(0.2, 0.2, 0.2);
    Part.Transparency = 1;
    Part.CanCollide = false;
    Part.Massless = true;
    Part.CFrame = p24.CFrame;
    Part.Parent = Model;
    Model.PrimaryPart = Part;
    u27.Parent = Model;
    local Weld = Instance.new("Weld");
    Weld.Name = u27.Name;
    Weld.Part0 = Part;
    Weld.Part1 = u27;
    Weld.C0 = Part.CFrame:ToObjectSpace(u27.CFrame);
    Weld.Parent = Part;
    local Weld2 = Instance.new("Weld");
    Weld2.Name = "RootWeld";
    Weld2.Part0 = p24;
    Weld2.Part1 = Part;
    Weld2.C0 = p24.CFrame:ToObjectSpace(Part.CFrame);
    Weld2.Parent = Model;
    Model:SetAttribute("WholePiece", true);
    Model.Parent = p26;
    p24.Transparency = 1;
end;

local function attachTrail(u28) -- Line: 230
    -- upvalues: Trail (copy)
    if not Trail then
        return nil;
    end;

    local Att0 = Trail:FindFirstChild("Att0");
    local Att1 = Trail:FindFirstChild("Att1");
    local Trail2 = Trail:FindFirstChild("Trail");

    if not (Att0 and (Att1 and Trail2)) then
        return nil;
    end;

    task.delay(13, function() -- Line: 237
        -- upvalues: u28 (copy)
        if u28 and u28.Parent then
            u28:Destroy();
        end;
    end);
    local v29 = Att0:Clone();
    local v30 = Att1:Clone();
    local v31 = Trail2:Clone();
    v29.Parent = u28;
    v30.Parent = u28;
    v31.Attachment0 = v29;
    v31.Attachment1 = v30;
    v31.Enabled = false;
    v31.Parent = u28;

    return v31, v29, v30;
end;

local function releaseTrail(p32, p33) -- Line: 254
    local trail = p32.trail;
    local trailA0 = p32.trailA0;
    local trailA1 = p32.trailA1;

    if not trail then
        return;
    end;

    p32.trail = nil;
    trail.Enabled = false;
    local PrimaryPart = p33.PrimaryPart;

    if PrimaryPart then
        trailA0.Parent = PrimaryPart;
        trailA1.Parent = PrimaryPart;
        trail.Parent = PrimaryPart;
    end;

    task.spawn(function() -- Line: 265
        -- upvalues: trail (copy), trailA0 (copy), trailA1 (copy)
        local v34 = tick();

        while trail.Parent do
            local v35 = (tick() - v34) / 0.45;

            if v35 >= 1 then
                break;
            end;

            trail.Transparency = NumberSequence.new(v35);
            task.wait();
        end;

        trail:Destroy();
        trailA0:Destroy();
        trailA1:Destroy();
    end);
end;

local function playConnectEffect(p36) -- Line: 280
end;

local u37 = {
    ["Right Leg"] = "Pants",
    ["Left Leg"] = "Pants",
    Torso = "Shirt",
    ["Right Arm"] = "Shirt",
    ["Left Arm"] = "Shirt",
    Head = ""
};

local function RemoveSpaces(p38) -- Line: 293
    return p38:gsub("%s+", "");
end;

local u39 = {};

local function fingerprintAny(p40) -- Line: 298
    -- upvalues: u39 (copy), AssetService (copy)
    if not (p40 and (p40 ~= 0 and p40 ~= "")) then
        return nil;
    end;

    local v41 = tostring(p40);
    local v42 = u39[v41];

    if v42 ~= nil then
        return v42 or nil;
    end;

    local u43;

    if type(p40) == "number" then
        u43 = Content.fromAssetId(p40);
    else
        u43 = Content.fromUri(p40);
    end;

    local success, result = pcall(function() -- Line: 309
        -- upvalues: AssetService (ref), u43 (ref)
        return AssetService:CreateEditableMeshAsync(u43);
    end);

    if not (success and result) then
        u39[v41] = false;

        return nil;
    end;

    local Vertices = result:GetVertices();
    local v44 = nil;
    local v45 = nil;

    for _, v in ipairs(Vertices) do
        local Position = result:GetPosition(v);

        if v44 then
            local math_min_ret = math.min(v44.X, Position.X);
            local math_min_ret2 = math.min(v44.Y, Position.Y);
            local math_min_ret3 = math.min(v44.Z, Position.Z);
            v44 = Vector3.new(math_min_ret, math_min_ret2, math_min_ret3);
            local math_max_ret = math.max(v45.X, Position.X);
            local math_max_ret2 = math.max(v45.Y, Position.Y);
            local math_max_ret3 = math.max(v45.Z, Position.Z);
            v45 = Vector3.new(math_max_ret, math_max_ret2, math_max_ret3);
        else
            v45 = Position;
            v44 = v45;
            local v46 = v45;
            v45 = v44;
            v46 = v44;
        end;
    end;

    result:Destroy();
    local v47 = {
        vCount = #Vertices,
        size = v44 and v45 - v44 or Vector3.new(0, 0, 0)
    };
    u39[v41] = v47;

    return v47;
end;

local function fingerprintsMatch(p48, p49) -- Line: 333
    if not (p48 and p49) then
        return false;
    end;

    if p48.vCount ~= p49.vCount then
        return false;
    end;

    local v50 = p48.size - p49.size;
    local v51;

    if math.abs(v50.X) < 0.001 and math.abs(v50.Y) < 0.001 then
        v51 = math.abs(v50.Z) < 0.001;
    else
        v51 = false;
    end;

    return v51;
end;

local function getCharMeshUri(p52) -- Line: 340
    if not p52 then
        return nil;
    end;

    if p52:IsA("MeshPart") and p52.MeshId ~= "" then
        return p52.MeshId;
    end;

    local v53 = p52:FindFirstChildOfClass("SpecialMesh");

    if v53 and (v53.MeshId and v53.MeshId ~= "") then
        return v53.MeshId;
    end;

    return nil;
end;

local u54 = {};

local function findTemplate(p55, p56) -- Line: 353
    -- upvalues: u37 (copy), u54 (copy), fingerprintAny (copy)
    local Humanoid = p55:FindFirstChild("Humanoid");

    if not (Humanoid and u37[p56]) then
        return nil;
    end;

    local v57 = Humanoid:FindFirstChildOfClass("HumanoidDescription");

    if not v57 then
        return nil;
    end;

    local v58 = v57[p56:gsub("%s+", "")];
    local v59;

    if v58 == 0 then
        v59 = "R6:" .. p56;
    else
        if not v58 then
            return nil;
        end;

        v59 = tostring(v58);
    end;

    local v60 = u54[v59];

    if v60 ~= nil then
        return v60 or nil;
    end;

    if v58 == 0 then
        local R6 = script.Templates:FindFirstChild("R6");
        local v61 = R6 and R6:FindFirstChild(p56);

        if v61 then
            u54[v59] = v61;

            return v61;
        end;

        u54[v59] = false;

        return nil;
    end;

    for _, child in pairs(script.Templates:GetChildren()) do
        for _, child2 in pairs(child:GetChildren()) do
            if child2:GetAttribute("Match") == v58 then
                u54[v59] = child2;

                return child2;
            end;
        end;
    end;

    local v62 = p55:FindFirstChild(p56);
    local v63;

    if v62 then
        if v62:IsA("MeshPart") and v62.MeshId ~= "" then
            v63 = v62.MeshId;
        else
            local v64 = v62:FindFirstChildOfClass("SpecialMesh");

            if v64 and (v64.MeshId and v64.MeshId ~= "") then
                v63 = v64.MeshId;
            else
                v63 = nil;
            end;
        end;
    else
        v63 = nil;
    end;

    local v65 = fingerprintAny(v63);

    if v65 then
        for _, child in pairs(script.Templates:GetChildren()) do
            for _, child2 in pairs(child:GetChildren()) do
                local v66 = child2:GetAttribute("MeshId") or child2:GetAttribute("Match");

                if v66 and v66 ~= v58 then
                    local v67 = fingerprintAny(v66);
                    local v68;

                    if v65 and v67 and v65.vCount == v67.vCount then
                        local v69 = v65.size - v67.size;

                        if math.abs(v69.X) < 0.001 and math.abs(v69.Y) < 0.001 then
                            v68 = math.abs(v69.Z) < 0.001;
                        else
                            v68 = false;
                        end;
                    else
                        v68 = false;
                    end;

                    if v68 then
                        u54[v59] = child2;

                        return child2;
                    end;
                end;
            end;
        end;
    end;

    u54[v59] = false;

    return nil;
end;

local u70 = { "Torso" };
local u71 = {
    Head = 0,
    ["Left Arm"] = -90,
    ["Left Leg"] = -90,
    ["Right Arm"] = 0,
    ["Right Leg"] = 0,
    Torso = 0
};
local u72 = {
    Head = 0,
    ["Left Arm"] = 180,
    ["Left Leg"] = 180,
    ["Right Arm"] = 180,
    ["Right Leg"] = 180,
    Torso = 180
};
local u73 = setmetatable({}, {
    __mode = "k"
});
local u74 = setmetatable({}, {
    __mode = "k"
});

local function clusterLimb(p75, p76) -- Line: 438
    local PrimaryPart = p75.PrimaryPart;

    if not PrimaryPart then
        return;
    end;

    local v77 = {};

    for _, child in ipairs(p75:GetChildren()) do
        if child:IsA("BasePart") and child ~= PrimaryPart then
            v77[#v77 + 1] = child;
        end;
    end;

    if #v77 <= p76 then
        return;
    end;

    local v78 = {};
    local v79 = nil;
    local v80 = nil;

    for _, v in ipairs(v77) do
        local Position = PrimaryPart.CFrame:ToObjectSpace(v.CFrame).Position;
        v78[v] = Position;

        if v79 then
            local math_min_ret = math.min(v79.X, Position.X);
            local math_min_ret2 = math.min(v79.Y, Position.Y);
            local math_min_ret3 = math.min(v79.Z, Position.Z);
            v79 = Vector3.new(math_min_ret, math_min_ret2, math_min_ret3);
            local math_max_ret = math.max(v80.X, Position.X);
            local math_max_ret2 = math.max(v80.Y, Position.Y);
            local math_max_ret3 = math.max(v80.Z, Position.Z);
            v80 = Vector3.new(math_max_ret, math_max_ret2, math_max_ret3);
        else
            v80 = Position;
            v79 = v80;
            local v81 = v80;
            v80 = v79;
            v81 = v79;
        end;
    end;

    local v82 = v80 - v79;
    local v83, v84;

    if v82.X >= v82.Y and v82.X >= v82.Z then
        v83 = function(p85) -- Line: 463
            return p85.X;
        end;

        v84 = 1;
    elseif v82.Z >= v82.X and v82.Z >= v82.Y then
        v83 = function(p86) -- Line: 466
            return p86.Z;
        end;

        v84 = 3;
    else
        v83 = function(p87) -- Line: 469
            return p87.Y;
        end;

        v84 = 2;
    end;

    local v88 = v83(v79);
    local v89 = v83(v80) - v88;
    local math_max_ret = math.max(v89, 0.001);
    local v90 = {};

    for _, v in ipairs(v77) do
        local v91 = (v83(v78[v]) - v88) / math_max_ret * p76;
        local v92 = math.floor(v91) + 1;
        local math_clamp_ret = math.clamp(v92, 1, p76);
        v90[math_clamp_ret] = v90[math_clamp_ret] or {};
        table.insert(v90[math_clamp_ret], v);
    end;

    local v93 = {};

    for _, child in ipairs(PrimaryPart:GetChildren()) do
        if child:IsA("Weld") then
            if child.Part1 and not v93[child.Part1] then
                v93[child.Part1] = child;
            end;

            if child.Part0 and not v93[child.Part0] then
                v93[child.Part0] = child;
            end;
        end;
    end;

    for i, v in pairs(v90) do
        local v94 = v;
        local v95 = nil;
        local v96 = nil;

        for _, v2 in ipairs(v) do
            local v97 = v78[v2];

            if v95 then
                local math_min_ret = math.min(v95.X, v97.X);
                local math_min_ret2 = math.min(v95.Y, v97.Y);
                local math_min_ret3 = math.min(v95.Z, v97.Z);
                v95 = Vector3.new(math_min_ret, math_min_ret2, math_min_ret3);
                local math_max_ret2 = math.max(v96.X, v97.X);
                local math_max_ret3 = math.max(v96.Y, v97.Y);
                local math_max_ret4 = math.max(v96.Z, v97.Z);
                v96 = Vector3.new(math_max_ret2, math_max_ret3, math_max_ret4);
            else
                v96 = v97;
                v95 = v96;
                local v98 = v96;
                v96 = v95;
                v98 = v95;
            end;
        end;

        local v99 = v96 - v95;
        local math_max_ret2 = math.max(v99.X, 0.4);
        local math_max_ret3 = math.max(v99.Y, 0.4);
        local math_max_ret4 = math.max(v99.Z, 0.4);
        local Vector3_new_ret = Vector3.new(math_max_ret2, math_max_ret3, math_max_ret4);
        local Part = Instance.new("Part");
        Part.CollisionGroup = "untouchable";
        Part.Name = "Chunk" .. i;
        Part.Size = Vector3_new_ret;
        Part.Color = Color3.fromRGB(math.random(108, 138), math.random(20, 34), math.random(20, 34));
        Part.Material = v94[1].Material;
        Part.CFrame = PrimaryPart.CFrame * CFrame.new((v95 + v96) / 2);
        local Weld = Instance.new("Weld");
        Weld.Name = Part.Name;
        Weld.Part0 = PrimaryPart;
        Weld.Part1 = Part;
        Weld.C0 = PrimaryPart.CFrame:ToObjectSpace(Part.CFrame);
        Weld.Parent = PrimaryPart;

        for _, v2 in ipairs(v94) do
            local v100 = v93[v2];
            local v101;

            if v100 and v100.Parent == PrimaryPart then
                v100:Destroy();
                v101 = v2;
            else
                v101 = v2;

                for _, child in ipairs(PrimaryPart:GetChildren()) do
                    if child:IsA("Weld") and (child.Part1 == v101 or child.Part0 == v101) then
                        child:Destroy();
                        break;
                    end;
                end;
            end;

            v101.Massless = true;
            local Weld2 = Instance.new("Weld");
            Weld2.Part0 = Part;
            Weld2.Part1 = v101;
            Weld2.C0 = Part.CFrame:ToObjectSpace(v101.CFrame);
            Weld2.Parent = Part;
            v101.Parent = Part;
        end;

        local Part2 = Instance.new("Part");
        Part2.Name = "Bone";
        Part2.Material = Enum.Material.SmoothPlastic;
        Part2.Color = Color3.fromRGB(232, 226, 208);
        Part2.CanCollide = false;
        Part2.Massless = true;
        task.delay(13, function() -- Line: 548
            -- upvalues: Part2 (copy)
            if Part2 and Part2.Parent then
                Part2:Destroy();
            end;
        end);

        if v84 == 1 then
            local math_max_ret5 = math.max(Vector3_new_ret.X * 1.5, 0.8);
            Part2.Size = Vector3.new(math_max_ret5, 0.22, 0.22);
        elseif v84 == 3 then
            local math_max_ret5 = math.max(Vector3_new_ret.Z * 1.5, 0.8);
            Part2.Size = Vector3.new(0.22, 0.22, math_max_ret5);
        else
            local math_max_ret5 = math.max(Vector3_new_ret.Y * 1.5, 0.8);
            Part2.Size = Vector3.new(0.22, math_max_ret5, 0.22);
        end;

        Part2.CFrame = Part.CFrame;
        local Weld2 = Instance.new("Weld");
        Weld2.Part0 = Part;
        Weld2.Part1 = Part2;
        Weld2.C0 = Part.CFrame:ToObjectSpace(Part2.CFrame);
        Weld2.Parent = Part2;
        Part2.Parent = Part;
        task.delay(13, function() -- Line: 567
            -- upvalues: Part (copy)
            if Part and Part.Parent then
                Part:Destroy();
            end;
        end);
        Part.Parent = p75;
    end;
end;

local function buildHeadPiece(p102, p103, p104) -- Line: 576
    if not (p102 and p102:IsA("BasePart")) then
        return;
    end;

    local u105 = p102:Clone();
    task.delay(13, function() -- Line: 579
        -- upvalues: u105 (copy)
        if u105 and u105.Parent then
            u105:Destroy();
        end;
    end);

    for _, child in ipairs(u105:GetChildren()) do
        if child:IsA("Attachment") or (child:IsA("JointInstance") or (child:IsA("Decal") or (child:IsA("BodyMover") or child:IsA("Constraint")))) then
            child:Destroy();
        end;
    end;

    u105.Name = "Head";
    u105.CFrame = p102.CFrame;
    u105.Anchored = false;
    u105.CanCollide = false;
    u105.Massless = false;
    local Model = Instance.new("Model");
    Model.Name = p102.Name;
    local Humanoid = Instance.new("Humanoid");
    Humanoid.DisplayName = "";
    Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;
    Humanoid.NameDisplayDistance = 0;
    Humanoid.HealthDisplayDistance = 0;
    local v106 = p102.Parent and p102.Parent:FindFirstChildOfClass("Humanoid");

    if v106 then
        Humanoid.RigType = v106.RigType;
    end;

    Humanoid.Parent = Model;
    local Part = Instance.new("Part");
    Part.Name = "root";
    Part.Size = Vector3.new(0.2, 0.2, 0.2);
    Part.Transparency = 1;
    Part.CanCollide = false;
    Part.Massless = true;
    Part.CFrame = p102.CFrame;
    Part.Parent = Model;
    Model.PrimaryPart = Part;
    u105.Parent = Model;
    local Weld = Instance.new("Weld");
    Weld.Name = u105.Name;
    Weld.Part0 = Part;
    Weld.Part1 = u105;
    Weld.C0 = Part.CFrame:ToObjectSpace(u105.CFrame);
    Weld.Parent = Part;
    local Weld2 = Instance.new("Weld");
    Weld2.Name = "RootWeld";
    Weld2.Part0 = p102;
    Weld2.Part1 = Part;
    Weld2.C0 = p102.CFrame:ToObjectSpace(Part.CFrame);
    Weld2.Parent = Model;
    Model:SetAttribute("WholePiece", true);
    Model.Parent = p104;
    p102.Transparency = 1;
end;

local Color3_fromRGB_ret = Color3.fromRGB(10, 9, 8);

local function getBurnSmoke() -- Line: 643
    local Emotes = game:GetService("ReplicatedStorage"):FindFirstChild("Emotes");

    if Emotes then
        Emotes = Emotes:FindFirstChild("BurnSmoke2");
    end;

    return Emotes;
end;

local function charPieces(p107) -- Line: 648
    -- upvalues: Color3_fromRGB_ret (copy)
    for _, descendant in ipairs(p107:GetDescendants()) do
        if descendant:IsA("BasePart") then
            descendant.Color = Color3_fromRGB_ret;
        elseif descendant:IsA("SpecialMesh") then
            descendant.TextureId = "";
        elseif descendant:IsA("Decal") or descendant:IsA("Texture") then
            descendant.Color3 = Color3_fromRGB_ret;
        end;
    end;
end;

local function applyBurnToTemp(p108) -- Line: 663
    -- upvalues: Color3_fromRGB_ret (copy), Random_new_ret (copy)
    local Temp = p108:FindFirstChild("Temp");

    if not Temp then
        return;
    end;

    if Temp:GetAttribute("Burned") then
        return;
    end;

    Temp:SetAttribute("Burned", true);
    local v109 = {};

    for _, descendant in ipairs(Temp:GetDescendants()) do
        if descendant:IsA("BasePart") then
            descendant.Color = Color3_fromRGB_ret;

            if descendant.Transparency < 1 then
                v109[#v109 + 1] = descendant;
            end;
        elseif descendant:IsA("SpecialMesh") then
            descendant.TextureId = "";
        elseif descendant:IsA("Decal") or descendant:IsA("Texture") then
            descendant.Color3 = Color3_fromRGB_ret;
        end;
    end;

    local Emotes = game:GetService("ReplicatedStorage"):FindFirstChild("Emotes");

    if Emotes then
        Emotes = Emotes:FindFirstChild("BurnSmoke2");
    end;

    if Emotes then
        local v110 = {};

        for _, child in ipairs(Temp:GetChildren()) do
            local v111 = {};

            for _, descendant in ipairs(child:GetDescendants()) do
                if descendant:IsA("BasePart") and descendant.Transparency < 1 then
                    v111[#v111 + 1] = descendant;
                end;
            end;

            if #v111 > 0 then
                v110[#v110 + 1] = v111;
            end;
        end;

        for i = #v110, 2, -1 do
            local v112 = Random_new_ret:NextInteger(1, i);
            local v113 = v110[i];
            v110[i] = v110[v112];
            v110[v112] = v113;
            local _ = i;
        end;

        for i = 1, math.min(6, #v110) do
            local v114 = v110[i];
            local v115 = Emotes:Clone();
            v115.Rate = Random_new_ret:NextInteger(15, 35);
            local v116 = Random_new_ret:NextNumber(0.65, 2.5);
            local v117 = Random_new_ret:NextNumber(0.65, 2.5);
            v115.Lifetime = NumberRange.new(math.min(v116, v117), (math.max(v116, v117)));

            if Random_new_ret:NextInteger(1, 2) == 2 then
                local v118 = Random_new_ret:NextInteger(3, 20);
                v115.SpreadAngle = Vector2.new(-v118, v118);
            end;

            v115.Parent = v114[Random_new_ret:NextInteger(1, #v114)];
            local _ = i;
        end;
    end;
end;

local function buildOneLimbVoxels(p119, p120, p121, p122) -- Line: 719
    -- upvalues: findTemplate (copy), u37 (copy), u70 (copy), clusterLimb (copy), u71 (copy), u72 (copy), buildHeadPiece (copy), buildWholePieceModel (copy)
    if p120:GetAttribute("ZBOrigGroup") == nil then
        p120:SetAttribute("ZBOrigGroup", p120.CollisionGroup);
        p120:SetAttribute("ZBOrigCollide", p120.CanCollide);
    end;

    p120.CanCollide = true;
    p120.CollisionGroup = "untouchable";
    local v123;

    if p120.Name == "Head" then
        v123 = false;
    else
        v123 = findTemplate(p119, p120.Name);
    end;

    if not v123 then
        if p120.Name == "Head" then
            buildHeadPiece(p120, p119, p121);

            return;
        end;

        buildWholePieceModel(p120, p119, p121);

        return;
    end;

    local u124 = v123:Clone();
    task.delay(13, function() -- Line: 729
        -- upvalues: u124 (copy)
        if u124 and u124.Parent then
            u124:Destroy();
        end;
    end);
    local v125 = u37[p120.Name] and p119:FindFirstChild(u37[p120.Name]);
    u124.PrimaryPart.Transparency = 1;

    for _, child in pairs(u124:GetChildren()) do
        if child ~= u124.PrimaryPart then
            if v123.Name == "Head" then
                child.Material = Enum.Material.SmoothPlastic;
            else
                child.Material = Enum.Material.RoofShingles;
            end;

            local v126 = child:FindFirstChildOfClass("Decal");
            local v127 = table.find(u70, p120.Name) and v126 and p119:FindFirstChildOfClass("Pants");

            if v127 then
                local Decal = Instance.new("Decal");
                Decal.Texture = v127.PantsTemplate;
                Decal.ZIndex = 1;
                Decal.Parent = child;
            end;

            if v126 and v125 then
                v126.Texture = v125:IsA("Shirt") and v125.ShirtTemplate or v125.PantsTemplate;
            elseif v126 then
                v126.Texture = "";
            end;

            if v126 then
                v126.ZIndex = 2;
            end;

            child.Color = p120.Color;
        end;
    end;

    clusterLimb(u124, 3);
    local Weld = Instance.new("Weld");
    Weld.Part0 = u124.PrimaryPart;
    Weld.Part1 = p120;
    Weld.C0 = CFrame.Angles(0, math.rad(v123.Parent and v123.Parent.Name == "Robloxian" and (u72[u124.Name] or 0) or (v123.Parent and v123.Parent.Name == "R6" and (u71[u124.Name] or 0) or 0)), 0);
    Weld.Parent = u124;
    u124.Parent = p121;

    if p122 then
        table.insert(p122, u124);
    end;

    p120.Transparency = 1;
end;

local function burstOneLimb(p128, p129, p130, p131) -- Line: 788
    -- upvalues: Random_new_ret (copy)
    local PrimaryPart = p128.PrimaryPart;

    if not PrimaryPart then
        return;
    end;

    for _, descendant in ipairs(p128:GetDescendants()) do
        if descendant:IsA("BasePart") then
            descendant.CastShadow = false;
        end;
    end;

    for _, child in pairs(PrimaryPart:GetChildren()) do
        if child:IsA("Weld") then
            child.Enabled = false;
        end;
    end;

    for _, child in pairs(p128:GetChildren()) do
        if child:IsA("BasePart") and child ~= p128.PrimaryPart then
            child.CanCollide = true;
            child.CollisionGroup = "untouchable";
            child:SetAttribute("Offset", child.CFrame:ToObjectSpace(PrimaryPart.CFrame));
            local v132 = child.Position - p130;
            local Vector3_new_ret = Vector3.new(v132.X, 0, v132.Z);

            if Vector3_new_ret.Magnitude < 0.1 then
                local v133 = Random_new_ret:NextNumber(-1, 1);
                Vector3_new_ret = Vector3.new(v133, 0, Random_new_ret:NextNumber(-1, 1));
            end;

            local v134 = Vector3_new_ret.Unit * Random_new_ret:NextNumber(15, 25);
            local v135 = Random_new_ret:NextNumber(35, 55);
            local v136 = v134 + Vector3.new(0, v135, 0);
            child.AssemblyLinearVelocity = child.AssemblyLinearVelocity + (p129 + v136);
        end;
    end;
end;

local function Transform(p137) -- Line: 830
    -- upvalues: u73 (copy), u7 (copy), findTemplate (copy), u37 (copy), u70 (copy), clusterLimb (copy), u71 (copy), u72 (copy), charPieces (copy), buildHeadPiece (copy), buildWholePieceModel (copy), gatherAccessories (copy), buildAccessoryModel (copy), applyBurnToTemp (copy)
    local Char = p137.Char;

    if u73[Char] or not p137.Break then
        if not p137.Break then
            local Temp = Char:FindFirstChild("Temp");

            if Temp then
                Temp:Destroy();
            end;

            for _, child in pairs(Char:GetChildren()) do
                if child:IsA("BasePart") and (child ~= Char.PrimaryPart and child.Transparency ~= 1) then
                    child.Transparency = 0;
                end;

                if child:IsA("BasePart") and child:GetAttribute("ZBOrigGroup") ~= nil then
                    child.Transparency = 0;

                    if Char ~= game.Players.LocalPlayer.Character then
                        child.LocalTransparencyModifier = 0;
                    end;

                    child.CollisionGroup = child:GetAttribute("ZBOrigGroup");
                    child.CanCollide = child:GetAttribute("ZBOrigCollide");
                    child:SetAttribute("ZBOrigGroup", nil);
                    child:SetAttribute("ZBOrigCollide", nil);
                end;
            end;

            for _, v in ipairs((gatherAccessories(Char))) do
                local Handle = v:FindFirstChild("Handle");

                if Handle and Handle:GetAttribute("OrigTransparency") ~= nil then
                    Handle.Transparency = Handle:GetAttribute("OrigTransparency");
                    Handle:SetAttribute("OrigTransparency", nil);
                end;

                if Handle and Char ~= game.Players.LocalPlayer.Character then
                    Handle.LocalTransparencyModifier = 0;
                end;
            end;

            u73[Char] = nil;
        end;
    else
        u73[Char] = true;
        local Folder = Instance.new("Folder");
        Folder.Name = "Temp";
        Folder.Parent = Char;
        local v138 = {};

        for _, child in pairs(Char:GetChildren()) do
            if child:IsA("BasePart") and (child ~= Char.PrimaryPart and (u7[child.Name] or child.Transparency < 1)) then
                if child:GetAttribute("ZBOrigGroup") == nil then
                    child:SetAttribute("ZBOrigGroup", child.CollisionGroup);
                    child:SetAttribute("ZBOrigCollide", child.CanCollide);
                end;

                child.CanCollide = true;
                child.CollisionGroup = "untouchable";
                local v139;

                if child.Name == "Head" then
                    v139 = false;
                else
                    v139 = findTemplate(Char, child.Name);
                end;

                if v139 then
                    local u140 = v139:Clone();
                    task.delay(13, function() -- Line: 865
                        -- upvalues: u140 (copy)
                        if u140 and u140.Parent then
                            u140:Destroy();
                        end;
                    end);
                    local v141 = u37[child.Name] and Char:FindFirstChild(u37[child.Name]);
                    u140.PrimaryPart.Transparency = 1;
                    local v142 = child;

                    for _, child2 in pairs(u140:GetChildren()) do
                        if child2 ~= u140.PrimaryPart then
                            if v139.Name == "Head" then
                                child2.Material = Enum.Material.SmoothPlastic;
                            else
                                child2.Material = Enum.Material.RoofShingles;
                            end;

                            local v143 = child2:FindFirstChildOfClass("Decal");
                            local v144 = table.find(u70, v142.Name) and v143 and Char:FindFirstChildOfClass("Pants");

                            if v144 then
                                local Decal = Instance.new("Decal");
                                Decal.Texture = v144.PantsTemplate;
                                Decal.ZIndex = 1;
                                Decal.Parent = child2;
                            end;

                            if v143 and v141 then
                                v143.Texture = v141:IsA("Shirt") and v141.ShirtTemplate or v141.PantsTemplate;
                            elseif v143 then
                                v143.Texture = "";
                            end;

                            if v143 then
                                v143.ZIndex = 2;
                            end;

                            child2.Color = v142.Color;
                        end;
                    end;

                    clusterLimb(u140, 3);
                    local Weld = Instance.new("Weld");
                    Weld.Part0 = u140.PrimaryPart;
                    Weld.Part1 = v142;
                    Weld.C0 = CFrame.Angles(0, math.rad(v139.Parent and v139.Parent.Name == "Robloxian" and (u72[u140.Name] or 0) or (v139.Parent and v139.Parent.Name == "R6" and (u71[u140.Name] or 0) or 0)), 0);
                    Weld.Parent = u140;
                    u140.Parent = Folder;
                    table.insert(v138, u140);
                    v142.Transparency = 1;

                    if Char:GetAttribute("Burnt") then
                        charPieces(Folder);
                    end;

                    task.wait();

                    if not Folder.Parent then
                        return;
                    end;
                elseif child.Name == "Head" then
                    buildHeadPiece(child, Char, Folder);
                else
                    buildWholePieceModel(child, Char, Folder);
                end;
            end;
        end;

        for _, v in ipairs((gatherAccessories(Char))) do
            buildAccessoryModel(v, Char, Folder);
        end;

        if Char:GetAttribute("Burnt") then
            if Folder:GetAttribute("Burned") then
                charPieces(Folder);
            end;

            applyBurnToTemp(Char);
        end;
    end;
end;

local function Materialize(p145) -- Line: 995
    -- upvalues: Debris (copy), Random_new_ret (copy), RunService (copy), u4 (copy), u6 (copy), u9 (ref), attachTrail (copy), u8 (copy), u7 (copy), u10 (ref), u73 (copy), u5 (copy), TweenService (copy), Transform (copy)
    local Char = p145.Char;
    local Temp = Char:FindFirstChild("Temp");

    if not Temp then
        return;
    end;

    if p145.Bool then
        math.random(5, 8);
        local _ = p145.Velocity or Vector3.new(0, 0, 0);
        local v146 = Char.PrimaryPart and (Char.PrimaryPart.Position or Vector3.new(0, 0, 0)) or Vector3.new(0, 0, 0);
        local impacts = workspace:FindFirstChild("impacts");

        if impacts then
            impacts = impacts:FindFirstChild("impacts");
        end;

        if impacts then
            impacts = impacts:FindFirstChild("3");
        end;

        local v147 = {};
        local Map = workspace:FindFirstChild("Map");

        if Map then
            v147[#v147 + 1] = Map;
        end;

        local Built = workspace:FindFirstChild("Built");

        if Built then
            v147[#v147 + 1] = Built;
        end;

        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
        RaycastParams_new_ret.FilterDescendantsInstances = v147;
        RaycastParams_new_ret.IgnoreWater = true;
        local PrimaryPart = Char.PrimaryPart;
        local HitCharge = script:FindFirstChild("HitCharge");

        if PrimaryPart and HitCharge then
            local v148 = HitCharge:Clone();
            local v149 = PrimaryPart.CFrame * CFrame.new(0, -1, 0);

            if v148:IsA("Model") then
                if v148.PrimaryPart then
                    v148:PivotTo(v149);
                end;

                v148.Parent = workspace.Thrown;
            end;

            local v150 = 2;

            for _, descendant in ipairs(v148:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    descendant:Emit(descendant:GetAttribute("EmitCount") or 40);

                    if v150 < descendant.Lifetime.Max then
                        v150 = descendant.Lifetime.Max;
                    end;
                end;
            end;

            Debris:AddItem(v148, v150 + 0.5);
        end;

        for _, child in pairs(Temp:GetChildren()) do
            local PrimaryPart2 = child.PrimaryPart;
            local v151 = child;

            for _, descendant in ipairs(child:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    descendant.CastShadow = false;
                end;
            end;

            for _, child2 in pairs(PrimaryPart2:GetChildren()) do
                if child2:IsA("Weld") then
                    child2.Enabled = false;
                end;
            end;

            if Char == game.Players.LocalPlayer.Character then
                shared.repfire({
                    Effect = "Camshake",
                    Intensity = 5.5
                });
            end;

            for _, child2 in pairs(v151:GetChildren()) do
                if child2:IsA("BasePart") and child2 ~= v151.PrimaryPart then
                    child2.CanCollide = true;
                    child2.CollisionGroup = "untouchable";
                    child2:SetAttribute("Offset", child2.CFrame:ToObjectSpace(PrimaryPart2.CFrame));
                    local v152 = child2.Position - v146;
                    local Vector3_new_ret = Vector3.new(v152.X, 0, v152.Z);

                    if Vector3_new_ret.Magnitude < 0.1 then
                        local v153 = Random_new_ret:NextNumber(-1, 1);
                        Vector3_new_ret = Vector3.new(v153, 0, Random_new_ret:NextNumber(-1, 1));
                    end;

                    local v154 = Vector3_new_ret.Unit * Random_new_ret:NextNumber(15, 25);
                    local v155 = Random_new_ret:NextNumber(35, 55);
                    local v156 = v154 + Vector3.new(0, v155, 0);
                    child2.AssemblyLinearVelocity = child2.AssemblyLinearVelocity + v156;
                    local AssemblyAngularVelocity = child2.AssemblyAngularVelocity;
                    local v157 = Random_new_ret:NextNumber(-1, 1);
                    local v158 = Random_new_ret:NextNumber(-1, 1);
                    child2.AssemblyAngularVelocity = AssemblyAngularVelocity + Vector3.new(v157, v158, Random_new_ret:NextNumber(-1, 1)) * Random_new_ret:NextNumber(10, 25);
                    task.delay(0.05, function() -- Line: 1082
                        -- upvalues: child2 (copy), RaycastParams_new_ret (copy)
                        if not child2.Parent then
                            return;
                        end;

                        local v159 = tick();

                        repeat
                            task.wait();
                        until tick() - v159 > 5 or (not child2.Parent or workspace:Raycast(child2.Position, Vector3.new(0, -2, 0), RaycastParams_new_ret) ~= nil);

                        if tick() - v159 > 5 or not child2.Parent then
                            return;
                        end;

                        child2.AssemblyLinearVelocity = Vector3.new();
                        child2.AssemblyAngularVelocity = Vector3.new();

                        if shared.sfx then
                            local v160 = { "rbxassetid://133407465637225", "rbxassetid://117409168259538" };

                            for _, v in pairs({ "rbxassetid://11714811219", "rbxassetid://11714811286", "rbxassetid://11714811320" }) do
                                if math.random(1, 2) == 2 then
                                    table.insert(v160, v);
                                end;
                            end;

                            shared.sfx({
                                Volume = 0.2,
                                SoundId = v160[math.random(1, #v160)],
                                Parent = child2
                            }):Play();
                        end;
                    end);

                    if impacts then
                        local v161 = impacts:Clone();
                        Debris:AddItem(v161, 2);
                        v161.Position = Vector3.new(0, 0, 0);
                        v161.Parent = child2;
                        warn(v161);

                        for _, descendant in ipairs(v161:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                descendant.Enabled = false;
                                local v162 = 3 * Random_new_ret:NextNumber(0, 1.6);
                                local math_floor_ret = math.floor(v162);

                                if math_floor_ret > 0 then
                                    descendant:Emit(math_floor_ret);
                                end;
                            end;
                        end;
                    end;
                end;
            end;
        end;

        if Char.PrimaryPart then
            local PrimaryPart2 = Char.PrimaryPart;
            task.spawn(function() -- Line: 1162
                -- upvalues: Temp (copy), Char (copy), PrimaryPart2 (copy), RunService (ref)
                local RaycastParams_new_ret2 = RaycastParams.new();
                RaycastParams_new_ret2.FilterType = Enum.RaycastFilterType.Include;
                RaycastParams_new_ret2.FilterDescendantsInstances = { workspace.Map, workspace.Built };
                RaycastParams_new_ret2.IgnoreWater = true;
                local v163 = {};

                for _, child in pairs(Temp:GetChildren()) do
                    local v164 = child;

                    for _, child2 in pairs(child:GetChildren()) do
                        if child2:IsA("BasePart") and child2 ~= v164.PrimaryPart then
                            local v165 = {
                                gain = 0.75 + math.random() * 0.35
                            };
                            local v166 = math.random() * 2 - 1;
                            local v167 = (math.random() * 2 - 1) * 0.3;
                            local v168 = math.random() * 2 - 1;
                            v165.drift = Vector3.new(v166, v167, v168);
                            v165.wobble = math.random() * 3.141592653589793 * 2;
                            v165.radius = child2.Size.Magnitude * 0.5;
                            v163[child2] = v165;
                        end;
                    end;
                end;

                local v169 = 0.06 * (Char:FindFirstChild("extrazombievelocity") ~= nil and 1.5 or 1);
                local v170 = tick();
                local Position = PrimaryPart2.Position;
                local v171 = tick();
                local Random_new_ret2 = Random.new();
                local v172 = Char:FindFirstChild("extrazombievelocity") and Random.new():NextNumber(3.5, 5) or 1;
                local v173 = Char:FindFirstChild("extrazombievelocityup") and 1.35 or 1;
                local v174 = v172 * 1.15;
                local v175 = false;
                local v176 = 0;

                for i, _ in pairs(v163) do
                    if i.Parent and not i.Anchored then
                        local v177;

                        if v174 == 1 then
                            v177 = Random_new_ret2:NextNumber(1.1, 1.6);
                        else
                            v177 = Random_new_ret2:NextNumber(1.865, 2.5);
                        end;

                        local v178 = Random_new_ret2:NextNumber(-1, 1);
                        local v179 = Random_new_ret2:NextNumber(0, 0.6) * v177 * v173;
                        local v180 = Vector3.new(v178, v179, Random_new_ret2:NextNumber(-1, 1)) * (8 + Random_new_ret2:NextNumber(0, 10)) * v174;
                        i.AssemblyLinearVelocity = i.AssemblyLinearVelocity + v180;
                    end;
                end;

                local extrazombievelocity = Char:FindFirstChild("extrazombievelocity");

                if extrazombievelocity and extrazombievelocity:GetAttribute("cantrack") then
                    extrazombievelocity:Destroy();
                end;

                while tick() - v170 < 3 and (Temp.Parent and (Char.Parent and PrimaryPart2.Parent)) do
                    RunService.Heartbeat:Wait();

                    if Char:FindFirstChild("zombiebypass") then
                        break;
                    end;

                    local Position2 = PrimaryPart2.Position;
                    local v181 = tick();
                    local math_max_ret = math.max(v181 - v171, 0.004166666666666667);
                    local v182 = Position2 - Position;
                    local v183 = v182.Magnitude / math_max_ret;

                    if not v175 then
                        if v183 >= 80 and v182.Magnitude < 50 then
                            v176 = v176 + math_max_ret;

                            if v169 <= v176 then
                                v175 = true;
                            end;
                        else
                            v176 = 0;
                        end;

                        if not v175 and tick() - v170 > 0.5 then
                            return;
                        end;
                    end;

                    if v175 then
                        local Magnitude = v182.Magnitude;

                        if Magnitude > 0.0001 and Magnitude < 50 then
                            local v184 = tick() - v170;

                            for _, child in pairs(Temp:GetChildren()) do
                                local PrimaryPart3 = child.PrimaryPart;

                                for _, child2 in pairs(child:GetChildren()) do
                                    if child2:IsA("BasePart") and (child2 ~= PrimaryPart3 and not child2.Anchored) then
                                        local v185 = v163[child2];
                                        local v186;

                                        if v185 then
                                            local v187 = v185.drift * math.sin(v184 * 6 + v185.wobble) * Magnitude * 0.15;
                                            v186 = child2.Position + v182 * v185.gain + v187;
                                        else
                                            v186 = child2.Position + v182;
                                        end;

                                        local v188 = v186 - child2.Position;
                                        local Magnitude2 = v188.Magnitude;
                                        local v189 = v185 and v185.radius or child2.Size.Magnitude * 0.5;

                                        if Magnitude2 > 0.0001 then
                                            local v190 = workspace:Raycast(child2.Position, v188 / Magnitude2 * (Magnitude2 + v189), RaycastParams_new_ret2);

                                            if v190 then
                                                v186 = v190.Position + v190.Normal * v189;
                                            end;
                                        end;

                                        child2.CFrame = CFrame.new(v186) * child2.CFrame.Rotation;
                                    end;
                                end;
                            end;
                        end;
                    end;

                    Position = Position2;
                    v171 = v181;
                end;
            end);
        end;
    else
        local v191 = u4[math.random(#u4)];
        local v192 = u6[v191] or u6.arc;
        local v193 = math.random() < 0.5 and 1 or -1;
        local u194 = {};
        local u195 = {};

        for _, child in pairs(Temp:GetChildren()) do
            local PrimaryPart = child.PrimaryPart;
            local v196 = child:GetAttribute("Accessory") == true;
            local v197 = child:GetAttribute("WholePiece") == true;
            local v198 = child:GetAttribute("AnchorRank") or 1;
            local v199 = v196 and -1 or ((child.Name == "Left Leg" or child.Name == "Right Leg") and 0 or (child.Name == "Torso" and 1 or (child.Name == "Head" and 3 or 2)));
            local v200 = child;
            local v201 = 0;

            for _, child2 in pairs(child:GetChildren()) do
                if child2:IsA("BasePart") and child2 ~= v200.PrimaryPart then
                    local v202 = PrimaryPart:FindFirstChild(child2.Name);

                    if v202 then
                        local CFrame2 = child2.CFrame;
                        local v203 = (PrimaryPart.CFrame * child2:GetAttribute("Offset"):Inverse()).Position - CFrame2.Position;
                        local Magnitude = v203.Magnitude;
                        local v204 = Magnitude > 0.001 and (v203.Unit or Vector3.new(0, 1, 0)) or Vector3.new(0, 1, 0);
                        local Unit = v204:Cross(math.abs(v204.Y) < 0.95 and Vector3.new(0, 1, 0) or Vector3.new(1, 0, 0)).Unit;
                        local Unit2 = Unit:Cross(v204).Unit;
                        local Magnitude2 = Vector3.new(v203.X, 0, v203.Z).Magnitude;
                        local math_clamp_ret = math.clamp(Magnitude / 8, 0.4, 1);
                        local v205 = {
                            Weld = v202,
                            rank = v199,
                            isAcc = v196,
                            accRank = v198,
                            sortY = child2.Position.Y,
                            Root = PrimaryPart,
                            Limb = v200,
                            style = u9 and "vortex" or ((v196 or v197) and "arc" or u4[math.random(#u4)]),
                            duration = math.clamp(Magnitude * v192.perStud, v192.min, v192.max) * (0.85 + math.random() * 0.15),
                            side = Unit,
                            up = Unit2,
                            arcHeight = u9 and 0 or (0.45 + math.random()) * math.max(Magnitude * 0.35, 2.5),
                            arcSideAmt = u9 and 0 or (math.random() * 2 - 1) * math.max(Magnitude * 0.3, 2),
                            orbitRadius = 5 + math.random() * 4,
                            orbitRevs = 1 + math.random(),
                            orbitPhase = math.random() * 3.141592653589793 * 2,
                            orbitDir = math.random() < 0.5 and 1 or -1
                        };
                        local v206, v207, v208, v209;

                        if u9 then
                            local v210 = math.random() * 2 - 1;
                            local v211 = 2.2 + math.random();
                            local v212 = math.random() * 2 - 1;
                            v206 = Vector3.new(v210, v211, v212).Unit;

                            if not v206 then
                                v207 = math.random() * 2 - 1;
                                v208 = math.random() * 2 - 1;
                                v209 = math.random() * 2 - 1;
                                v206 = Vector3.new(v207, v208, v209).Unit;
                            end;
                        else
                            v207 = math.random() * 2 - 1;
                            v208 = math.random() * 2 - 1;
                            v209 = math.random() * 2 - 1;
                            v206 = Vector3.new(v207, v208, v209).Unit;
                        end;

                        v205.spinAxis = v206;
                        v205.spinAmt = u9 and (math.random() < 0.5 and 1 or -1) * 3.141592653589793 * (0.35 + math.random() * 0.9) or (math.random() * 2 - 1) * 3.141592653589793 * (v191 == "bounce" and 7 or (v191 == "orbit" and 0 or 3));
                        v205.vortexDir = v193;
                        v205.vortexOmega = (0.3 + math.random() * 0.15) * 3.141592653589793 * 2;
                        v205.vortexRadius = math.clamp(Magnitude2 * 0.55, 4.5, 8) + math.random() * 1.5;
                        v205.vortexFlare = 0.08 + math.random() * 0.06;
                        v205.hoverLift = (1.2 + math.random() * 1.2) * math_clamp_ret;
                        v205.gatherEnd = 0.24 + math.random() * 0.12;
                        v205.peelStart = 0.66 + math.random() * 0.14;
                        v205.gatherBias = 0.75 + math.random() * 0.65;
                        v205.peelBias = 0.75 + math.random() * 0.65;
                        v205.baseAng = Magnitude2 >= 0.5 and math.atan2(-v203.Z, -v203.X) or math.random() * 3.141592653589793 * 2;
                        v205.bobAmp = (0.25 + math.random() * 0.35) * math_clamp_ret;
                        v205.bobSpeed = 1.5 + math.random() * 1.5;
                        v205.bobPhase = math.random() * 3.141592653589793 * 2;
                        v205.bounceCount = math.random(3, 5);
                        v205.bounceHeight = 2 + math.random() * 3;
                        u194[child2] = v205;
                        local v213, v214, v215 = attachTrail(child2);
                        u194[child2].trail = v213;
                        u194[child2].trailA0 = v214;
                        u194[child2].trailA1 = v215;
                        v201 = v201 + 1;
                    end;
                end;
            end;

            u195[v200] = v201;
        end;

        local v216 = 0;
        local v217 = 0;

        for _, v in pairs(u194) do
            v216 = v216 + v.duration;
            v217 = v217 + 1;
        end;

        if v217 <= 0 or not (v216 / v217) then
            local _ = v192.max;
        end;

        local v218 = {};

        for _, v in pairs(u194) do
            if not v.isAcc then
                local Name = v.Limb.Name;
                local v219 = v218[Name];

                if not v219 then
                    v219 = {
                        minY = v.sortY,
                        maxY = v.sortY,
                        parts = {}
                    };
                    v218[Name] = v219;
                end;

                if v.sortY < v219.minY then
                    v219.minY = v.sortY;
                end;

                if v.sortY > v219.maxY then
                    v219.maxY = v.sortY;
                end;

                table.insert(v219.parts, v);
            end;
        end;

        for i, v in pairs(v218) do
            local v220 = u9 and u8[i] or u7[i];

            if v220 then
                local v221 = v220.start / 60;
                local v222 = v220.duration / 60;
                local v223 = v222 * 0.4;

                if u9 then
                    v223 = math.min(v223, 0.3);
                end;

                local v224 = v.maxY - v.minY;
                local v225 = v;

                for _, v2 in ipairs(v.parts) do
                    local v226 = v224 > 0.001 and ((v2.sortY - v225.minY) / v224 or 0) or 0;
                    v2.Time = v221 + v226 * v223;
                    v2.duration = math.max(v222 - v226 * v223, 0.05);

                    if u9 then
                        local v227 = math.random() * 0.08;
                        local v228 = math.random() * 0.12;
                        v2.Time = v2.Time + v227;
                        v2.duration = math.max(v222 - v226 * v223 - v227 - v228, 0.65);
                        v2.gatherEnd = math.max(v2.gatherEnd - v220.start / 400, 0.16);
                    end;
                end;
            else
                for _, v2 in ipairs(v.parts) do
                    v2.Time = 0;
                end;
            end;
        end;

        for _, v in pairs(u194) do
            if v.isAcc then
                local Attribute = v.Limb:GetAttribute("AnchorName");

                if Attribute then
                    Attribute = u9 and u8[Attribute] or u7[Attribute];
                end;

                if Attribute then
                    v.Time = Attribute.start / 60;
                    v.duration = math.max(Attribute.duration / 60, 0.05);

                    if u9 then
                        local v229 = math.random() * 0.08;
                        local v230 = math.random() * 0.12;
                        v.Time = v.Time + v229;
                        v.duration = math.max(Attribute.duration / 60 - v229 - v230, 0.65);
                        v.gatherEnd = math.max(v.gatherEnd - Attribute.start / 400, 0.16);
                    end;
                else
                    v.Time = 0;
                end;
            end;
        end;

        local u231 = tick();
        local u232 = u10;
        local u233 = nil;
        local u234 = nil;
        u234 = Char.AncestryChanged:Connect(function() -- Line: 1486
            -- upvalues: Char (copy), u233 (ref), u234 (ref), u73 (ref)
            if not Char:IsDescendantOf(game) then
                if u233 then
                    u233:Disconnect();
                end;

                if u234 then
                    u234:Disconnect();
                end;

                u73[Char] = nil;
            end;
        end);
        u233 = RunService.RenderStepped:Connect(function() -- Line: 1493
            -- upvalues: Char (copy), u233 (ref), u234 (ref), u73 (ref), u231 (copy), u232 (copy), u194 (copy), u5 (ref), u195 (copy), TweenService (ref), Debris (ref), Transform (ref)
            if not Char.Parent then
                u233:Disconnect();

                if u234 then
                    u234:Disconnect();
                end;

                u73[Char] = nil;

                return;
            end;

            local v235 = u231 + (tick() - u231) * u232;
            local v236 = {};
            local v237 = 0;

            for i, v in pairs(u194) do
                if v235 - u231 > v.Time then
                    local v238, v239;

                    if v.moveStart then
                        v238 = i;
                        v239 = v;
                    else
                        v.moveStart = v235;
                        v.startPos = i.Position;
                        v.startRot = i.CFrame.Rotation;
                        i.Anchored = true;
                        i.CanCollide = false;
                        i.CollisionGroup = "nocol";
                        v238 = i;
                        v239 = v;

                        for _, descendant in ipairs(i:GetDescendants()) do
                            if descendant:IsA("BasePart") then
                                descendant.CanCollide = false;
                                descendant.CollisionGroup = "nocol";
                            end;
                        end;

                        if v239.trail then
                            v239.trail.Enabled = true;
                        end;
                    end;

                    local math_min_ret = math.min((v235 - v239.moveStart) / v239.duration, 1);
                    local v240 = math_min_ret * math_min_ret * (3 - math_min_ret * 2);
                    local v241 = v239.Root.CFrame * v238:GetAttribute("Offset"):Inverse();

                    if math_min_ret >= 1 then
                        v238.CFrame = v241;
                        v238.Anchored = false;
                        v239.Weld.Enabled = true;
                        local v242 = Char;
                        local trail = v239.trail;
                        local trailA0 = v239.trailA0;
                        local trailA1 = v239.trailA1;

                        if trail then
                            v239.trail = nil;
                            trail.Enabled = false;
                            local PrimaryPart = v242.PrimaryPart;

                            if PrimaryPart then
                                trailA0.Parent = PrimaryPart;
                                trailA1.Parent = PrimaryPart;
                                trail.Parent = PrimaryPart;
                            end;

                            task.spawn(function() -- Line: 265
                                -- upvalues: trail (copy), trailA0 (copy), trailA1 (copy)
                                local v243 = tick();

                                while trail.Parent do
                                    local v244 = (tick() - v243) / 0.45;

                                    if v244 >= 1 then
                                        break;
                                    end;

                                    trail.Transparency = NumberSequence.new(v244);
                                    task.wait();
                                end;

                                trail:Destroy();
                                trailA0:Destroy();
                                trailA1:Destroy();
                            end);
                        end;

                        if #u5 > 0 and shared.sfx then
                            shared.sfx({
                                Volume = 0.25,
                                SoundId = u5[math.random(1, #u5)],
                                CFrame = v241
                            }):Play();
                        end;

                        v236[#v236 + 1] = v238;

                        if u195[v239.Limb] then
                            local v245 = u195;
                            local Limb = v239.Limb;
                            v245[Limb] = v245[Limb] - 1;

                            if u195[v239.Limb] == 0 then
                                local v246;

                                if v239.Limb:GetAttribute("Accessory") then
                                    v246 = v239.Limb:FindFirstChild("SourceHandle");

                                    if v246 then
                                        v246 = v246.Value;
                                    end;

                                    if v246 then
                                        v246.Transparency = v246:GetAttribute("OrigTransparency") or 0;
                                        v246:SetAttribute("OrigTransparency", nil);
                                    end;
                                else
                                    v246 = Char:FindFirstChild(v239.Limb.Name);

                                    if v246 then
                                        v246.Transparency = 0;
                                    end;
                                end;

                                local Highlight = Instance.new("Highlight");
                                Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
                                Highlight.FillTransparency = 0;
                                Highlight.OutlineTransparency = 1;
                                Highlight.FillColor = Color3.new(0, 0, 0);
                                Highlight.Adornee = v246;
                                Highlight.Parent = Char;
                                TweenService:Create(Highlight, TweenInfo.new(0.5, Enum.EasingStyle.Sine), {
                                    FillTransparency = 1
                                }):Play();
                                TweenService:Create(Highlight, TweenInfo.new(0.25, Enum.EasingStyle.Sine), {
                                    OutlineTransparency = 1
                                }):Play();
                                Debris:AddItem(Highlight, 1);

                                if #u5 > 0 and shared.sfx then
                                    local shared_sfx = shared.sfx;
                                    local v247 = {
                                        Volume = 0.25,
                                        SoundId = u5[math.random(1, #u5)]
                                    };

                                    if v246 then
                                        v241 = v246.CFrame or v241;
                                    end;

                                    v247.CFrame = v241;
                                    shared_sfx(v247):Play();
                                end;

                                v239.Limb:Destroy();
                            end;
                        end;
                    else
                        local startPos = v239.startPos;
                        local Position = v241.Position;
                        local v248;

                        if v239.style == "orbit" then
                            local v249 = startPos - Position;
                            local Magnitude = Vector3.new(v249.X, 0, v249.Z).Magnitude;
                            local math_atan2_ret = math.atan2(v249.Z, v249.X);
                            local v250 = (1 - math_min_ret) ^ 3;
                            local v251 = Magnitude * v250;
                            local math_clamp_ret = math.clamp(1 - v251 / v239.orbitRadius, 0, 1);
                            local v252 = math_atan2_ret + v239.orbitDir * v239.orbitRevs * 3.141592653589793 * 2 * (math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2));
                            local v253 = Position.X + math.cos(v252) * v251;
                            local v254 = startPos.Y + (Position.Y - startPos.Y) * (1 - v250);
                            local v255 = Position.Z + math.sin(v252) * v251;
                            v248 = Vector3.new(v253, v254, v255);
                        elseif v239.style == "vortex" then
                            local gatherEnd = v239.gatherEnd;
                            local peelStart = v239.peelStart;
                            local v256 = math.clamp(math_min_ret / gatherEnd, 0, 1) ^ v239.gatherBias;
                            local v257 = v256 * v256 * (3 - 2 * v256);
                            local v258 = math.clamp((math_min_ret - peelStart) / (1 - peelStart), 0, 1) ^ v239.peelBias;
                            local v259 = v258 * v258 * v258 * (v258 * (v258 * 6 - 15) + 10);
                            local v260;

                            if math_min_ret <= gatherEnd then
                                local v261 = math_min_ret / gatherEnd;
                                v260 = gatherEnd * (v261 * v261 * v261 - 0.5 * v261 * v261 * v261 * v261);
                            elseif math_min_ret <= peelStart then
                                v260 = 0.5 * gatherEnd + (math_min_ret - gatherEnd);
                            else
                                local v262 = (math_min_ret - peelStart) / (1 - peelStart);
                                v260 = 0.5 * gatherEnd + (peelStart - gatherEnd) + (1 - peelStart) * (v262 - (v262 * v262 * v262 - 0.5 * v262 * v262 * v262 * v262));
                            end;

                            local v263 = v239.baseAng + v239.vortexDir * v239.vortexOmega * v239.duration * v260;
                            local math_clamp_ret = math.clamp((math_min_ret - gatherEnd) / (0.5 * (peelStart - gatherEnd)), 0, 1);
                            local v264 = v239.vortexRadius * (1 + v239.vortexFlare * v257 * (1 - math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2)));
                            local v265 = math.sin(v239.bobPhase + math_min_ret * v239.duration * v239.bobSpeed) * v239.bobAmp * v257 * (1 - v259);
                            local v266 = Position.X + math.cos(v263) * v264;
                            local v267 = Position.Y + v239.hoverLift + v265;
                            local v268 = Position.Z + math.sin(v263) * v264;
                            v248 = startPos:Lerp(Vector3.new(v266, v267, v268), v257):Lerp(Position, v259);
                            local math_clamp_ret2 = math.clamp(math_min_ret / peelStart, 0, 1);
                            v240 = math_clamp_ret2 * math_clamp_ret2 * (3 - math_clamp_ret2 * 2);
                        elseif v239.style == "snap" then
                            if math_min_ret < 0.78 then
                                v240 = (1 - (1 - math_min_ret / 0.78) ^ 4) * 0.9;
                            else
                                local v269 = (math_min_ret - 0.78) / 0.22;
                                v240 = v269 * 0.1 * v269 * v269 + 0.9;
                            end;

                            v248 = startPos:Lerp(Position, v240);
                        elseif v239.style == "bounce" then
                            local Y = startPos.Y;

                            if math_min_ret < 0.8 then
                                local v270 = math_min_ret / 0.8;
                                local v271 = startPos:Lerp(Vector3.new(Position.X, Y, Position.Z), 1 - (1 - v270) * (1 - v270));
                                local v272 = v270 * v239.bounceCount;
                                local math_floor_ret = math.floor(v272);
                                local v273 = v272 - math_floor_ret;
                                v248 = Vector3.new(v271.X, Y + 4 * v273 * (1 - v273) * (v239.bounceHeight * 0.55 ^ math_floor_ret), v271.Z);
                            else
                                local v274 = (math_min_ret - 0.8) / 0.19999999999999996;
                                local v275 = Vector3.new(Position.X, Y, Position.Z):Lerp(Position, v274 * v274 * (3 - v274 * 2));
                                local v276 = math.sin(v274 * 3.141592653589793) * v239.bounceHeight * 0.4;
                                v248 = v275 + Vector3.new(0, v276, 0);
                            end;
                        else
                            local math_sin_ret = math.sin(math_min_ret * 3.141592653589793);
                            v248 = startPos:Lerp(Position, v240) + v239.up * (v239.arcHeight * math_sin_ret) + v239.side * (v239.arcSideAmt * math_sin_ret);
                        end;

                        v238.CFrame = CFrame.new(v248) * v239.startRot:Lerp(v241.Rotation, v240) * CFrame.fromAxisAngle(v239.spinAxis, v239.spinAmt * (1 - v240));
                        v237 = v237 + 1;
                    end;
                else
                    v237 = v237 + 1;
                end;
            end;

            for _, v in ipairs(v236) do
                u194[v] = nil;
            end;

            if v237 <= 0 then
                u233:Disconnect();

                if u234 then
                    u234:Disconnect();
                end;

                Transform({
                    Char = Char
                });
            end;
        end);
    end;
end;

function v1.Materialize(p277) -- Line: 1670
    -- upvalues: u2 (copy), Maid (copy), applyBurnToTemp (copy), u74 (copy), Transform (copy), Materialize (copy), u9 (ref), u10 (ref)
    local Data = p277.Data;
    local Char = Data.Char;
    local _ = Char.HumanoidRootPart;
    local _ = Char.Humanoid;
    local u278 = setmetatable({}, u2);
    u278._maid = Maid.new();
    local u279 = false;

    local function Clean() -- Line: 1694
        -- upvalues: u279 (ref), u278 (copy)
        if not u279 then
            u279 = true;
            u278._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 1701
        -- upvalues: u279 (ref), u278 (copy)
        if not u279 then
            u279 = true;
            u278._maid:doCleaning();
        end;
    end);
    u278._maid:giveTask(Char:GetAttributeChangedSignal("Burnt"):Connect(function() -- Line: 1705
        -- upvalues: Char (copy), applyBurnToTemp (ref)
        if Char:GetAttribute("Burnt") then
            applyBurnToTemp(Char);
        end;
    end));
    task.spawn(function() -- Line: 1711, Name: FirstEvent
        -- upvalues: Data (copy), u74 (ref), Char (copy), Transform (ref), Materialize (ref), u9 (ref), u10 (ref)
        if Data.Break then
            u74[Char] = true;
            local PrimaryPart = Char.PrimaryPart;
            local v280;

            if PrimaryPart then
                v280 = PrimaryPart.Position;
            else
                v280 = PrimaryPart;
            end;

            local v281 = tick();
            task.wait();
            Transform({
                Break = true,
                Char = Char
            });
            task.wait();
            local v282;

            if PrimaryPart and (PrimaryPart.Parent and v280) then
                local v283 = tick() - v281;
                local math_max_ret = math.max(v283, 0.004166666666666667);
                v282 = (PrimaryPart.Position - v280) / math_max_ret;

                if v282.Magnitude > 900 then
                    v282 = Vector3.new(0, 0, 0);
                elseif v282.Magnitude > 500 then
                    v282 = v282.Unit * 500;
                end;
            else
                v282 = Vector3.new(0, 0, 0);
            end;

            Materialize({
                Bool = true,
                Char = Char,
                Velocity = v282
            });
            u74[Char] = nil;
        end;

        if Data.Regen then
            local os_clock_ret = os.clock();

            while u74[Char] and os.clock() - os_clock_ret < 3 do
                task.wait();
            end;

            u9 = Data.Fast == true;
            u10 = tonumber(Data.Speed) or 1;

            if Char:FindFirstChild("Temp") then
                Materialize({
                    Char = Char
                });

                return;
            end;

            Transform({
                Char = Char
            });
        end;
    end);
    task.wait(10);

    if not u279 then
        u279 = true;
        u278._maid:doCleaning();
    end;
end;

local u284 = {};

local function gatherTemplateMeshes(p285, p286) -- Line: 1763
    -- upvalues: u284 (copy)
    for _, descendant in ipairs(p285:GetDescendants()) do
        if descendant:IsA("SpecialMesh") or descendant:IsA("MeshPart") then
            local MeshId = descendant.MeshId;

            if MeshId and (MeshId ~= "" and not u284[MeshId]) then
                u284[MeshId] = true;
                p286[#p286 + 1] = descendant;
            end;
        end;
    end;
end;

function v1.Warm(u287) -- Line: 1775
    -- upvalues: u37 (copy), findTemplate (copy), gatherTemplateMeshes (copy), ContentProvider (copy)
    if not u287 then
        return;
    end;

    local u288 = u287:FindFirstChildOfClass("Humanoid");

    if not u288 then
        return;
    end;

    task.spawn(function() -- Line: 1779
        -- upvalues: u288 (copy), u287 (copy), u37 (ref), findTemplate (ref), gatherTemplateMeshes (ref), ContentProvider (ref)
        if not u288:FindFirstChildOfClass("HumanoidDescription") then
            local v289 = tick();

            repeat
                task.wait(0.2);
            until u288:FindFirstChildOfClass("HumanoidDescription") or (tick() - v289 > 8 or not u287.Parent);
        end;

        if not u287.Parent then
            return;
        end;

        local v290 = {};

        for i in pairs(u37) do
            local v291 = findTemplate(u287, i);

            if v291 then
                gatherTemplateMeshes(v291, v290);
            end;
        end;

        for i = 1, #v290, 12 do
            local _ = i;
            local u292 = {};

            for i2 = i, math.min(i + 11, #v290) do
                u292[#u292 + 1] = v290[i2];
                local _ = i2;
            end;

            pcall(function() -- Line: 1799
                -- upvalues: ContentProvider (ref), u292 (copy)
                ContentProvider:PreloadAsync(u292);
            end);
            task.wait();
        end;
    end);
end;

function v1.BreakLimb(p293) -- Line: 1811
    -- upvalues: u73 (copy), u7 (copy), buildOneLimbVoxels (copy), gatherAccessories (copy), findAccessoryAnchor (copy), buildAccessoryModel (copy), applyBurnToTemp (copy), burstOneLimb (copy)
    local Data = p293.Data;
    local Char = Data.Char;

    if not (Char and Char.Parent) then
        return;
    end;

    local Limb = Data.Limb;

    if not Limb then
        return;
    end;

    local Temp = Char:FindFirstChild("Temp");

    if not Temp then
        Temp = Instance.new("Folder");
        Temp.Name = "Temp";
        Temp.Parent = Char;
        u73[Char] = true;
    end;

    local v294 = Char.PrimaryPart and (Char.PrimaryPart.Position or Vector3.new(0, 0, 0)) or Vector3.new(0, 0, 0);
    local v295 = Data.Velocity or Vector3.new(0, 0, 0);
    local impacts = workspace:FindFirstChild("impacts");

    if impacts then
        impacts = impacts:FindFirstChild("impacts");
    end;

    if impacts then
        impacts = impacts:FindFirstChild("3");
    end;

    local u296 = {};

    local function breakPart(p297) -- Line: 1830
        -- upvalues: Char (copy), Temp (ref), u7 (ref), buildOneLimbVoxels (ref), u296 (copy), gatherAccessories (ref), findAccessoryAnchor (ref), buildAccessoryModel (ref)
        if not (p297 and (p297:IsA("BasePart") and p297 ~= Char.PrimaryPart)) then
            return;
        end;

        if Temp:FindFirstChild(p297.Name) then
            return;
        end;

        if not u7[p297.Name] and p297.Transparency >= 1 then
            return;
        end;

        buildOneLimbVoxels(Char, p297, Temp);
        local v298 = Temp:FindFirstChild(p297.Name);

        if v298 then
            u296[#u296 + 1] = v298;
        end;

        for _, v in ipairs((gatherAccessories(Char))) do
            local Handle = v:FindFirstChild("Handle");

            if Handle and (Handle:GetAttribute("OrigTransparency") == nil and findAccessoryAnchor(Handle, Char) == p297) then
                buildAccessoryModel(v, Char, Temp);
                local v299 = Temp:FindFirstChild("Acc_" .. v.Name);

                if v299 then
                    u296[#u296 + 1] = v299;
                end;
            end;
        end;
    end;

    breakPart(Char:FindFirstChild(Limb));

    if Data.Finish then
        for _, child in ipairs(Char:GetChildren()) do
            if child:IsA("BasePart") and (child ~= Char.PrimaryPart and (u7[child.Name] or child.Transparency < 1)) then
                breakPart(child);
            end;
        end;

        for _, v in ipairs((gatherAccessories(Char))) do
            local Handle = v:FindFirstChild("Handle");

            if Handle and Handle:GetAttribute("OrigTransparency") == nil then
                buildAccessoryModel(v, Char, Temp);
                local v300 = Temp:FindFirstChild("Acc_" .. v.Name);

                if v300 then
                    u296[#u296 + 1] = v300;
                end;
            end;
        end;
    end;

    if Char:GetAttribute("Burnt") and applyBurnToTemp then
        applyBurnToTemp(Char);
    end;

    for _, v in ipairs(u296) do
        burstOneLimb(v, v295, v294, impacts);
    end;
end;

local u301 = {
    ["Right Arm"] = { Vector3.new(0, 1, 0), 0 },
    Torso = { Vector3.new(1, 0.5, 0), 3 },
    ["Left Arm"] = { Vector3.new(0, 1, 0), 6 },
    Head = { Vector3.new(0, -0.5, 0), 6 },
    ["Right Leg"] = { Vector3.new(0, 1, 0), 9 },
    ["Left Leg"] = { Vector3.new(0, 1, 0), 9 }
};

local function bounce(p302) -- Line: 1884
    if p302 < 0.4 then
        return 1 - (p302 / 0.4) ^ 2;
    end;

    if p302 < 0.78 then
        return 0.36 * (1 - ((p302 - 0.59) / 0.19) ^ 2);
    end;

    return 0.1 * (1 - ((p302 - 0.89) / 0.11) ^ 2);
end;

local function shards(p303, p304) -- Line: 1893
    -- upvalues: findTemplate (copy), u71 (copy), u72 (copy), u37 (copy), Random_new_ret (copy)
    local v305 = {};
    local v306 = p303:FindFirstChild(p304);
    local v307;

    if v306 then
        v307 = findTemplate(p303, p304) or script.Templates.R6:FindFirstChild(p304);
    else
        v307 = v306;
    end;

    if not v307 then
        return v305;
    end;

    local PrimaryPart = v307.PrimaryPart;
    local Name = v307.Parent.Name;
    local CFrame_Angles_ret = CFrame.Angles(0, -math.rad(Name == "R6" and u71[p304] or (Name == "Robloxian" and (u72[p304] or 0) or 0)), 0);
    local v308 = p303:FindFirstChildOfClass("Shirt");
    local v309 = p303:FindFirstChildOfClass("Pants");

    for _, child in ipairs(v307:GetChildren()) do
        if child:IsA("BasePart") and child ~= PrimaryPart then
            local v310 = child:Clone();
            v310.Anchored = true;
            v310.CanCollide = false;
            v310.CanQuery = false;
            v310.CanTouch = false;
            v310.CastShadow = false;
            v310.Material = Enum.Material.SmoothPlastic;
            v310.Color = v306.Color;
            local v311 = v310:FindFirstChildOfClass("Decal");

            if v311 then
                local v312 = u37[p304] == "Pants" and v309 and v309.PantsTemplate or (u37[p304] == "Shirt" and v308 and (v308.ShirtTemplate or "") or "");

                if p304 == "Torso" and v309 then
                    local Decal = Instance.new("Decal");
                    Decal.Texture = v309.PantsTemplate;
                    Decal.ZIndex = 1;
                    Decal.Parent = v310;
                end;

                v311.Texture = v312;
                v311.ZIndex = 2;
                v311.Transparency = 0;
                local Decal = Instance.new("Decal");
                Decal.Texture = "rbxassetid://79692819985253";
                Decal.Color3 = Color3.fromRGB(Random_new_ret:NextInteger(108, 138), Random_new_ret:NextInteger(20, 34), Random_new_ret:NextInteger(20, 34));
                Decal.ZIndex = 3;
                Decal.Parent = v310;
            end;

            local v313 = CFrame_Angles_ret * PrimaryPart.CFrame:ToObjectSpace(child.CFrame);
            local v314 = v310:FindFirstChildOfClass("SpecialMesh");
            local v315 = v313:VectorToObjectSpace(Vector3.new(0, 1, 0)):Abs();
            local v316 = v315.Y >= v315.X and v315.Y >= v315.Z and Vector3.new(0, 1, 0) or (v315.X >= v315.Z and Vector3.new(1, 0, 0) or Vector3.new(0, 0, 1));
            local v317 = {
                Part = v310,
                Mesh = v314,
                Full = v314 and v314.Scale or v310.Size,
                Tall = v314 and 0.6 or v310.Size:Dot(v316),
                Limb = v306,
                At = v313,
                Axis = v316
            };
            table.insert(v305, v317);
        end;
    end;

    return v305;
end;

function v1.Attach(p318, p319, p320, p321, p322) -- Line: 1951
    -- upvalues: shards (copy)
    for _, v in ipairs((shards(p318, p319))) do
        if p322(v.At.Y) then
            v.Part.CFrame = p320.CFrame * v.At;
            v.Part.Anchored = false;
            v.Part.Massless = true;
            local Weld = Instance.new("Weld");
            Weld.Part0 = p320;
            Weld.Part1 = v.Part;
            Weld.C0 = v.At;
            Weld.Parent = v.Part;
            v.Part.Parent = p321;
        else
            v.Part:Destroy();
        end;
    end;
end;

function v1.Grow(p323) -- Line: 1969
    -- upvalues: u301 (copy), shards (copy), Random_new_ret (copy), u5 (copy), TweenService (copy), RunService (copy)
    local Data = p323.Data;
    local Char = Data.Char;
    local v324 = Char:FindFirstChildOfClass("Humanoid");
    local Folder = Instance.new("Folder");
    Folder.Name = "GrowPieces";
    Folder.Parent = workspace.Thrown;
    task.delay(13, Folder.Destroy, Folder);
    local v325 = {};
    local v326 = {};

    for i in pairs(Data.Only) do
        local v327 = u301[i][1];
        local v328 = u301[i][2];

        if i == "Right Arm" and Data.Hand then
            v327 = -v327;
        end;

        local v329 = i;

        for _, v in ipairs((shards(Char, i))) do
            if v329 == "Right Arm" and v.At.Y < Data.Cut == Data.Hand then
                v.Part:Destroy();
            else
                v.Lift = v.Tall / 2 * (v.At.Y < v327.Y and 1 or -1);
                local v330 = v.At.Position * Vector3.new(1, 0, 1);
                local v331 = v330.Magnitude > 0.1 and v330.Unit or Vector3.new(0, 0, 0);
                local v332 = math.sign(v327.Y) * -0.4;
                v.Off = (v331 + Vector3.new(0, v332, 0) + Random_new_ret:NextUnitVector() * 0.4) * 0.9 * Random_new_ret:NextNumber(0.8, 1.2);
                v.Spin = Random_new_ret:NextUnitVector();
                local v333 = Random_new_ret:NextNumber(15, 40);
                v.Turn = math.rad(v333);
                v.Far = v328 + (v329 == "Torso" and (v.At.Position - v327).Magnitude or math.abs(v.At.Y - v327.Y)) + Random_new_ret:NextNumber(0, 0.2);
                table.insert(v326, v);
                v325[v.Limb] = (v325[v.Limb] or 0) + 1;
            end;
        end;
    end;

    table.sort(v326, function(p334, p335) -- Line: 2000
        return p334.Far < p335.Far;
    end);
    local math_max_ret = math.max(Data.Time + 0.13 - 0.42, 0.05);

    for i, v in ipairs(v326) do
        v.Time = ((i - 1) / math.max(#v326 - 1, 1)) ^ 0.6 * math_max_ret;
    end;

    local function scale(p336, p337) -- Line: 2008
        local v338 = p336.Full * (Vector3.new(1, 1, 1) + p336.Axis * (p337 - 1));

        if p336.Mesh then
            p336.Mesh.Scale = v338;

            return;
        end;

        p336.Part.Size = v338;
    end;

    local math_round_ret = math.round(#v326 / 14);
    local math_max_ret2 = math.max(math_round_ret, 2);
    local os_clock_ret = os.clock();

    while true do
        if not (next(v325) and (Folder.Parent and (Char.Parent and (v324.Health > 0 and (not Data.Bind or Data.Bind.Parent))))) then
            for _, v in ipairs(v326) do
                v.Part:Destroy();
            end;

            task.delay(0.5, Folder.Destroy, Folder);

            return;
        end;

        local v339 = os.clock() - os_clock_ret;

        for i, v in ipairs(v326) do
            local v340 = (v339 - v.Time) / 0.42;

            if v340 <= 0 then
                break;
            end;

            if v325[v.Limb] then
                local v341 = v.Limb.CFrame * v.At;

                if v340 >= 0.4 and not v.Hit then
                    v.Hit = true;

                    if i % math_max_ret2 == 1 then
                        shared.sfx({
                            Volume = 0.3,
                            SoundId = u5[Random_new_ret:NextInteger(1, #u5)],
                            CFrame = v341,
                            PlaybackSpeed = 0.85 + 0.75 * i / #v326
                        }):Play();
                    end;
                end;

                if v340 < 1 then
                    local v342 = 0.03 + 0.97 * TweenService:GetValue(math.min(v340 / 0.25, 1), Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
                    local v343;

                    if v340 < 0.4 then
                        v343 = 1 - (v340 / 0.4) ^ 2;
                    elseif v340 < 0.78 then
                        v343 = 0.36 * (1 - ((v340 - 0.59) / 0.19) ^ 2);
                    else
                        v343 = 0.1 * (1 - ((v340 - 0.89) / 0.11) ^ 2);
                    end;

                    v.Part.CFrame = v.Limb.CFrame * (v.At * CFrame.fromAxisAngle(v.Spin, v.Turn * v343) + v.Off * v343 + Vector3.new(0, v.Lift * (1 - v342), 0));
                    local v344 = v.Full * (Vector3.new(1, 1, 1) + v.Axis * (v342 - 1));

                    if v.Mesh then
                        v.Mesh.Scale = v344;
                    else
                        v.Part.Size = v344;
                    end;
                else
                    v.Part.CFrame = v341;

                    if not v.Set then
                        v.Set = true;
                        local v345 = v.Full * (Vector3.new(1, 1, 1) + v.Axis * 0);

                        if v.Mesh then
                            v.Mesh.Scale = v345;
                        else
                            v.Part.Size = v345;
                        end;

                        local Limb = v.Limb;
                        v325[Limb] = v325[Limb] - 1;
                    end;
                end;

                if not v.Part.Parent then
                    v.Part.Parent = Folder;
                end;
            end;
        end;

        for i, v in pairs(v325) do
            if v <= 0 then
                v325[i] = nil;
                Data.Done(i.Name);
                local v346 = i;

                for _, v2 in ipairs(v326) do
                    if v2.Limb == v346 then
                        v2.Part:Destroy();
                    end;
                end;

                local Highlight = Instance.new("Highlight");
                Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
                Highlight.FillTransparency = 0.3;
                Highlight.OutlineTransparency = 1;
                Highlight.FillColor = Color3.new(0, 0, 0);
                Highlight.Adornee = v346;
                Highlight.Parent = Folder;
                TweenService:Create(Highlight, TweenInfo.new(0.3, Enum.EasingStyle.Sine), {
                    FillTransparency = 1
                }):Play();
                task.delay(0.3, Highlight.Destroy, Highlight);
            end;
        end;

        RunService.RenderStepped:Wait();
    end;
end;

return v1;