-- ModuleScript: EffectOutlineRim
-- Path: ReplicatedStorage/Resources/Shinji/OrbEvent/VoidEmitter/EffectOutlineRim

-- Decompiled with Potassium's decompiler.

local AssetService = game:GetService("AssetService");
local EffectMath = require(script.Parent.EffectMath);
local Get = require(script.Parent.Runtime.Attributes).Get;
local u1 = {
    Kit = nil,
    Defaults = {
        Thickness = 0.05,
        Push = 0.6,
        Rotation = Vector3.new(0, -5, 0),
        Transparency = 0,
        ColorCycle = 2.5,
        Color = ColorSequence.new(Color3.new(1, 1, 1)),
        Material = Enum.Material.Neon
    }
};
local Defaults = u1.Defaults;
local u2 = {
    Head = Enum.BodyPart.Head,
    Torso = Enum.BodyPart.Torso,
    ["Left Arm"] = Enum.BodyPart.LeftArm,
    ["Right Arm"] = Enum.BodyPart.RightArm,
    ["Left Leg"] = Enum.BodyPart.LeftLeg,
    ["Right Leg"] = Enum.BodyPart.RightLeg
};
local u3 = {};

local function settings(p4) -- Line: 25
    -- upvalues: Get (copy), EffectMath (copy), Defaults (copy)
    local v5 = Get(p4, "Material");
    local v6 = EffectMath.Vector(p4, "Rotation", Defaults.Rotation);
    local v7 = {
        thickness = EffectMath.Number(p4, "Thickness", Defaults.Thickness),
        push = EffectMath.Number(p4, "Push", Defaults.Push),
        turn = CFrame.Angles(math.rad(v6.X), math.rad(v6.Y), (math.rad(v6.Z))),
        transparency = EffectMath.Number(p4, "Transparency", Defaults.Transparency),
        color = EffectMath.Gradient(p4, "Color", Defaults.Color, "ColorA", "ColorB"),
        cycle = math.max(0.01, EffectMath.Number(p4, "ColorCycle", Defaults.ColorCycle))
    };

    if typeof(v5) ~= "EnumItem" or (v5.EnumType ~= Enum.Material or not v5) then
        v5 = Defaults.Material;
    end;

    v7.material = v5;

    return v7;
end;

local function convertedMesh(p8) -- Line: 40
    -- upvalues: u3 (copy), AssetService (copy)
    local v9 = u3[p8];

    if v9 == nil then
        local success, result = pcall(AssetService.CreateMeshPartAsync, AssetService, p8, {
            CollisionFidelity = Enum.CollisionFidelity.Box
        });
        v9 = success and result and result or false;
        u3[p8] = v9;
    end;

    return v9 and v9:Clone() or nil;
end;

local function characterMeshes(p10) -- Line: 50
    local v11 = {};
    local v12 = p10:IsA("Model") and p10 and p10 or p10:FindFirstAncestorOfClass("Model");

    if not v12 then
        return v11;
    end;

    for _, child in v12:GetChildren() do
        if child:IsA("CharacterMesh") and child.MeshId ~= 0 then
            v11[child.BodyPart] = "rbxassetid://" .. child.MeshId;
        end;
    end;

    return v11;
end;

local function shapeKeyOf(p13) -- Line: 60
    if not p13 then
        return nil;
    end;

    if p13:IsA("SpecialMesh") then
        return "SpecialMesh|" .. p13.MeshType.Name .. "|" .. p13.MeshId;
    end;

    return p13.ClassName;
end;

