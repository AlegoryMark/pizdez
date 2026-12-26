-- ModuleScript: VoxelDestruction
-- Path: ReplicatedStorage/VoxelDestruction

-- Decompiled with Potassium's decompiler.

local u1 = {
    VoxelSize = 2,
    CleanupTime = 30,
    VoxelScalar = Vector3.new(0.9, 0.95, 0.9),
    MaxPartsPerVoxelization = 50,
    overlapParams = nil,
    caches = {},
    originalPartInfo = {},
    splitPartsToSourcePart = {},
    sourcePartToSplits = {}
};
local Players = game:GetService("Players");
local CollectionService = game:GetService("CollectionService");

if not game:GetService("RunService"):IsServer() then
    local _ = Players.LocalPlayer;
end;

local script_RegionModule = require(script.RegionModule);
local script_PartCache = require(script.PartCache);
local CFrame_new_ret = CFrame.new(0, 10000, 0);

local function cacheKeyForPart(p2) -- Line: 45
    return p2.Material.Name .. tostring(p2.Color) .. p2.Transparency;
end;

local function splitPart(p3, p4, p5) -- Line: 49
    local Size = p3.Size;
    local v6, v7;

    if p4 == "X" then
        v6 = Vector3.new(Size.X / 2, Size.Y, Size.Z);
        v7 = Vector3.new(p5 / 4, 0, 0);
    elseif p4 == "Y" then
        v6 = Vector3.new(Size.X, Size.Y / 2, Size.Z);
        v7 = Vector3.new(0, p5 / 4, 0);
    else
        v6 = Vector3.new(Size.X, Size.Y, Size.Z / 2);
        v7 = Vector3.new(0, 0, p5 / 4);
    end;

    local v8 = {
        Size = v6,
        Part = p3.Part
    };
    local v9 = {
        Size = v6,
        Part = p3.Part
    };
    v8.CFrame = p3.CFrame * CFrame.new(-v7);
    v9.CFrame = p3.CFrame * CFrame.new(v7);

    return v8, v9;
end;

local function allCornersInsideTestBox(p10, p11) -- Line: 79
    local CFrame2 = p11.CFrame;
    local v12 = p10.Size / 2;
    local v13 = p11.Size / 2;
    local v14 = p10.CFrame:Inverse() * CFrame2;

    local function isPointInsideBox(p15, p16) -- Line: 85
        local v17;

        if math.abs(p15.X) <= p16.X and math.abs(p15.Y) <= p16.Y then
            v17 = math.abs(p15.Z) <= p16.Z;
        else
            v17 = false;
        end;

        return v17;
    end;

    for i = -1, 1, 2 do
        local v18 = i;

        for i2 = -1, 1, 2 do
            local v19 = i2;

            for i3 = -1, 1, 2 do
                local v20 = v14 * Vector3.new(v18 * v13.X, v19 * v13.Y, i3 * v13.Z);
                local v21;

                if math.abs(v20.X) <= v12.X and math.abs(v20.Y) <= v12.Y then
                    v21 = math.abs(v20.Z) <= v12.Z;
                else
                    v21 = false;
                end;

                if not v21 then
                    return false;
                end;

                local _ = i3;
            end;
        end;
    end;

    return true;
end;

local function allCornersInsideTestSphere(u22, u23, p24) -- Line: 103
    local CFrame2 = p24.CFrame;
    local v25 = p24.Size / 2;

    local function isPointInsideSphere(p26) -- Line: 107
        -- upvalues: u22 (copy), u23 (copy)
        local v27 = p26.X - u22.X;
        local v28 = p26.Y - u22.Y;
        local v29 = p26.Z - u22.Z;

        return v27 * v27 + v28 * v28 + v29 * v29 <= u23 * u23;
    end;

    for i = -1, 1, 2 do
        local v30 = i;

        for i2 = -1, 1, 2 do
            local v31 = i2;

            for i3 = -1, 1, 2 do
                local v32 = CFrame2 * Vector3.new(v30 * v25.X, v31 * v25.Y, i3 * v25.Z);
                local v33 = v32.X - u22.X;
                local v34 = v32.Y - u22.Y;
                local v35 = v32.Z - u22.Z;

                if v33 * v33 + v34 * v34 + v35 * v35 > u23 * u23 then
                    return false;
                end;

                local _ = i3;
            end;
        end;
    end;

    return true;
end;

