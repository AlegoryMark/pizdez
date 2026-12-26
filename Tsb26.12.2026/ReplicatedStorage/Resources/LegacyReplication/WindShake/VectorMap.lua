-- ModuleScript: VectorMap
-- Path: ReplicatedStorage/Resources/LegacyReplication/WindShake/VectorMap

-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;
local u2 = -1;
local CFrame_identity = CFrame.identity;
local CFrame_identity2 = CFrame.identity;

function u1.new(p3: number?) -- Line: 12
    -- upvalues: u1 (copy)
    return setmetatable({
        _voxelSize = p3 or 50,
        _voxels = {},
        _columns = {}
    }, u1);
end;

function u1._debugDrawVoxel(p4: table, p5: vector) -- Line: 20
    local Part = Instance.new("Part");
    Part.Name = tostring(p5);
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(1, 1, 1) * p4._voxelSize;
    Part.Position = p5 * p4._voxelSize + Vector3.new(1, 1, 1) * (p4._voxelSize / 2);
    Part.Parent = workspace;
    local SelectionBox = Instance.new("SelectionBox");
    SelectionBox.Color3 = Color3.new(0, 0, 1);
    SelectionBox.Adornee = Part;
    SelectionBox.Parent = Part;
    task.delay(0.03333333333333333, Part.Destroy, Part);
end;

function u1.AddObject(p6: table, p7: vector, p8: any) -- Line: 38
    local ClassName = p8.ClassName;
    local _voxelSize = p6._voxelSize;
    local math_floor_ret = math.floor(p7.X / _voxelSize);
    local math_floor_ret2 = math.floor(p7.Y / _voxelSize);
    local math_floor_ret3 = math.floor(p7.Z / _voxelSize);
    local Vector3_new_ret = Vector3.new(math_floor_ret, math_floor_ret2, math_floor_ret3);
    local v9 = p6._voxels[Vector3_new_ret];

    if v9 ~= nil then
        if v9[ClassName] == nil then
            v9[ClassName] = { p8 };

            return Vector3_new_ret;
        end;

        table.insert(v9[ClassName], p8);

        return Vector3_new_ret;
    end;

    p6._voxels[Vector3_new_ret] = {
        [ClassName] = { p8 }
    };
    local Vector3_new_ret2 = Vector3.new(Vector3_new_ret.X, Vector3_new_ret.Y, 0);
    p6._columns[Vector3_new_ret2] = (p6._columns[Vector3_new_ret2] or 0) + 1;

    return Vector3_new_ret;
end;

function u1.RemoveObject(p10: table, p11: vector, p12: any) -- Line: 65
    local v13 = p10._voxels[p11];

    if v13 == nil then
        return;
    end;

    local ClassName = p12.ClassName;

    if v13[ClassName] == nil then
        return;
    end;

    local v14 = v13[ClassName];

    for i, v in v14 do
        if v == p12 then
            local v15 = #v14;
            v14[i] = v14[v15];
            v14[v15] = nil;
            break;
        end;
    end;

    if #v14 == 0 then
        v13[ClassName] = nil;

        if next(v13) == nil then
            p10._voxels[p11] = nil;
            local Vector3_new_ret = Vector3.new(p11.X, p11.Y, 0);
            local v16 = (p10._columns[Vector3_new_ret] or 1) - 1;

            if v16 <= 0 then
                v16 = nil;
            end;

            p10._columns[Vector3_new_ret] = v16;
        end;
    end;
end;

function u1.GetVoxel(p17: table, p18: vector) -- Line: 102
    return p17._voxels[p18];
end;

local function visitVoxel(p19: any, p20: function) -- Line: 106
    for i, v in p19 do
        local v21 = i;

        for _, v2 in v do
            p20(v21, v2);
        end;
    end;
end;

function u1.ForEachObjectInRegion(p22: table, p23: vector, p24: vector, p25: function) -- Line: 114
    -- upvalues: visitVoxel (copy)
    local _voxelSize = p22._voxelSize;
    local _voxels = p22._voxels;
    local math_min_ret = math.min(p24.X, p23.X);
    local math_min_ret2 = math.min(p24.Y, p23.Y);
    local math_min_ret3 = math.min(p24.Z, p23.Z);
    local math_max_ret = math.max(p24.X, p23.X);
    local math_max_ret2 = math.max(p24.Y, p23.Y);
    local math_max_ret3 = math.max(p24.Z, p23.Z);

    for i = math.floor(math_min_ret / _voxelSize), math.floor(math_max_ret / _voxelSize) do
        local v26 = i;

        for i2 = math.floor(math_min_ret3 / _voxelSize), math.floor(math_max_ret3 / _voxelSize) do
            local v27 = i2;

            for i3 = math.floor(math_min_ret2 / _voxelSize), math.floor(math_max_ret2 / _voxelSize) do
                local v28 = _voxels[Vector3.new(v26, i3, v27)];
                local v29;

                if v28 then
                    visitVoxel(v28, p25);
                    v29 = i3;
                else
                    v29 = i3;
                end;
            end;
        end;
    end;
end;

local function isPointInView(p30: vector, p31, p32: number, p33: number, p34: number, p35: vector, p36: vector, p37: vector, p38: vector, p39: vector) -- Line: 134
    local v40 = p31 * p30;

    if p32 < v40.X or (v40.X < -p32 or (p33 < v40.Y or (v40.Y < -p33 or (p34 < v40.Z or v40.Z < -p34)))) then
        return false;
    end;

    local v41 = p30 - p35;

    return p36:Dot(v41) >= 0 and (p37:Dot(v41) <= 0 and (p38:Dot(v41) >= 0 and p39:Dot(v41) <= 0));