local function makeEntry(p14, p15, p16) -- Line: 66
    -- upvalues: u2 (copy), convertedMesh (copy)
    local v17 = p14:FindFirstChildWhichIsA("DataModelMesh");
    local v18;

    if v17 then
        if v17:IsA("SpecialMesh") then
            v18 = "SpecialMesh|" .. v17.MeshType.Name .. "|" .. v17.MeshId;
        else
            v18 = v17.ClassName;
        end;
    else
        v18 = nil;
    end;

    local v19;

    if v17 then
        v19 = v17.Scale;
    else
        v19 = v17;
    end;

    local v20;

    if v17 then
        v20 = v17.Offset;
    else
        v20 = v17;
    end;

    local Archivable = p14.Archivable;

    if not Archivable then
        p14.Archivable = true;
    end;

    local v21 = p14:Clone();

    if not Archivable then
        p14.Archivable = false;
    end;

    if not v21 then
        return nil;
    end;

    local v22 = Vector3.new(0, 0, 0);
    local v23 = nil;
    local v24 = nil;

    for _, child in v21:GetChildren() do
        if not child:IsA("DataModelMesh") then
            child:Destroy();
        end;
    end;

    local v25 = v21:FindFirstChildWhichIsA("SpecialMesh");
    local v26;

    if v25 and v25.MeshType == Enum.MeshType.FileMesh then
        v26 = v25.MeshId or nil;
    else
        v26 = nil;
    end;

    local v27 = v25 and (v25.Scale or Vector3.new(1, 1, 1)) or Vector3.new(1, 1, 1);
    local v28 = u2[p14.Name];

    if v28 and (p15[v28] and v21.ClassName == "Part") then
        v26 = p15[v28];
        v27 = Vector3.new(1, 1, 1);
    end;

    local v29;

    if v26 and v26 ~= "" then
        v29 = convertedMesh(v26);

        if v29 then
            v29.Size = v29.MeshSize * v27;
            v22 = v25 and v25.Offset or Vector3.new(0, 0, 0);
            v23 = v29.Size;
            v24 = v29.MeshSize;
            v21:Destroy();
            v25 = nil;
        else
            v29 = v21;
        end;
    else
        v29 = v21;
    end;

    if v25 then
        v25.TextureId = "";
        v25.VertexColor = Vector3.new(1, 1, 1);
    end;

    if v29:IsA("MeshPart") then
        v29.TextureID = "";
    elseif v29:IsA("UnionOperation") then
        v29.UsePartColor = true;
    end;

    v29.Name = p14.Name;
    v29.Anchored = true;
    v29.CanCollide = false;
    v29.CanQuery = false;
    v29.CanTouch = false;
    v29.CastShadow = false;
    v29.Locked = true;
    v29.Archivable = false;
    v29.Material = p16.material;
    v29.Transparency = 1;

    if not (v25 and (v25.MeshType == Enum.MeshType.FileMesh and v25)) then
        v25 = nil;
    end;

    local v30 = v28 and p15[v28] or nil;
    local v31 = {
        part = v29,
        offset = CFrame.new(v22),
        baseSize = v23,
        mesh = v25,
        baseScale = v25 and (v25.Scale or Vector3.new(1, 1, 1)) or Vector3.new(1, 1, 1),
        shapedBy = v17,
        shapeKey = v18,
        bodyMesh = v30
    };
    local v32;

    if v30 or not v24 then
        v32 = nil;
    else
        v32 = v24;
    end;

    v31.meshSize = v32;
    local v33;

    if v24 or v25 then
        v33 = nil;
    else
        v33 = v29:FindFirstChildWhichIsA("DataModelMesh") or nil;
    end;

    v31.copiedMesh = v33;
    v31.srcScale = v19;
    v31.srcOffset = v20;

    return v31;
end;

local u34 = nil;

local function targetOf(p35) -- Line: 115
    -- upvalues: u1 (copy)
    local v36 = u1.Kit.Target(p35);

    if v36 == workspace then
        v36 = p35.Parent;
    end;

    if v36 and v36:IsA("Attachment") then
        v36 = v36.Parent;
    end;

    if v36 and (v36 ~= workspace and v36 ~= game) then
        return v36;
    end;

    return nil;
end;