local function dividePart(p36, p37) -- Line: 129
    -- upvalues: u1 (copy), splitPart (copy)
    local Size = p36.Size;
    local math_max_ret = math.max(Size.X, Size.Y, Size.Z);
    local v38 = p37 or u1.VoxelSize;

    if v38 >= math_max_ret or v38 >= math_max_ret / 2 then
        return p36, nil, true;
    end;

    local v39, v40 = splitPart(p36, math_max_ret == Size.X and "X" or (math_max_ret == Size.Y and "Y" or "Z"), math_max_ret);

    return v39, v40, math.max(v39.Size.X, v39.Size.Y, v39.Size.Z) <= v38;
end;

local function areAnyPlayersInBox(p41, p42) -- Line: 153
    -- upvalues: script_RegionModule (copy), Players (copy)
    local v43 = script_RegionModule.new(p42, p41);

    for _, v in Players:GetPlayers() do
        local Character = v.Character;

        if Character and Character:FindFirstChild("HumanoidRootPart") then
            local HumanoidRootPart = Character.HumanoidRootPart;

            if v43:CastBox(HumanoidRootPart.CFrame, HumanoidRootPart.Size + Vector3.new(0, 3, 0)) then
                return true;
            end;
        end;
    end;
end;

local function restorePart(p44) -- Line: 171
    -- upvalues: u1 (copy), CollectionService (copy)
    local originalPartInfo = u1.originalPartInfo;
    local sourcePartToSplits = u1.sourcePartToSplits;
    local splitPartsToSourcePart = u1.splitPartsToSourcePart;
    local v45 = originalPartInfo[p44];

    if v45 then
        originalPartInfo[p44] = nil;
        local v46 = sourcePartToSplits[p44];
        sourcePartToSplits[p44] = nil;
        local v47 = p44.Material.Name .. tostring(p44.Color) .. p44.Transparency;
        local v48 = u1.caches[v47];

        if v46 then
            for i, v in v46 do
                if i ~= "LastCut" then
                    for _, v2 in v do
                        if v2.OwnedPart and v2.OwnedPart ~= v2.Part then
                            splitPartsToSourcePart[v2.OwnedPart] = nil;
                            sourcePartToSplits[v2.OwnedPart] = nil;
                            v2.OwnedPart.Anchored = true;
                            v2.OwnedPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
                            v2.OwnedPart.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
                            CollectionService:RemoveTag(v2.OwnedPart, "VoxelDebris");

                            if v2.OwnedPart.Parent then
                                v2.OwnedPart.Parent = workspace.Built;
                            end;

                            if CollectionService:HasTag(v2.OwnedPart, "PSBuilt") then
                                CollectionService:RemoveTag(v2.OwnedPart, "PSBuilt");
                                CollectionService:AddTag(v2.OwnedPart, "PSBuilt");
                            end;

                            v48:Return(v2.OwnedPart);
                            v2.OwnedPart = nil;
                        end;
                    end;
                end;
            end;
        end;

        p44.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
        p44.AssemblyAngularVelocity = Vector3.new(0, 0, 0);

        if p44.Parent then
            p44.Parent = workspace.Built;
        end;

        p44.Anchored = true;

        if CollectionService:HasTag(p44, "PSBuilt") then
            CollectionService:RemoveTag(p44, "PSBuilt");
            CollectionService:AddTag(p44, "PSBuilt");
        end;

        return v45.CFrame;
    end;
end;