end;

function u1.ForEachObjectInView(p42: table, p43: userdata, p44: number, p45: function) -- Line: 173
    -- upvalues: u2 (ref), CFrame_identity (ref), CFrame_identity2 (ref), isPointInView (copy), visitVoxel (copy)
    local _voxelSize = p42._voxelSize;
    local _voxels = p42._voxels;
    local _columns = p42._columns;
    local CFrame2 = p43.CFrame;
    local Position = CFrame2.Position;
    local RightVector = CFrame2.RightVector;
    local UpVector = CFrame2.UpVector;
    local ViewportSize = p43.ViewportSize;

    if p44 ~= u2 then
        u2 = p44;
        CFrame_identity = CFrame.new(0, 0, -p44);
        CFrame_identity2 = CFrame.new(0, 0, -(p44 / 2));
    end;

    local v46 = p44 / 2;
    local math_rad_ret = math.rad((p43.FieldOfView + 5) / 2);
    local v47 = math.tan(math_rad_ret) * p44;
    local v48 = v47 * (ViewportSize.X / ViewportSize.Y);
    local v49 = CFrame2 * CFrame_identity;
    local v50 = v49 * Vector3.new(-v48, v47, 0);
    local v51 = v49 * Vector3.new(v48, v47, 0);
    local v52 = v49 * Vector3.new(-v48, -v47, 0);
    local v53 = v49 * Vector3.new(v48, -v47, 0);
    local X = v49.X;
    local Y = v49.Y;
    local Z = v49.Z;
    local v54 = (CFrame2 * CFrame_identity2):Inverse();
    local Unit = UpVector:Cross(v53 - Position).Unit;
    local Unit2 = UpVector:Cross(v52 - Position).Unit;
    local Unit3 = RightVector:Cross(Position - v51).Unit;
    local Unit4 = RightVector:Cross(Position - v53).Unit;
    local v55 = Position:Min(v50):Min(v51):Min(v52):Min(v53);
    local v56 = Position:Max(v50):Max(v51):Max(v52):Max(v53);
    local math_floor_ret = math.floor(v55.X / _voxelSize);
    local math_floor_ret2 = math.floor(v55.Y / _voxelSize);
    local math_floor_ret3 = math.floor(v55.Z / _voxelSize);
    local Vector3_new_ret = Vector3.new(math_floor_ret, math_floor_ret2, math_floor_ret3);
    local math_floor_ret4 = math.floor(v56.X / _voxelSize);
    local math_floor_ret5 = math.floor(v56.Y / _voxelSize);
    local math_floor_ret6 = math.floor(v56.Z / _voxelSize);
    local Vector3_new_ret2 = Vector3.new(math_floor_ret4, math_floor_ret5, math_floor_ret6);

    for i = Vector3_new_ret.X, Vector3_new_ret2.X do
        local v57 = i * _voxelSize;
        local math_clamp_ret = math.clamp(X, v57, v57 + _voxelSize);
        local v58 = i;

        for i2 = Vector3_new_ret.Y, Vector3_new_ret2.Y do
            local v59;

            if _columns[Vector3.new(v58, i2, 0)] then
                local v60 = i2 * _voxelSize;
                local math_clamp_ret2 = math.clamp(Y, v60, v60 + _voxelSize);
                v59 = i2;

                for i3 = Vector3_new_ret.Z, Vector3_new_ret2.Z do
                    local v61 = i3 * _voxelSize;
                    local math_clamp_ret3 = math.clamp(Z, v61, v61 + _voxelSize);

                    if isPointInView(Vector3.new(math_clamp_ret, math_clamp_ret2, math_clamp_ret3), v54, v48, v47, v46, Position, Unit, Unit2, Unit3, Unit4) then
                        local v62 = Vector3_new_ret.Z - 1;
                        local Z2 = Vector3_new_ret2.Z;
                        local v63 = i3;
                        local v64 = v63;
                        local v65 = v63;
                        v63 = v64;
                        v65 = v64;

                        while v64 <= Z2 do
                            local math_floor_ret7 = math.floor((v64 + Z2) / 2);
                            local math_clamp_ret4 = math.clamp(Z, math_floor_ret7 * _voxelSize, math_floor_ret7 * _voxelSize + _voxelSize);

                            if isPointInView(Vector3.new(math_clamp_ret, math_clamp_ret2, math_clamp_ret4), v54, v48, v47, v46, Position, Unit, Unit2, Unit3, Unit4) then
                                v64 = math_floor_ret7 + 1;
                            else
                                Z2 = math_floor_ret7 - 1;
                                math_floor_ret7 = v62;
                            end;

                            v62 = math_floor_ret7;
                        end;

                        for i4 = v63, v62 do
                            local v66 = _voxels[Vector3.new(v58, v59, i4)];
                            local v67;

                            if v66 then
                                visitVoxel(v66, p45);
                                v67 = i4;
                            else
                                v67 = i4;
                            end;
                        end;

                        break;
                    end;

                    local _ = i3;
                end;
            else
                v59 = i2;
            end;
        end;
    end;
end;

function u1.ClearAll(p68) -- Line: 297
    p68._voxels = {};
    p68._columns = {};
end;

return u1;