function u1.Create(u37) -- Line: 123
    -- upvalues: u1 (copy), settings (copy), EffectMath (copy), u34 (ref), characterMeshes (copy), u2 (copy), makeEntry (copy)
    local Model = Instance.new("Model");
    Model.Name = "OutlineRim";
    Model.Parent = u37.folder;
    u37.holder = Model;
    local source = u37.source;
    local u38 = u1.Kit.Target(source);

    if u38 == workspace then
        u38 = source.Parent;
    end;

    if u38 and u38:IsA("Attachment") then
        u38 = u38.Parent;
    end;

    if not (u38 and (u38 ~= workspace and u38 ~= game)) then
        u38 = nil;
    end;

    local u39 = {
        count = 0,
        config = settings(u37.source),
        entries = {},
        hidden = {},
        target = u38
    };
    u37.outlineRim = u39;
    EffectMath.OnRender(u39, function() -- Line: 131
        -- upvalues: u34 (ref), u37 (copy), u39 (copy)
        return u34(u37, u39);
    end);

    if not u38 then
        return;
    end;

    local u40 = characterMeshes(u38);

    local function sameShape(p41, p42) -- Line: 134
        -- upvalues: u2 (ref), u40 (ref)
        local v43 = u2[p42.Name];
        local v44 = p42:FindFirstChildWhichIsA("DataModelMesh");
        local v45;

        if p41.shapedBy == v44 then
            v45 = false;
            local shapeKey = p41.shapeKey;
            local v46;

            if v44 then
                if v44:IsA("SpecialMesh") then
                    v46 = "SpecialMesh|" .. v44.MeshType.Name .. "|" .. v44.MeshId;
                else
                    v46 = v44.ClassName;
                end;
            else
                v46 = nil;
            end;

            if shapeKey == v46 then
                v45 = p41.bodyMesh == (v43 and u40[v43] or nil);
            end;
        else
            v45 = false;
        end;

        return v45;
    end;

    local function drop(p47) -- Line: 139
        -- upvalues: u39 (copy)
        local v48 = u39.hidden[p47];

        if v48 then
            v48:Disconnect();
            u39.hidden[p47] = nil;
        end;

        local v49 = u39.entries[p47];

        if v49 == nil then
            return;
        end;

        u39.entries[p47] = nil;
        local v50 = u39;
        v50.count = v50.count - 1;

        if v49 then
            v49.part:Destroy();
        end;
    end;

    local function u66(u51) -- Line: 149
        -- upvalues: u39 (copy), Model (copy), u37 (copy), u66 (ref), makeEntry (ref), u40 (ref), u2 (ref)
        if u39.entries[u51] ~= nil or (u39.hidden[u51] or not (u51:IsA("BasePart") and (u51.Name ~= "HumanoidRootPart" and not u51:IsDescendantOf(Model)))) then
            return;
        end;

        if u51.Transparency >= 1 then
            u39.hidden[u51] = u51:GetPropertyChangedSignal("Transparency"):Connect(function() -- Line: 153
                -- upvalues: u51 (copy), u37 (ref), u39 (ref), u66 (ref)
                if u51.Transparency >= 1 or u37.outlineRim ~= u39 then
                    return;
                end;

                local v52 = u39.hidden[u51];
                u39.hidden[u51] = nil;

                if v52 then
                    v52:Disconnect();
                end;

                u66(u51);
            end);

            return;
        end;

        if u39.count >= 120 then
            return;
        end;

        local v53 = u39;
        v53.count = v53.count + 1;
        u39.entries[u51] = false;
        task.spawn(function() -- Line: 165
            -- upvalues: makeEntry (ref), u51 (copy), u40 (ref), u39 (ref), u37 (ref), Model (ref), u2 (ref), u66 (ref)
            local v54 = makeEntry(u51, u40, u39.config);
            local v55 = u39.entries[u51] == false;

            if not v54 then
                if v55 then
                    u39.entries[u51] = nil;
                    local v56 = u39;
                    v56.count = v56.count - 1;
                end;

                return;
            end;

            if u37.outlineRim ~= u39 or not (Model.Parent and v55) then
                v54.part:Destroy();

                return;
            end;

            u39.entries[u51] = v54;
            local v57 = u51;
            local v58 = u2[v57.Name];
            local v59 = v57:FindFirstChildWhichIsA("DataModelMesh");
            local v60;

            if v54.shapedBy == v59 then
                v60 = false;
                local shapeKey = v54.shapeKey;
                local v61;

                if v59 then
                    if v59:IsA("SpecialMesh") then
                        v61 = "SpecialMesh|" .. v59.MeshType.Name .. "|" .. v59.MeshId;
                    else
                        v61 = v59.ClassName;
                    end;
                else
                    v61 = nil;
                end;

                if shapeKey == v61 then
                    v60 = v54.bodyMesh == (v58 and u40[v58] or nil);
                end;
            else
                v60 = false;
            end;

            if v60 then
                v54.part.Material = u39.config.material;
                v54.part.Parent = Model;

                return;
            end;

            local v62 = u51;
            local v63 = u39.hidden[v62];

            if v63 then
                v63:Disconnect();
                u39.hidden[v62] = nil;
            end;

            local v64 = u39.entries[v62];

            if v64 ~= nil then
                u39.entries[v62] = nil;
                local v65 = u39;
                v65.count = v65.count - 1;

                if v64 then
                    v64.part:Destroy();
                end;
            end;

            u66(u51);
        end);
    end;

    local function reshape(p67) -- Line: 179
        -- upvalues: u37 (copy), u39 (copy), u2 (ref), u40 (ref), u66 (ref)
        if u37.outlineRim ~= u39 or not p67 then
            return;
        end;

        local v68 = u39.entries[p67];

        if v68 then
            local v69 = u2[p67.Name];
            local v70 = p67:FindFirstChildWhichIsA("DataModelMesh");
            local v71;

            if v68.shapedBy == v70 then
                v71 = false;
                local shapeKey = v68.shapeKey;
                local v72;

                if v70 then
                    if v70:IsA("SpecialMesh") then
                        v72 = "SpecialMesh|" .. v70.MeshType.Name .. "|" .. v70.MeshId;
                    else
                        v72 = v70.ClassName;
                    end;
                else
                    v72 = nil;
                end;

                if shapeKey == v72 then
                    v71 = v68.bodyMesh == (v69 and u40[v69] or nil);
                end;
            else
                v71 = false;
            end;

            if not v71 then
                local v73 = u39.hidden[p67];

                if v73 then
                    v73:Disconnect();
                    u39.hidden[p67] = nil;
                end;

                local v74 = u39.entries[p67];

                if v74 ~= nil then
                    u39.entries[p67] = nil;
                    local v75 = u39;
                    v75.count = v75.count - 1;

                    if v74 then
                        v74.part:Destroy();
                    end;
                end;

                u66(p67);
            end;
        end;
    end;

    local u76 = {};

    local function watchMesh(u77) -- Line: 187
        -- upvalues: u76 (copy), reshape (copy)
        if u76[u77] then
            return;
        end;

        u76[u77] = u77.Changed:Connect(function(p78) -- Line: 189
            -- upvalues: reshape (ref), u77 (copy)
            if p78 == "MeshId" or p78 == "MeshType" then
                task.defer(reshape, u77.Parent);
            end;
        end);
    end;

    local function meshChanged(p79) -- Line: 193
        -- upvalues: reshape (copy), u37 (copy), u39 (copy), u40 (ref), characterMeshes (ref), u38 (copy), u2 (ref), u66 (ref)
        if p79:IsA("DataModelMesh") then
            task.defer(reshape, p79.Parent);

            return;
        end;

        if p79:IsA("CharacterMesh") then
            task.defer(function() -- Line: 197
                -- upvalues: u37 (ref), u39 (ref), u40 (ref), characterMeshes (ref), u38 (ref), u2 (ref), u66 (ref)
                if u37.outlineRim ~= u39 then
                    return;
                end;

                u40 = characterMeshes(u38);
                local v80 = {};

                for i in u39.entries do
                    if u2[i.Name] then
                        table.insert(v80, i);
                    end;
                end;

                for _, v in v80 do
                    if u37.outlineRim == u39 then
                        if v then
                            local v81 = u39.entries[v];

                            if v81 then
                                local v82 = u2[v.Name];
                                local v83 = v:FindFirstChildWhichIsA("DataModelMesh");
                                local v84;

                                if v81.shapedBy == v83 then
                                    v84 = false;
                                    local shapeKey = v81.shapeKey;
                                    local v85;

                                    if v83 then
                                        if v83:IsA("SpecialMesh") then
                                            v85 = "SpecialMesh|" .. v83.MeshType.Name .. "|" .. v83.MeshId;
                                        else
                                            v85 = v83.ClassName;
                                        end;
                                    else
                                        v85 = nil;
                                    end;

                                    if shapeKey == v85 then
                                        v84 = v81.bodyMesh == (v82 and u40[v82] or nil);
                                    end;
                                else
                                    v84 = false;
                                end;

                                if not v84 then
                                    local v86 = u39.hidden[v];

                                    if v86 then
                                        v86:Disconnect();
                                        u39.hidden[v] = nil;
                                    end;

                                    local v87 = u39.entries[v];

                                    if v87 ~= nil then
                                        u39.entries[v] = nil;
                                        local v88 = u39;
                                        v88.count = v88.count - 1;

                                        if v87 then
                                            v87.part:Destroy();
                                        end;
                                    end;

                                    u66(v);
                                end;
                            end;
                        end;
                    end;
                end;
            end);
        end;
    end;

    u66(u38);

    for _, descendant in u38:GetDescendants() do
        u66(descendant);

        if descendant:IsA("DataModelMesh") then
            if not u76[descendant] then
                u76[descendant] = descendant.Changed:Connect(function(p89) -- Line: 189
                    -- upvalues: reshape (copy), descendant (copy)
                    if p89 == "MeshId" or p89 == "MeshType" then
                        task.defer(reshape, descendant.Parent);
                    end;
                end);
            end;
        end;
    end;

    local v90 = u38:IsA("Model") and u38 and u38 or u38:FindFirstAncestorOfClass("Model");
    local u98 = { u38.DescendantAdded:Connect(function(u91) -- Line: 213
            -- upvalues: u37 (copy), u39 (copy), u66 (ref), u76 (copy), reshape (copy), meshChanged (copy)
            if u37.outlineRim ~= u39 then
                return;
            end;

            u66(u91);

            if u91:IsA("DataModelMesh") and not u76[u91] then
                u76[u91] = u91.Changed:Connect(function(p92) -- Line: 189
                    -- upvalues: reshape (ref), u91 (copy)
                    if p92 == "MeshId" or p92 == "MeshType" then
                        task.defer(reshape, u91.Parent);
                    end;
                end);
            end;

            meshChanged(u91);
        end), u38.DescendantRemoving:Connect(function(p93) -- Line: 219
            -- upvalues: u39 (copy), u76 (copy), reshape (copy), meshChanged (copy)
            local v94 = u39.hidden[p93];

            if v94 then
                v94:Disconnect();
                u39.hidden[p93] = nil;
            end;

            local v95 = u39.entries[p93];

            if v95 ~= nil then
                u39.entries[p93] = nil;
                local v96 = u39;
                v96.count = v96.count - 1;

                if v95 then
                    v95.part:Destroy();
                end;
            end;

            local v97 = u76[p93];

            if v97 then
                v97:Disconnect();
                u76[p93] = nil;
            end;

            if p93:IsA("DataModelMesh") then
                for i, v in u39.entries do
                    if v and v.shapedBy == p93 then
                        task.defer(reshape, i);
                    end;
                end;
            end;

            meshChanged(p93);
        end) };

    if v90 and v90 ~= u38 then
        table.insert(u98, v90.ChildAdded:Connect(function(p99) -- Line: 232
            -- upvalues: meshChanged (copy)
            if p99:IsA("CharacterMesh") then
                meshChanged(p99);
            end;
        end));
        table.insert(u98, v90.ChildRemoved:Connect(function(p100) -- Line: 233
            -- upvalues: meshChanged (copy)
            if p100:IsA("CharacterMesh") then
                meshChanged(p100);
            end;
        end));
    end;

    Model.Destroying:Connect(function() -- Line: 235
        -- upvalues: u98 (copy), u39 (copy), u76 (copy)
        for _, v in u98 do
            v:Disconnect();
        end;

        for _, v in u39.hidden do
            v:Disconnect();
        end;

        for _, v in u76 do
            v:Disconnect();
        end;

        table.clear(u39.hidden);
        table.clear(u76);
    end);