local function render(p49, p50, p51, p52, p53) -- Line: 227
    -- upvalues: u1 (copy), CFrame_new_ret (copy), script_PartCache (copy)
    local originalPartInfo = u1.originalPartInfo;
    local splitPartsToSourcePart = u1.splitPartsToSourcePart;
    local sourcePartToSplits = u1.sourcePartToSplits;
    local table_create_ret = table.create(256);
    local table_create_ret2 = table.create(256);
    local v54 = 0;

    for i, v in p49 do
        local v55 = 0;

        while true do
            if v55 == 0 then
                v55 = -1;

                if p50 then
                    v55 = 2;
                    continue;
                end;

                v55 = 1;
                continue;
            elseif v55 == 1 then
                v55 = -1;

                if #v == 0 and not p50 then
                    table.insert(p51, i);
                    table.insert(p52, originalPartInfo[i]);
                    sourcePartToSplits[i] = {
                        LastCut = os.clock()
                    };
                else
                    if not p50 then
                        i.Anchored = true;
                        table.insert(table_create_ret, i);
                        table.insert(table_create_ret2, CFrame_new_ret);
                    end;

                    local v56 = splitPartsToSourcePart[i];
                    local v57 = {
                        LastCut = os.clock()
                    };

                    if v56 then
                        v57 = sourcePartToSplits[v56];

                        if v57 then
                            v57.LastCut = os.clock();
                        end;
                    end;

                    local v58 = i.Material.Name .. tostring(i.Color) .. i.Transparency;
                    local v59 = u1.caches[v58];

                    if not v59 then
                        local v60 = i:Clone();
                        v60:ClearAllChildren();
                        v59 = script_PartCache.new(v60, u1.currentMap, 25);
                        u1.caches[v58] = v59;
                    end;

                    local v61 = i;

                    for _, v2 in v do
                        if not v2.OwnedPart then
                            local v62 = v59:Get();
                            table.insert(table_create_ret, v62);
                            table.insert(table_create_ret2, v2.CFrame);
                            v2.OwnedPart = v62;
                            splitPartsToSourcePart[v62] = v56 or v61;

                            if v2.Final then
                                v62.Size = v2.Size * u1.VoxelScalar;
                                table.insert(p51, v62);
                                table.insert(p52, v2);
                            else
                                v62.Size = v2.Size;
                            end;
                        end;
                    end;

                    table.insert(v57, v);
                    sourcePartToSplits[v56 or v61] = v57;
                end;

                v55 = 3;
                continue;
            elseif v55 == 2 then
                v55 = -1;
                local v63 = originalPartInfo[i];

                if not (v63 and v63.Final) then
                    i.Anchored = true;
                    table.insert(table_create_ret, i);
                    table.insert(table_create_ret2, CFrame_new_ret);
                    v55 = 1;
                    continue;
                end;

                v54 = v54 + 1;
                table.insert(p52, v63);
                table.insert(p51, v63.OwnedPart);
                sourcePartToSplits[i] = {
                    LastCut = os.clock()
                };
                v55 = 3;
                continue;
            elseif v55 == 3 then
                v55 = -1;
                break;
            else
                break;
            end;
        end;
    end;

    if p53 then
        local _ = p53.DeleteClose;
    end;

    if #p52 > u1.MaxPartsPerVoxelization then
        local table_clone_ret = table.clone(p52);
        table.clear(p51);
        table.clear(p52);

        for i, v in table_clone_ret do
            if i <= u1.MaxPartsPerVoxelization then
                table.insert(p52, v);
                table.insert(p51, v.OwnedPart);
            else
                local table_find_ret = table.find(table_create_ret, v.OwnedPart);

                if table_find_ret then
                    table.remove(table_create_ret, table_find_ret);
                    table.remove(table_create_ret2, table_find_ret);
                end;

                u1.HideVoxel(v.OwnedPart, v);
            end;
        end;
    end;

    workspace:BulkMoveTo(table_create_ret, table_create_ret2, Enum.BulkMoveMode.FireCFrameChanged);
end;

function u1.SetMap(u64: userdata) -- Line: 344
    -- upvalues: u1 (copy), script_PartCache (copy)
    if typeof(u64) == "table" then
        error("expected \'.\' to call SetMap (used \':\')");
    end;

    u64.Parent = workspace;
    local caches = u1.caches;
    u1.currentMap = u64;
    local OverlapParams_new_ret = OverlapParams.new();
    OverlapParams_new_ret.FilterDescendantsInstances = { u64 };
    OverlapParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
    u1.overlapParams = OverlapParams_new_ret;
    local u65 = {};
    task.delay(1, function() -- Line: 360
        -- upvalues: u64 (copy), u65 (copy), caches (copy), script_PartCache (ref), u1 (ref)
        for _, descendant in u64:GetDescendants() do
            if descendant:IsA("Part") and descendant.Shape == Enum.PartType.Block then
                local v66 = descendant.Material.Name .. tostring(descendant.Color) .. descendant.Transparency;
                local v67 = u65[v66];

                if v67 then
                    v67.count = v67.count + 1;
                else
                    u65[v66] = {
                        count = 1,
                        object = descendant
                    };
                end;
            end;
        end;

        for i, v in u65 do
            local math_min_ret = math.min(250, v.count);
            local v68 = caches[i];

            if v68 and v68.amount < math_min_ret then
                v68:ExpandCache(math_min_ret - v68.amount);
            else
                local v69 = v.object:Clone();
                v69:ClearAllChildren();
                caches[i] = script_PartCache.new(v69, u1.currentMap, math_min_ret);
            end;
        end;
    end);
end;

function u1.GetMap() -- Line: 387
    -- upvalues: u1 (copy)
    return u1.currentMap;
end;

function u1.SetVoxelSize(p70) -- Line: 391
    -- upvalues: u1 (copy)
    if typeof(p70) == "table" then
        error("expected \'.\' to call SetVoxelSize (used \':\')");
    end;

    u1.VoxelSize = p70;
end;

function u1.SetCleanupTime(p71) -- Line: 396
    -- upvalues: u1 (copy)
    if typeof(p71) == "table" then
        error("expected \'.\' to call SetCleanupTime (used \':\')");
    end;

    u1.CleanupTime = p71;
end;

function u1.VoxelizeArea(p72, p73, p74) -- Line: 401
    -- upvalues: u1 (copy), script_RegionModule (copy), dividePart (copy), render (copy)
    if typeof(p72) == "table" then
        error("expected \'.\' to call VoxelizeArea (used \':\')");
    end;

    local PartBoundsInBox = workspace:GetPartBoundsInBox(p72, p73, p74.psbuilt or u1.overlapParams);
    local v75 = script_RegionModule.new(p72, p73);
    local originalPartInfo = u1.originalPartInfo;
    local splitPartsToSourcePart = u1.splitPartsToSourcePart;
    local sourcePartToSplits = u1.sourcePartToSplits;
    local v76 = {};
    local v77 = {};
    local v78 = {};
    local v79 = {};

    for _, v in PartBoundsInBox do
        if v:IsDescendantOf(u1.currentMap) and v:GetAttribute("Destructible") and not (table.find(p74.Blacklist or {}, v) or (not v.Anchored or v.Shape ~= Enum.PartType.Block)) then
            local v80 = {
                OwnedPart = v,
                Part = v,
                CFrame = v.CFrame,
                Size = v.Size
            };
            table.insert(v76, v80);
            v77[v] = {};

            if not (splitPartsToSourcePart[v] or sourcePartToSplits[v]) then
                originalPartInfo[v] = v80;
            end;
        end;
    end;

    while #v76 > 0 do
        v76 = {};

        for _, v in v76 do
            local v81 = v77[v.Part];
            local v82, v83, v84 = dividePart(v);

            if v83 then
                if v84 then
                    v82.Final = true;
                    v83.Final = true;
                    table.insert(v81, v82);
                    table.insert(v81, v83);
                else
                    local v85 = v75:CastBox(v82.CFrame, v82.Size);
                    local v86 = v75:CastBox(v83.CFrame, v83.Size);

                    if v85 then
                        table.insert(v76, v82);
                    else
                        table.insert(v81, v82);
                    end;

                    if v86 then
                        table.insert(v76, v83);
                    else
                        table.insert(v81, v83);
                    end;
                end;
            else
                if v84 then
                    v.Final = true;
                end;

                if not v.OwnedPart then
                    table.insert(v81, v);
                end;
            end;
        end;
    end;

    render(v77, false, v78, v79, p74);

    return v78, v79;
end;