end;

function u1.Update(p101, p102, p103) -- Line: 244
    -- upvalues: u1 (copy), settings (copy)
    local outlineRim = p101.outlineRim;

    if not outlineRim then
        return;
    end;

    local source = p101.source;
    local v104 = u1.Kit.Target(source);

    if v104 == workspace then
        v104 = source.Parent;
    end;

    if v104 and v104:IsA("Attachment") then
        v104 = v104.Parent;
    end;

    if not (v104 and (v104 ~= workspace and v104 ~= game)) then
        v104 = nil;
    end;

    if v104 ~= outlineRim.target then
        p101.holder:Destroy();
        u1.Create(p101);
        outlineRim = p101.outlineRim;
    end;

    local config = outlineRim.config;

    if p103 then
        local v105 = settings(p101.source);
        outlineRim.config = v105;

        if v105.material ~= config.material or v105.thickness ~= config.thickness then
            for _, v in outlineRim.entries do
                if v then
                    v.part.Material = v105.material;
                    v.lastSize = nil;
                end;
            end;
        end;
    end;
end;

u34 = function(p106, p107) -- Line: 266
    -- upvalues: EffectMath (copy)
    if p106.outlineRim ~= p107 then
        return false;
    end;

    local config = p107.config;
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if not workspace_CurrentCamera then
        return true;
    end;

    local Position = workspace_CurrentCamera.CFrame.Position;
    local v108 = (math.sin(p106.realAge * 3.141592653589793 * 2 / config.cycle) + 1) * 0.5;
    local v109 = EffectMath.ColorAt(config.color, v108);

    for i, v in p107.entries do
        if v then
            local part = v.part;

            if i.Parent and (i.Transparency < 1 and i.LocalTransparencyModifier < 1) then
                if v.shown ~= config.transparency then
                    v.shown = config.transparency;
                    part.Transparency = config.transparency;
                end;

                local shapedBy = v.shapedBy;

                if shapedBy and not (v.bodyMesh or shapedBy.Scale == v.srcScale and shapedBy.Offset == v.srcOffset) then
                    local Offset = shapedBy.Offset;
                    v.srcScale = shapedBy.Scale;
                    v.srcOffset = Offset;

                    if v.meshSize then
                        v.baseSize = v.meshSize * shapedBy.Scale;
                        v.offset = CFrame.new(shapedBy.Offset);
                    elseif v.mesh then
                        v.baseScale = shapedBy.Scale;
                        v.mesh.Offset = shapedBy.Offset;
                    elseif v.copiedMesh then
                        v.copiedMesh.Scale = shapedBy.Scale;
                        v.copiedMesh.Offset = shapedBy.Offset;
                    end;

                    v.lastSize = nil;
                end;

                local v110 = v.baseSize or i.Size;

                if v110 ~= v.lastSize then
                    v.lastSize = v110;
                    local v111 = v110 + Vector3.new(1, 1, 1) * config.thickness;
                    part.Size = v111;

                    if v.mesh then
                        local mesh = v.mesh;
                        local baseScale = v.baseScale;
                        local v112 = v111.X / math.max(v110.X, 0.05);
                        local v113 = v111.Y / math.max(v110.Y, 0.05);
                        local v114 = v111.Z / math.max(v110.Z, 0.05);
                        mesh.Scale = baseScale * Vector3.new(v112, v113, v114);
                    elseif v.copiedMesh then
                        v.copiedMesh.Scale = (v110 * (v.srcScale or Vector3.new(1, 1, 1)) + Vector3.new(1, 1, 1) * config.thickness) / part.Size;
                    end;
                end;

                local v115 = i.CFrame * v.offset;
                local v116 = i.Position - Position;

                if v116.Magnitude > 0 then
                    v115 = v115 + v116.Unit * config.push or v115;
                end;

                part.CFrame = v115 * config.turn;

                if v.tint ~= v109 then
                    v.tint = v109;
                    part.Color = v109;
                end;
            elseif v.shown ~= 1 then
                v.shown = 1;
                part.Transparency = 1;
            end;
        end;
    end;

    return true;
end;

return u1;