function u1.VoxelizeRadius(p87, p88, p89) -- Line: 466
    -- upvalues: u1 (copy), dividePart (copy), script_RegionModule (copy), render (copy)
    if typeof(p87) == "table" then
        error("expected \'.\' to call VoxelizeRadius (used \':\')");
    end;

    local PartBoundsInRadius = workspace:GetPartBoundsInRadius(p87, p88, p89.psbuilt or u1.overlapParams);

    for i, v in pairs(PartBoundsInRadius) do
        if not v:IsDescendantOf(workspace.Built) then
            PartBoundsInRadius[i] = nil;
        end;
    end;

    local originalPartInfo = u1.originalPartInfo;
    local splitPartsToSourcePart = u1.splitPartsToSourcePart;
    local sourcePartToSplits = u1.sourcePartToSplits;
    local v90 = {};
    local v91 = {};
    local v92 = {};
    local v93 = {};

    for _, v in PartBoundsInRadius do
        if v:IsDescendantOf(u1.currentMap) and v:GetAttribute("Destructible") and not (table.find(p89.Blacklist or {}, v) or (v.Shape ~= Enum.PartType.Block or not v.Anchored)) then
            local v94 = {
                OwnedPart = v,
                Part = v,
                CFrame = v.CFrame,
                Size = v.Size
            };
            table.insert(v90, v94);
            v91[v] = {};

            if not (splitPartsToSourcePart[v] or sourcePartToSplits[v]) then
                originalPartInfo[v] = v94;
            end;
        end;
    end;

    while #v90 > 0 do
        v90 = {};

        for _, v in v90 do
            local v95 = v91[v.Part];
            local v96, v97, v98 = dividePart(v, p89.VoxelSize);

            if v97 then
                if v98 then
                    v96.Final = true;
                    v97.Final = true;
                    table.insert(v95, v96);
                    table.insert(v95, v97);
                else
                    local v99 = script_RegionModule.BoxSphereCollision(v96.CFrame, v96.Size, p87, p88);
                    local v100 = script_RegionModule.BoxSphereCollision(v97.CFrame, v97.Size, p87, p88);

                    if v99 then
                        table.insert(v90, v96);
                    else
                        table.insert(v95, v96);
                    end;

                    if v100 then
                        table.insert(v90, v97);
                    else
                        table.insert(v95, v97);
                    end;
                end;
            else
                v.Final = true;

                if not v.OwnedPart then
                    table.insert(v95, v);
                end;
            end;
        end;
    end;

    render(v91, false, v92, v93, p89);

    return v92, v93;
end;

function u1.DeleteArea(p101, p102, p103) -- Line: 533
    -- upvalues: u1 (copy), script_RegionModule (copy), allCornersInsideTestBox (copy), dividePart (copy), render (copy)
    if typeof(p101) == "table" then
        error("expected \'.\' to call DeleteArea (used \':\')");
    end;

    local PartBoundsInBox = workspace:GetPartBoundsInBox(p101, p102, p103.psbuilt or u1.overlapParams);
    local v104 = script_RegionModule.new(p101, p102);
    local originalPartInfo = u1.originalPartInfo;
    local splitPartsToSourcePart = u1.splitPartsToSourcePart;
    local sourcePartToSplits = u1.sourcePartToSplits;
    local v105 = not p103.DontSimulate;
    local v106 = {};
    local v107 = {};
    local v108 = {};
    local v109 = {};

    for _, v in PartBoundsInBox do
        if v:IsDescendantOf(u1.currentMap) and v:GetAttribute("Destructible") and (not table.find(p103.Blacklist or {}, v) and v.Shape == Enum.PartType.Block) then
            local v110 = {
                OwnedPart = v,
                Part = v,
                CFrame = v.CFrame,
                Size = v.Size
            };

            if not (splitPartsToSourcePart[v] or sourcePartToSplits[v]) then
                originalPartInfo[v] = v110;
            end;

            if v.Anchored then
                v106[v] = {};
                table.insert(v107, v110);
            elseif allCornersInsideTestBox(v104, v110) then
                u1.HideVoxel(v);
            end;
        end;
    end;

    while #v107 > 0 do
        v107 = {};

        for _, v in v107 do
            local v111 = v106[v.Part];
            local v112, v113, _ = dividePart(v, p103.VoxelSize);

            if v113 then
                local v114 = v104:CastBox(v112.CFrame, v112.Size);
                local v115 = v104:CastBox(v113.CFrame, v113.Size);

                if v114 then
                    if not allCornersInsideTestBox(v104, v112) then
                        table.insert(v107, v112);
                    end;
                else
                    table.insert(v111, v112);
                end;

                if v115 then
                    if not allCornersInsideTestBox(v104, v113) then
                        table.insert(v107, v113);
                    end;
                else
                    table.insert(v111, v113);
                end;
            elseif not allCornersInsideTestBox(v104, v) and (v104:CastBox(v.CFrame, v.Size) and v105) then
                v.Final = true;
                table.insert(v111, v);
            end;
        end;
    end;

    render(v106, true, v108, v109, p103);

    return v108, v109;
end;

function u1.DeleteRadius(p116, p117, p118) -- Line: 611
    -- upvalues: u1 (copy), allCornersInsideTestSphere (copy), dividePart (copy), script_RegionModule (copy), render (copy)
    if typeof(p116) == "table" then
        error("expected \'.\' to call DeleteRadius (used \':\')");
    end;

    local PartBoundsInRadius = workspace:GetPartBoundsInRadius(p116, p117, p118.psbuilt or u1.overlapParams);
    local originalPartInfo = u1.originalPartInfo;
    local splitPartsToSourcePart = u1.splitPartsToSourcePart;
    local sourcePartToSplits = u1.sourcePartToSplits;
    local v119 = not p118.DontSimulate;
    local v120 = {};
    local v121 = {};
    local v122 = {};
    local v123 = {};

    for _, v in PartBoundsInRadius do
        if v:IsDescendantOf(u1.currentMap) and v:GetAttribute("Destructible") and (not table.find(p118.Blacklist or {}, v) and v.Shape == Enum.PartType.Block) then
            local v124 = {
                OwnedPart = v,
                Part = v,
                CFrame = v.CFrame,
                Size = v.Size
            };

            if not (splitPartsToSourcePart[v] or sourcePartToSplits[v]) then
                originalPartInfo[v] = v124;
            end;

            if v.Anchored then
                v120[v] = {};
                table.insert(v121, v124);
            elseif allCornersInsideTestSphere(p116, p117, v124) then
                u1.HideVoxel(v);
            end;
        end;
    end;

    while #v121 > 0 do
        v121 = {};

        for _, v in v121 do
            local v125 = v120[v.Part];
            local v126, v127, _ = dividePart(v, p118.VoxelSize);

            if v127 then
                local v128 = script_RegionModule.BoxSphereCollision(v126.CFrame, v126.Size, p116, p117);
                local v129 = script_RegionModule.BoxSphereCollision(v127.CFrame, v127.Size, p116, p117);

                if v128 then
                    if not allCornersInsideTestSphere(p116, p117, v126) then
                        table.insert(v121, v126);
                    end;
                else
                    table.insert(v125, v126);
                end;

                if v129 then
                    if not allCornersInsideTestSphere(p116, p117, v127) then
                        table.insert(v121, v127);
                    end;
                else
                    table.insert(v125, v127);
                end;
            elseif not allCornersInsideTestSphere(p116, p117, v) and (script_RegionModule.BoxSphereCollision(v.CFrame, v.Size, p116, p117) and v119) then
                v.Final = true;
                table.insert(v125, v);
            end;
        end;
    end;

    render(v120, true, v122, v123, p118);

    return v122, v123;
end;

function u1.HideVoxel(p130, p131) -- Line: 688
    -- upvalues: u1 (copy), CFrame_new_ret (copy)
    local sourcePartToSplits = u1.sourcePartToSplits;
    local splitPartsToSourcePart = u1.splitPartsToSourcePart;

    if sourcePartToSplits[p130] then
        p130.Anchored = true;
        p130.CFrame = CFrame_new_ret;

        return;
    end;

    local v132 = splitPartsToSourcePart[p130];

    if not v132 then
        return;
    end;

    local v133 = sourcePartToSplits[v132];
    local v134 = v132.Material.Name .. tostring(v132.Color) .. v132.Transparency;
    local v135 = u1.caches[v134];

    if p131 then
        local OwnedPart = p131.OwnedPart;
        OwnedPart.Anchored = true;
        OwnedPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
        OwnedPart.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
        v135:Return(p130);
        p131.OwnedPart = nil;

        return;
    end;

    for i, v in v133 do
        if i ~= "LastCut" then
            for _, v2 in v do
                local OwnedPart = v2.OwnedPart;

                if OwnedPart == p130 then
                    splitPartsToSourcePart[OwnedPart] = nil;
                    OwnedPart.Anchored = true;
                    OwnedPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
                    OwnedPart.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
                    v135:Return(OwnedPart);
                    v2.OwnedPart = nil;
                    break;
                end;
            end;
        end;
    end;
end;

task.spawn(function() -- Line: 730
    -- upvalues: u1 (copy), areAnyPlayersInBox (copy), restorePart (copy)
    local sourcePartToSplits = u1.sourcePartToSplits;
    local originalPartInfo = u1.originalPartInfo;

    while true do
        task.wait(1);
        local v136 = {};
        local v137 = {};

        for i, v in sourcePartToSplits do
            if os.clock() - v.LastCut >= u1.CleanupTime then
                local v138 = originalPartInfo[i];

                if v138 and not areAnyPlayersInBox(i.Size, v138.CFrame) then
                    local v139 = restorePart(i);

                    if v139 then
                        table.insert(v136, i);
                        table.insert(v137, v139);
                    end;
                end;
            end;
        end;

        if #v136 > 0 then
            workspace:BulkMoveTo(v136, v137, Enum.BulkMoveMode.FireCFrameChanged);
        end;
    end;
end);

return u1;