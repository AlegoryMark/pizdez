-- ModuleScript: Net
-- Path: ReplicatedStorage/Destruction/Net

-- Decompiled with Potassium's decompiler.

local u1 = {};

local function toQuat(p2) -- Line: 4
    local _, _, _, v3, v4, v5, v6, v7, v8, v9, v10, v11 = p2:GetComponents();
    local v12, v13, v14, v15;

    if -v11 < v7 and (-v3 < v11 and -v7 < v3) then
        v12 = 1 + v3 + v7 + v11;
        v13 = v10 - v8;
        v14 = v5 - v9;
        v15 = v6 - v4;
    elseif v7 < v3 and v11 < v3 then
        v12 = v10 - v8;
        v13 = 1 + v3 - v7 - v11;
        v14 = v6 + v4;
        v15 = v9 + v5;
    elseif v11 < v7 then
        v12 = v5 - v9;
        v13 = v6 + v4;
        v14 = 1 - v3 + v7 - v11;
        v15 = v10 + v8;
    else
        v12 = v6 - v4;
        v13 = v9 + v5;
        v14 = v10 + v8;
        v15 = 1 - v3 - v7 + v11;
    end;

    local math_sqrt_ret = math.sqrt(v12 * v12 + v13 * v13 + v14 * v14 + v15 * v15);

    return v13 / math_sqrt_ret, v14 / math_sqrt_ret, v15 / math_sqrt_ret, v12 / math_sqrt_ret;
end;

local function fromQuat(p16, p17, p18, p19, p20) -- Line: 20
    local v21 = p16 * p16;
    local v22 = p16 * p17;
    local v23 = p16 * p18;
    local v24 = p16 * p19;
    local v25 = p17 * p17;
    local v26 = p17 * p18;
    local v27 = p17 * p19;
    local v28 = p18 * p18;
    local v29 = p18 * p19;

    return CFrame.new(p20.X, p20.Y, p20.Z, 1 - 2 * (v25 + v28), 2 * (v22 - v29), 2 * (v23 + v27), 2 * (v22 + v29), 1 - 2 * (v21 + v28), 2 * (v26 - v24), 2 * (v23 - v27), 2 * (v26 + v24), 1 - 2 * (v21 + v25));
end;

local function writeV3(p30, p31, p32) -- Line: 30
    buffer.writef32(p30, p31, p32.X);
    buffer.writef32(p30, p31 + 4, p32.Y);
    buffer.writef32(p30, p31 + 8, p32.Z);

    return p31 + 12;
end;

local function readV3(p33, p34) -- Line: 37
    local buffer_readf32_ret = buffer.readf32(p33, p34);
    local buffer_readf32_ret2 = buffer.readf32(p33, p34 + 4);
    local buffer_readf32_ret3 = buffer.readf32(p33, p34 + 8);

    return Vector3.new(buffer_readf32_ret, buffer_readf32_ret2, buffer_readf32_ret3), p34 + 12;
end;

local function writeCF(p35, p36, p37) -- Line: 41
    -- upvalues: toQuat (copy)
    local Position = p37.Position;
    buffer.writef32(p35, p36, Position.X);
    buffer.writef32(p35, p36 + 4, Position.Y);
    buffer.writef32(p35, p36 + 8, Position.Z);
    local v38 = p36 + 12;
    local v39, v40, v41, v42 = toQuat(p37);
    buffer.writef32(p35, v38, v39);
    buffer.writef32(p35, v38 + 4, v40);
    buffer.writef32(p35, v38 + 8, v41);
    buffer.writef32(p35, v38 + 12, v42);

    return v38 + 16;
end;

local function readCF(p43, p44) -- Line: 51
    -- upvalues: fromQuat (copy)
    local buffer_readf32_ret = buffer.readf32(p43, p44);
    local buffer_readf32_ret2 = buffer.readf32(p43, p44 + 4);
    local buffer_readf32_ret3 = buffer.readf32(p43, p44 + 8);
    local Vector3_new_ret = Vector3.new(buffer_readf32_ret, buffer_readf32_ret2, buffer_readf32_ret3);
    local v45 = p44 + 12;

    return fromQuat(buffer.readf32(p43, v45), buffer.readf32(p43, v45 + 4), buffer.readf32(p43, v45 + 8), buffer.readf32(p43, v45 + 12), Vector3_new_ret), v45 + 16;
end;

local u46 = {};

function u1.hash(p47) -- Line: 58
    -- upvalues: u46 (copy)
    local v48 = u46[p47];

    if v48 then
        return v48;
    end;

    local v49 = 0;

    for i = 1, #p47 do
        v49 = (v49 * 31 + string.byte(p47, i)) % 2147483647;
        local _ = i;
    end;

    u46[p47] = v49;

    return v49;
end;

function u1.encodeRequest(p50, p51, p52) -- Line: 81
    -- upvalues: toQuat (copy), u1 (copy)
    local v53 = p50.Shape == "Boxes" and 2 or (p50.Shape == "Box" and 1 or 0);
    local buffer_create_ret = buffer.create(29 + (v53 == 2 and #p50.Boxes * 40 + 2 or (v53 == 1 and 40 or 16)) + 2 + #p51 * 4 + #p52 * 18 + (p50.SturdyFloorY and 4 or 0) + (p50.Quiet and 32 or 0));
    local v54 = 0;
    buffer.writeu32(buffer_create_ret, v54, p50.Seq or 0);
    buffer.writeu8(buffer_create_ret, v54 + 4, (p50.Method == "Voxelize" and 1 or 0) + (p50.Gentle and 2 or 0) + (p50.SturdyFloorY and 4 or 0) + (p50.Quiet and 8 or 0) + (p50.Breach and 16 or 0));
    buffer.writeu8(buffer_create_ret, v54 + 5, v53);
    local v55 = 0;

    if p50.DontSimulate then
        v55 = v55 + 1;
    end;

    if p50.BlacklistY then
        v55 = v55 + 2;
    end;

    if p50.Floor then
        v55 = v55 + 4;
    end;

    if p50.Radial then
        v55 = v55 + 8;
    end;

    if p50.Burn then
        v55 = v55 + 16;
    end;

    if p50.Clean then
        v55 = v55 + 32;
    end;

    if p50.Mixed then
        v55 = v55 + 64;
    end;

    if p50.Char then
        v55 = v55 + 128;
    end;

    buffer.writeu8(buffer_create_ret, v54 + 6, v55);
    buffer.writef32(buffer_create_ret, v54 + 7, p50.VoxelSize or 0);
    buffer.writeu16(buffer_create_ret, v54 + 11, p50.MaxVoxels or 0);
    buffer.writef32(buffer_create_ret, v54 + 13, p50.BlacklistY or 0);
    local v56 = v54 + 17;
    local v57 = p50.Impulse or Vector3.new(0, 0, 0);
    buffer.writef32(buffer_create_ret, v56, v57.X);
    buffer.writef32(buffer_create_ret, v56 + 4, v57.Y);
    buffer.writef32(buffer_create_ret, v56 + 8, v57.Z);
    local v58 = v56 + 12;
    local v59;

    if v53 == 2 then
        buffer.writeu16(buffer_create_ret, v58, #p50.Boxes);
        v59 = v58 + 2;

        for _, v in p50.Boxes do
            local CFrame2 = v.CFrame;
            local Position = CFrame2.Position;
            buffer.writef32(buffer_create_ret, v59, Position.X);
            buffer.writef32(buffer_create_ret, v59 + 4, Position.Y);
            buffer.writef32(buffer_create_ret, v59 + 8, Position.Z);
            local v60 = v59 + 12;
            local v61, v62, v63, v64 = toQuat(CFrame2);
            buffer.writef32(buffer_create_ret, v60, v61);
            buffer.writef32(buffer_create_ret, v60 + 4, v62);
            buffer.writef32(buffer_create_ret, v60 + 8, v63);
            buffer.writef32(buffer_create_ret, v60 + 12, v64);
            local v65 = v60 + 16;
            local Size = v.Size;
            buffer.writef32(buffer_create_ret, v65, Size.X);
            buffer.writef32(buffer_create_ret, v65 + 4, Size.Y);
            buffer.writef32(buffer_create_ret, v65 + 8, Size.Z);
            v59 = v65 + 12;
        end;
    elseif v53 == 1 then
        local CFrame2 = p50.CFrame;
        local Position = CFrame2.Position;
        buffer.writef32(buffer_create_ret, v58, Position.X);
        buffer.writef32(buffer_create_ret, v58 + 4, Position.Y);
        buffer.writef32(buffer_create_ret, v58 + 8, Position.Z);
        local v66 = v58 + 12;
        local v67, v68, v69, v70 = toQuat(CFrame2);
        buffer.writef32(buffer_create_ret, v66, v67);
        buffer.writef32(buffer_create_ret, v66 + 4, v68);
        buffer.writef32(buffer_create_ret, v66 + 8, v69);
        buffer.writef32(buffer_create_ret, v66 + 12, v70);
        local v71 = v66 + 16;
        local Size = p50.Size;
        buffer.writef32(buffer_create_ret, v71, Size.X);
        buffer.writef32(buffer_create_ret, v71 + 4, Size.Y);
        buffer.writef32(buffer_create_ret, v71 + 8, Size.Z);
        v59 = v71 + 12;
    else
        local Position = p50.CFrame.Position;
        buffer.writef32(buffer_create_ret, v58, Position.X);
        buffer.writef32(buffer_create_ret, v58 + 4, Position.Y);
        buffer.writef32(buffer_create_ret, v58 + 8, Position.Z);
        local v72 = v58 + 12;
        buffer.writef32(buffer_create_ret, v72, p50.Radius);
        v59 = v72 + 4;
    end;

    buffer.writeu16(buffer_create_ret, v59, #p51);
    local v73 = v59 + 2;

    for _, v in p51 do
        local v74 = u1.hash(v);
        buffer.writeu32(buffer_create_ret, v73, v74);
        v73 = v73 + 4;
    end;

    for _, v in p52 do
        buffer.writeu32(buffer_create_ret, v73, v.UID);
        buffer.writeu16(buffer_create_ret, v73 + 4, v.Key + (v.Blocked and 32768 or 0));
        local v75 = v73 + 6;
        local Position = v.Position;
        buffer.writef32(buffer_create_ret, v75, Position.X);
        buffer.writef32(buffer_create_ret, v75 + 4, Position.Y);
        buffer.writef32(buffer_create_ret, v75 + 8, Position.Z);
        v73 = v75 + 12;
    end;

    if p50.SturdyFloorY then
        buffer.writef32(buffer_create_ret, v73, p50.SturdyFloorY);
        v73 = v73 + 4;
    end;

    if p50.Quiet then
        buffer.writeu32(buffer_create_ret, v73, (p50.Seed or 0) % 4294967296);
        local v76 = v73 + 4;
        local v77 = p50.Roll or CFrame.identity;
        local Position = v77.Position;
        buffer.writef32(buffer_create_ret, v76, Position.X);
        buffer.writef32(buffer_create_ret, v76 + 4, Position.Y);
        buffer.writef32(buffer_create_ret, v76 + 8, Position.Z);
        local v78 = v76 + 12;
        local v79, v80, v81, v82 = toQuat(v77);
        buffer.writef32(buffer_create_ret, v78, v79);
        buffer.writef32(buffer_create_ret, v78 + 4, v80);
        buffer.writef32(buffer_create_ret, v78 + 8, v81);
        buffer.writef32(buffer_create_ret, v78 + 12, v82);
        local _ = v78 + 16;
    end;

    return buffer_create_ret;
end;

function u1.decodeRequest(p83) -- Line: 157
    -- upvalues: fromQuat (copy)
    local v84 = {};
    local v85 = 0;
    v84.Seq = buffer.readu32(p83, v85);
    local buffer_readu8_ret = buffer.readu8(p83, v85 + 4);
    v84.Method = bit32.band(buffer_readu8_ret, 1) == 0 and "Delete" or "Voxelize";
    v84.Gentle = bit32.band(buffer_readu8_ret, 2) ~= 0;
    v84.Quiet = bit32.band(buffer_readu8_ret, 8) ~= 0 and true or nil;
    v84.Breach = bit32.band(buffer_readu8_ret, 16) ~= 0 and true or nil;
    local buffer_readu8_ret2 = buffer.readu8(p83, v85 + 5);
    v84.Shape = buffer_readu8_ret2 == 2 and "Boxes" or (buffer_readu8_ret2 == 1 and "Box" or "Sphere");
    local buffer_readu8_ret3 = buffer.readu8(p83, v85 + 6);
    v84.DontSimulate = bit32.band(buffer_readu8_ret3, 1) ~= 0;
    v84.Floor = bit32.band(buffer_readu8_ret3, 4) ~= 0;
    v84.Radial = bit32.band(buffer_readu8_ret3, 8) ~= 0;
    v84.Burn = bit32.band(buffer_readu8_ret3, 16) ~= 0;
    v84.Clean = bit32.band(buffer_readu8_ret3, 32) ~= 0;
    v84.Mixed = bit32.band(buffer_readu8_ret3, 64) ~= 0;
    v84.Char = bit32.band(buffer_readu8_ret3, 128) ~= 0;
    v84.VoxelSize = buffer.readf32(p83, v85 + 7);

    if v84.VoxelSize <= 0 then
        v84.VoxelSize = nil;
    end;

    v84.MaxVoxels = buffer.readu16(p83, v85 + 11);

    if v84.MaxVoxels == 0 then
        v84.MaxVoxels = nil;
    end;

    if bit32.band(buffer_readu8_ret3, 2) ~= 0 then
        v84.BlacklistY = buffer.readf32(p83, v85 + 13);
    end;

    local v86 = bit32.band(buffer_readu8_ret, 4) == 0 and 0 or 4;
    local v87 = bit32.band(buffer_readu8_ret, 8) == 0 and 0 or 32;
    local v88 = v85 + 17;
    local buffer_readf32_ret = buffer.readf32(p83, v88);
    local buffer_readf32_ret2 = buffer.readf32(p83, v88 + 4);
    local buffer_readf32_ret3 = buffer.readf32(p83, v88 + 8);
    local Vector3_new_ret = Vector3.new(buffer_readf32_ret, buffer_readf32_ret2, buffer_readf32_ret3);
    local v89 = v88 + 12;
    v84.Impulse = Vector3_new_ret;
    local v90;

    if buffer_readu8_ret2 == 2 then
        local buffer_readu16_ret = buffer.readu16(p83, v89);
        v90 = v89 + 2;
        local table_create_ret = table.create(buffer_readu16_ret);

        for i = 1, buffer_readu16_ret do
            local buffer_readf32_ret4 = buffer.readf32(p83, v90);
            local buffer_readf32_ret5 = buffer.readf32(p83, v90 + 4);
            local buffer_readf32_ret6 = buffer.readf32(p83, v90 + 8);
            local Vector3_new_ret2 = Vector3.new(buffer_readf32_ret4, buffer_readf32_ret5, buffer_readf32_ret6);
            local v91 = v90 + 12;
            local v92 = fromQuat(buffer.readf32(p83, v91), buffer.readf32(p83, v91 + 4), buffer.readf32(p83, v91 + 8), buffer.readf32(p83, v91 + 12), Vector3_new_ret2);
            local v93 = v91 + 16;
            local buffer_readf32_ret7 = buffer.readf32(p83, v93);
            local buffer_readf32_ret8 = buffer.readf32(p83, v93 + 4);
            local buffer_readf32_ret9 = buffer.readf32(p83, v93 + 8);
            local Vector3_new_ret3 = Vector3.new(buffer_readf32_ret7, buffer_readf32_ret8, buffer_readf32_ret9);
            v90 = v93 + 12;
            table_create_ret[i] = {
                CFrame = v92,
                Size = Vector3_new_ret3
            };
            local _ = i;
        end;

        v84.Boxes = table_create_ret;
        v84.CFrame = table_create_ret[1] and table_create_ret[1].CFrame or CFrame.identity;
        v84.Size = table_create_ret[1] and table_create_ret[1].Size or Vector3.new(0, 0, 0);
    elseif buffer_readu8_ret2 == 1 then
        local buffer_readf32_ret4 = buffer.readf32(p83, v89);
        local buffer_readf32_ret5 = buffer.readf32(p83, v89 + 4);
        local buffer_readf32_ret6 = buffer.readf32(p83, v89 + 8);
        local Vector3_new_ret2 = Vector3.new(buffer_readf32_ret4, buffer_readf32_ret5, buffer_readf32_ret6);
        local v94 = v89 + 12;
        local v95 = fromQuat(buffer.readf32(p83, v94), buffer.readf32(p83, v94 + 4), buffer.readf32(p83, v94 + 8), buffer.readf32(p83, v94 + 12), Vector3_new_ret2);
        local v96 = v94 + 16;
        v84.CFrame = v95;
        local buffer_readf32_ret7 = buffer.readf32(p83, v96);
        local buffer_readf32_ret8 = buffer.readf32(p83, v96 + 4);
        local buffer_readf32_ret9 = buffer.readf32(p83, v96 + 8);
        local Vector3_new_ret3 = Vector3.new(buffer_readf32_ret7, buffer_readf32_ret8, buffer_readf32_ret9);
        v90 = v96 + 12;
        v84.Size = Vector3_new_ret3;
    else
        local buffer_readf32_ret4 = buffer.readf32(p83, v89);
        local buffer_readf32_ret5 = buffer.readf32(p83, v89 + 4);
        local buffer_readf32_ret6 = buffer.readf32(p83, v89 + 8);
        local Vector3_new_ret2 = Vector3.new(buffer_readf32_ret4, buffer_readf32_ret5, buffer_readf32_ret6);
        local v97 = v89 + 12;
        v84.CFrame = CFrame.new(Vector3_new_ret2);
        v84.Radius = buffer.readf32(p83, v97);
        v90 = v97 + 4;
    end;

    local buffer_readu16_ret = buffer.readu16(p83, v90);
    local v98 = v90 + 2;
    local table_create_ret = table.create(buffer_readu16_ret);

    for i = 1, buffer_readu16_ret do
        table_create_ret[i] = buffer.readu32(p83, v98);
        v98 = v98 + 4;
        local _ = i;
    end;

    local v99 = {};

    while v98 + 18 + v86 + v87 <= buffer.len(p83) do
        local buffer_readu32_ret = buffer.readu32(p83, v98);
        local buffer_readu16_ret2 = buffer.readu16(p83, v98 + 4);
        local v100 = v98 + 6;
        local buffer_readf32_ret4 = buffer.readf32(p83, v100);
        local buffer_readf32_ret5 = buffer.readf32(p83, v100 + 4);
        local buffer_readf32_ret6 = buffer.readf32(p83, v100 + 8);
        local Vector3_new_ret2 = Vector3.new(buffer_readf32_ret4, buffer_readf32_ret5, buffer_readf32_ret6);
        v98 = v100 + 12;
        table.insert(v99, {
            UID = buffer_readu32_ret,
            KeyHash = table_create_ret[buffer_readu16_ret2 % 32768],
            Blocked = buffer_readu16_ret2 >= 32768,
            Position = Vector3_new_ret2
        });
    end;

    v84.Synced = v99;

    if v86 > 0 then
        v84.SturdyFloorY = buffer.readf32(p83, v98);
        v98 = v98 + 4;
    end;

    if v87 > 0 then
        v84.Seed = buffer.readu32(p83, v98);
        local v101 = v98 + 4;
        local buffer_readf32_ret4 = buffer.readf32(p83, v101);
        local buffer_readf32_ret5 = buffer.readf32(p83, v101 + 4);
        local buffer_readf32_ret6 = buffer.readf32(p83, v101 + 8);
        local Vector3_new_ret2 = Vector3.new(buffer_readf32_ret4, buffer_readf32_ret5, buffer_readf32_ret6);
        local v102 = v101 + 12;
        local v103 = fromQuat(buffer.readf32(p83, v102), buffer.readf32(p83, v102 + 4), buffer.readf32(p83, v102 + 8), buffer.readf32(p83, v102 + 12), Vector3_new_ret2);
        local _ = v102 + 16;
        v84.Roll = v103;
    end;

    return v84;
end;

function u1.encodeIds(p104) -- Line: 240
    local table_clone_ret = table.clone(p104);
    table.sort(table_clone_ret);
    local buffer_create_ret = buffer.create(#table_clone_ret * 5 + 2);
    buffer.writeu16(buffer_create_ret, 0, #table_clone_ret);
    local v105 = 0;
    local v106 = 2;

    for _, v in table_clone_ret do
        local v107 = v - v105;
        v105 = v;

        while v107 >= 128 do
            buffer.writeu8(buffer_create_ret, v106, v107 % 128 + 128);
            v107 = math.floor(v107 / 128);
            v106 = v106 + 1;
        end;

        buffer.writeu8(buffer_create_ret, v106, v107);
        v106 = v106 + 1;
    end;

    local buffer_create_ret2 = buffer.create(v106);
    buffer.copy(buffer_create_ret2, 0, buffer_create_ret, 0, v106);

    return buffer_create_ret2;
end;

function u1.decodeIds(p108) -- Line: 262
    local buffer_readu16_ret = buffer.readu16(p108, 0);
    local table_create_ret = table.create(buffer_readu16_ret);
    local v109 = 2;
    local v110 = 0;

    for i = 1, buffer_readu16_ret do
        local v111 = 1;
        local v112 = 0;
        local v113;

        while true do
            v113 = buffer.readu8(p108, v109);
            v109 = v109 + 1;

            if v113 < 128 then
                break;
            end;

            v112 = v112 + (v113 - 128) * v111;
            v111 = v111 * 128;
        end;

        v110 = v110 + (v112 + v113 * v111);
        table_create_ret[i] = v110;
    end;

    return table_create_ret;
end;

local function clampInt(p114, p115) -- Line: 294
    local math_floor_ret = math.floor(p114 + 0.5);

    if p115 < math_floor_ret and p115 then
        math_floor_ret = p115;
    elseif math_floor_ret < -p115 then
        math_floor_ret = -p115 or math_floor_ret;
    end;

    return math_floor_ret;
end;

local function writeU24(p116, p117, p118) -- Line: 299
    buffer.writeu16(p116, p117, p118 % 65536);
    buffer.writeu8(p116, p117 + 2, p118 // 65536 % 256);

    return p117 + 3;
end;

local function readU24(p119, p120) -- Line: 305
    return buffer.readu16(p119, p120) + buffer.readu8(p119, p120 + 2) * 65536, p120 + 3;
end;

local function writeRot(p121, p122, p123) -- Line: 309
    local v124, v125 = p123:ToAxisAngle();

    if v125 ~= v125 or v124.X ~= v124.X then
        v124 = Vector3.new(1, 0, 0);
        v125 = 0;
    end;

    local math_floor_ret = math.floor(v124.X * v125 * 10430.060040584269 + 0.5);
    buffer.writei16(p121, p122, math_floor_ret > 32767 and 32767 or (math_floor_ret < -32767 and -32767 or math_floor_ret));
    local math_floor_ret2 = math.floor(v124.Y * v125 * 10430.060040584269 + 0.5);
    buffer.writei16(p121, p122 + 2, math_floor_ret2 > 32767 and 32767 or (math_floor_ret2 < -32767 and -32767 or math_floor_ret2));
    local math_floor_ret3 = math.floor(v124.Z * v125 * 10430.060040584269 + 0.5);
    buffer.writei16(p121, p122 + 4, math_floor_ret3 > 32767 and 32767 or (math_floor_ret3 < -32767 and -32767 or math_floor_ret3));

    return p122 + 6;
end;

local function readRot(p126, p127, p128) -- Line: 320
    local v129 = buffer.readi16(p126, p127) / 10430.060040584269;
    local v130 = buffer.readi16(p126, p127 + 2) / 10430.060040584269;
    local v131 = buffer.readi16(p126, p127 + 4) / 10430.060040584269;
    local math_sqrt_ret = math.sqrt(v129 * v129 + v130 * v130 + v131 * v131);

    if math_sqrt_ret < 0.00001 then
        return CFrame.new(p128), p127 + 6;
    end;

    return CFrame.fromAxisAngle(Vector3.new(v129 / math_sqrt_ret, v130 / math_sqrt_ret, v131 / math_sqrt_ret), math_sqrt_ret) + p128, p127 + 6;
end;

local function writeVel(p132, p133, p134, p135) -- Line: 329
    local math_floor_ret = math.floor(p134.X * 64 + 0.5);
    buffer.writei16(p132, p133, math_floor_ret > 32767 and 32767 or (math_floor_ret < -32767 and -32767 or math_floor_ret));
    local math_floor_ret2 = math.floor(p134.Y * 64 + 0.5);
    buffer.writei16(p132, p133 + 2, math_floor_ret2 > 32767 and 32767 or (math_floor_ret2 < -32767 and -32767 or math_floor_ret2));
    local math_floor_ret3 = math.floor(p134.Z * 64 + 0.5);
    buffer.writei16(p132, p133 + 4, math_floor_ret3 > 32767 and 32767 or (math_floor_ret3 < -32767 and -32767 or math_floor_ret3));
    local math_floor_ret4 = math.floor(p135.X * 12 + 0.5);
    buffer.writei8(p132, p133 + 6, math_floor_ret4 > 127 and 127 or (math_floor_ret4 < -127 and -127 or math_floor_ret4));
    local math_floor_ret5 = math.floor(p135.Y * 12 + 0.5);
    buffer.writei8(p132, p133 + 7, math_floor_ret5 > 127 and 127 or (math_floor_ret5 < -127 and -127 or math_floor_ret5));
    local math_floor_ret6 = math.floor(p135.Z * 12 + 0.5);
    buffer.writei8(p132, p133 + 8, math_floor_ret6 > 127 and 127 or (math_floor_ret6 < -127 and -127 or math_floor_ret6));

    return p133 + 9;
end;

local function readVel(p136, p137) -- Line: 339
    local v138 = buffer.readi16(p136, p137) / 64;
    local v139 = buffer.readi16(p136, p137 + 2) / 64;
    local v140 = buffer.readi16(p136, p137 + 4) / 64;
    local Vector3_new_ret = Vector3.new(v138, v139, v140);
    local v141 = buffer.readi8(p136, p137 + 6) / 12;
    local v142 = buffer.readi8(p136, p137 + 7) / 12;
    local v143 = buffer.readi8(p136, p137 + 8) / 12;

    return Vector3_new_ret, Vector3.new(v141, v142, v143), p137 + 9;
end;

function u1.encodePhysics(p144, p145) -- Line: 344
    -- upvalues: writeRot (copy), writeVel (copy)
    local v146 = #p144;
    local v147 = 1;
    local v148 = {};

    while true do
        if v147 > v146 then
            return v148;
        end;

        local Position = p144[v147].CFrame.Position;
        local math_floor_ret = math.floor(Position.X);
        local math_floor_ret2 = math.floor(Position.Y);
        local math_floor_ret3 = math.floor(Position.Z);
        local Vector3_new_ret = Vector3.new(math_floor_ret, math_floor_ret2, math_floor_ret3);
        local v149 = 0;

        while v147 + v149 <= v146 and v149 < 32 do
            local v150 = p144[v147 + v149].CFrame.Position - Vector3_new_ret;

            if math.abs(v150.X) > 1000 or (math.abs(v150.Y) > 1000 or math.abs(v150.Z) > 1000) then
                break;
            end;

            v149 = v149 + 1;
        end;

        local buffer_create_ret = buffer.create(v149 * 24 + 14);
        buffer.writeu8(buffer_create_ret, 0, v149);
        buffer.writeu8(buffer_create_ret, 1, (p145 or 0) % 256);
        buffer.writef32(buffer_create_ret, 2, Vector3_new_ret.X);
        buffer.writef32(buffer_create_ret, 6, Vector3_new_ret.Y);
        buffer.writef32(buffer_create_ret, 10, Vector3_new_ret.Z);
        local v151 = 14;

        for i = v147, v147 + v149 - 1 do
            local v152 = p144[i];
            local CFrame2 = v152.CFrame;
            local v153 = CFrame2.Position - Vector3_new_ret;
            local UID = v152.UID;
            buffer.writeu16(buffer_create_ret, v151, UID % 65536);
            buffer.writeu8(buffer_create_ret, v151 + 2, UID // 65536 % 256);
            local v154 = v151 + 3;
            local math_floor_ret4 = math.floor(v153.X * 32 + 0.5);
            buffer.writei16(buffer_create_ret, v154, math_floor_ret4 > 32767 and 32767 or (math_floor_ret4 < -32767 and -32767 or math_floor_ret4));
            local math_floor_ret5 = math.floor(v153.Y * 32 + 0.5);
            buffer.writei16(buffer_create_ret, v154 + 2, math_floor_ret5 > 32767 and 32767 or (math_floor_ret5 < -32767 and -32767 or math_floor_ret5));
            local math_floor_ret6 = math.floor(v153.Z * 32 + 0.5);
            buffer.writei16(buffer_create_ret, v154 + 4, math_floor_ret6 > 32767 and 32767 or (math_floor_ret6 < -32767 and -32767 or math_floor_ret6));
            v151 = writeVel(buffer_create_ret, writeRot(buffer_create_ret, v154 + 6, CFrame2), v152.Velocity, v152.Angular);
            local _ = i;
        end;

        table.insert(v148, buffer_create_ret);
        v147 = v147 + v149;
    end;
end;

function u1.decodePhysics(p155) -- Line: 380
    -- upvalues: readRot (copy), readVel (copy)
    local buffer_readu8_ret = buffer.readu8(p155, 0);
    local buffer_readu8_ret2 = buffer.readu8(p155, 1);
    local buffer_readf32_ret = buffer.readf32(p155, 2);
    local buffer_readf32_ret2 = buffer.readf32(p155, 6);
    local buffer_readf32_ret3 = buffer.readf32(p155, 10);
    local Vector3_new_ret = Vector3.new(buffer_readf32_ret, buffer_readf32_ret2, buffer_readf32_ret3);
    local table_create_ret = table.create(buffer_readu8_ret);
    local v156 = 14;

    for i = 1, buffer_readu8_ret do
        local v157 = {};
        local v158 = buffer.readu16(p155, v156) + buffer.readu8(p155, v156 + 2) * 65536;
        local v159 = v156 + 3;
        v157.UID = v158;
        local v160 = buffer.readi16(p155, v159) / 32;
        local v161 = buffer.readi16(p155, v159 + 2) / 32;
        local v162 = buffer.readi16(p155, v159 + 4) / 32;
        local v163 = Vector3_new_ret + Vector3.new(v160, v161, v162);
        local v164, v165 = readRot(p155, v159 + 6, v163);
        v157.CFrame = v164;
        local v166, v167;
        v166, v167, v156 = readVel(p155, v165);
        v157.Velocity = v166;
        v157.Angular = v167;
        table_create_ret[i] = v157;
        local _ = i;
    end;

    return table_create_ret, buffer_readu8_ret2;
end;

function u1.encodeFinal(p168) -- Line: 396
    -- upvalues: writeRot (copy)
    local buffer_create_ret = buffer.create(#p168 * 21 + 2);
    buffer.writeu16(buffer_create_ret, 0, #p168);
    local v169 = 2;

    for _, v in p168 do
        local UID = v.UID;
        buffer.writeu16(buffer_create_ret, v169, UID % 65536);
        buffer.writeu8(buffer_create_ret, v169 + 2, UID // 65536 % 256);
        local v170 = v169 + 3;
        local Position = v.CFrame.Position;
        buffer.writef32(buffer_create_ret, v170, Position.X);
        buffer.writef32(buffer_create_ret, v170 + 4, Position.Y);
        buffer.writef32(buffer_create_ret, v170 + 8, Position.Z);
        v169 = writeRot(buffer_create_ret, v170 + 12, v.CFrame);
    end;

    return buffer_create_ret;
end;

function u1.decodeFinal(p171) -- Line: 408
    -- upvalues: readRot (copy)
    local buffer_readu16_ret = buffer.readu16(p171, 0);
    local table_create_ret = table.create(buffer_readu16_ret);
    local v172 = 2;

    for i = 1, buffer_readu16_ret do
        local v173 = {};
        local v174 = buffer.readu16(p171, v172) + buffer.readu8(p171, v172 + 2) * 65536;
        local v175 = v172 + 3;
        v173.UID = v174;
        local buffer_readf32_ret = buffer.readf32(p171, v175);
        local buffer_readf32_ret2 = buffer.readf32(p171, v175 + 4);
        local buffer_readf32_ret3 = buffer.readf32(p171, v175 + 8);
        local Vector3_new_ret = Vector3.new(buffer_readf32_ret, buffer_readf32_ret2, buffer_readf32_ret3);
        local v176;
        v176, v172 = readRot(p171, v175 + 12, Vector3_new_ret);
        v173.CFrame = v176;
        table_create_ret[i] = v173;
        local _ = i;
    end;

    return table_create_ret;
end;

function u1.encodeWake(p177) -- Line: 423
    -- upvalues: writeVel (copy)
    local buffer_create_ret = buffer.create(#p177 * 12 + 2);
    buffer.writeu16(buffer_create_ret, 0, #p177);
    local v178 = 2;

    for _, v in p177 do
        local UID = v.UID;
        buffer.writeu16(buffer_create_ret, v178, UID % 65536);
        buffer.writeu8(buffer_create_ret, v178 + 2, UID // 65536 % 256);
        v178 = writeVel(buffer_create_ret, v178 + 3, v.Velocity, v.Angular);
    end;

    return buffer_create_ret;
end;

function u1.decodeWake(p179) -- Line: 434
    -- upvalues: readVel (copy)
    local buffer_readu16_ret = buffer.readu16(p179, 0);
    local table_create_ret = table.create(buffer_readu16_ret);
    local v180 = 2;

    for i = 1, buffer_readu16_ret do
        local v181 = {};
        local v182 = buffer.readu16(p179, v180) + buffer.readu8(p179, v180 + 2) * 65536;
        v181.UID = v182;
        local v183, v184;
        v183, v184, v180 = readVel(p179, v180 + 3);
        v181.Velocity = v183;
        v181.Angular = v184;
        table_create_ret[i] = v181;
        local _ = i;
    end;

    return table_create_ret;
end;

function u1.encodeGone(p185) -- Line: 447
    local buffer_create_ret = buffer.create(#p185 * 3 + 2);
    buffer.writeu16(buffer_create_ret, 0, #p185);
    local v186 = 2;

    for _, v in p185 do
        buffer.writeu16(buffer_create_ret, v186, v % 65536);
        buffer.writeu8(buffer_create_ret, v186 + 2, v // 65536 % 256);
        v186 = v186 + 3;
    end;

    return buffer_create_ret;
end;

function u1.decodeGone(p187) -- Line: 457
    local buffer_readu16_ret = buffer.readu16(p187, 0);
    local table_create_ret = table.create(buffer_readu16_ret);
    local v188 = 2;

    for i = 1, buffer_readu16_ret do
        local v189 = buffer.readu16(p187, v188) + buffer.readu8(p187, v188 + 2) * 65536;
        v188 = v188 + 3;
        table_create_ret[i] = v189;
        local _ = i;
    end;

    return table_create_ret;
end;

function u1.encodeFall(p190) -- Line: 470
    local v191 = p190.Kind == "topple" and true or p190.Kind == "fling";
    local Wholes = p190.Wholes;
    local Pieces = p190.Pieces;
    local buffer_create_ret = buffer.create(19 + (v191 and 32 or 0) + #Wholes * 6 + #Pieces * 12);
    buffer.writeu16(buffer_create_ret, 0, p190.Id);
    buffer.writeu8(buffer_create_ret, 2, p190.Kind == "fling" and 2 or (v191 and 1 or 0));
    buffer.writef64(buffer_create_ret, 3, p190.T0);
    buffer.writef32(buffer_create_ret, 11, p190.BaseY);
    buffer.writeu16(buffer_create_ret, 15, #Wholes);
    buffer.writeu16(buffer_create_ret, 17, #Pieces);
    local v192 = 19;

    if v191 then
        local Pivot = p190.Pivot;
        buffer.writef32(buffer_create_ret, v192, Pivot.X);
        buffer.writef32(buffer_create_ret, v192 + 4, Pivot.Y);
        buffer.writef32(buffer_create_ret, v192 + 8, Pivot.Z);
        local v193 = v192 + 12;
        buffer.writef32(buffer_create_ret, v193, p190.Dir.X);
        buffer.writef32(buffer_create_ret, v193 + 4, p190.Dir.Z);
        buffer.writef32(buffer_create_ret, v193 + 8, p190.Phi0);
        buffer.writef32(buffer_create_ret, v193 + 12, p190.R);
        buffer.writef32(buffer_create_ret, v193 + 16, p190.K);
        v192 = v193 + 20;
    end;

    local BaseY = p190.BaseY;

    for _, v in Wholes do
        local Id = v.Id;
        buffer.writeu16(buffer_create_ret, v192, Id % 65536);
        buffer.writeu8(buffer_create_ret, v192 + 2, Id // 65536 % 256);
        local v194 = v192 + 3;
        local math_floor_ret = math.floor(v.T * 20);
        local math_clamp_ret = math.clamp(math_floor_ret, 0, 255);
        buffer.writeu8(buffer_create_ret, v194, math_clamp_ret);
        local math_floor_ret2 = math.floor((v.Y - BaseY) * 20 + 0.5);
        buffer.writei16(buffer_create_ret, v194 + 1, math_floor_ret2 > 32767 and 32767 or (math_floor_ret2 < -32767 and -32767 or math_floor_ret2));
        v192 = v194 + 3;
    end;

    for _, v in Pieces do
        local Id = v.Id;
        buffer.writeu16(buffer_create_ret, v192, Id % 65536);
        buffer.writeu8(buffer_create_ret, v192 + 2, Id // 65536 % 256);
        local v195 = v192 + 3;
        buffer.writeu16(buffer_create_ret, v195, v.FX);
        buffer.writeu16(buffer_create_ret, v195 + 2, v.FY);
        buffer.writeu16(buffer_create_ret, v195 + 4, v.FZ);
        local math_floor_ret = math.floor(v.T * 20);
        local math_clamp_ret = math.clamp(math_floor_ret, 0, 255);
        buffer.writeu8(buffer_create_ret, v195 + 6, math_clamp_ret);
        local math_floor_ret2 = math.floor((v.Y - BaseY) * 20 + 0.5);
        buffer.writei16(buffer_create_ret, v195 + 7, math_floor_ret2 > 32767 and 32767 or (math_floor_ret2 < -32767 and -32767 or math_floor_ret2));
        v192 = v195 + 9;
    end;

    return buffer_create_ret;
end;

function u1.decodeFall(p196) -- Line: 509
    local v197 = {
        Id = buffer.readu16(p196, 0)
    };
    local buffer_readu8_ret = buffer.readu8(p196, 2);
    v197.Kind = buffer_readu8_ret == 2 and "fling" or (buffer_readu8_ret == 1 and "topple" or "fall");
    v197.T0 = buffer.readf64(p196, 3);
    v197.BaseY = buffer.readf32(p196, 11);
    local buffer_readu16_ret = buffer.readu16(p196, 15);
    local buffer_readu16_ret2 = buffer.readu16(p196, 17);
    local v198 = 19;

    if v197.Kind ~= "fall" then
        local buffer_readf32_ret = buffer.readf32(p196, v198);
        local buffer_readf32_ret2 = buffer.readf32(p196, v198 + 4);
        local buffer_readf32_ret3 = buffer.readf32(p196, v198 + 8);
        local Vector3_new_ret = Vector3.new(buffer_readf32_ret, buffer_readf32_ret2, buffer_readf32_ret3);
        local v199 = v198 + 12;
        v197.Pivot = Vector3_new_ret;
        local buffer_readf32_ret4 = buffer.readf32(p196, v199);
        local buffer_readf32_ret5 = buffer.readf32(p196, v199 + 4);
        v197.Dir = Vector3.new(buffer_readf32_ret4, 0, buffer_readf32_ret5);
        v197.Phi0 = buffer.readf32(p196, v199 + 8);
        v197.R = buffer.readf32(p196, v199 + 12);
        v197.K = buffer.readf32(p196, v199 + 16);
        v198 = v199 + 20;
    end;

    local BaseY = v197.BaseY;
    local table_create_ret = table.create(buffer_readu16_ret);

    for i = 1, buffer_readu16_ret do
        local v200 = {};
        local v201 = buffer.readu16(p196, v198) + buffer.readu8(p196, v198 + 2) * 65536;
        local v202 = v198 + 3;
        v200.Id = v201;
        v200.T = buffer.readu8(p196, v202) / 20;
        v200.Y = BaseY + buffer.readi16(p196, v202 + 1) / 20;
        v198 = v202 + 3;
        table_create_ret[i] = v200;
        local _ = i;
    end;

    local table_create_ret2 = table.create(buffer_readu16_ret2);

    for i = 1, buffer_readu16_ret2 do
        local v203 = {};
        local v204 = buffer.readu16(p196, v198) + buffer.readu8(p196, v198 + 2) * 65536;
        local v205 = v198 + 3;
        v203.Id = v204;
        v203.FX = buffer.readu16(p196, v205);
        v203.FY = buffer.readu16(p196, v205 + 2);
        v203.FZ = buffer.readu16(p196, v205 + 4);
        v203.T = buffer.readu8(p196, v205 + 6) / 20;
        v203.Y = BaseY + buffer.readi16(p196, v205 + 7) / 20;
        v198 = v205 + 9;
        table_create_ret2[i] = v203;
        local _ = i;
    end;

    v197.Wholes = table_create_ret;
    v197.Pieces = table_create_ret2;

    return v197;
end;

function u1.encodeLand(p206) -- Line: 557
    -- upvalues: writeRot (copy), writeVel (copy)
    local buffer_create_ret = buffer.create(#p206 * 39 + 2);
    buffer.writeu16(buffer_create_ret, 0, #p206);
    local v207 = 2;

    for _, v in p206 do
        local UID = v.UID;
        buffer.writeu16(buffer_create_ret, v207, UID % 65536);
        buffer.writeu8(buffer_create_ret, v207 + 2, UID // 65536 % 256);
        local v208 = v207 + 3;
        local Id = v.Id;
        buffer.writeu16(buffer_create_ret, v208, Id % 65536);
        buffer.writeu8(buffer_create_ret, v208 + 2, Id // 65536 % 256);
        local v209 = v208 + 3;
        local Position = v.CFrame.Position;
        buffer.writef32(buffer_create_ret, v209, Position.X);
        buffer.writef32(buffer_create_ret, v209 + 4, Position.Y);
        buffer.writef32(buffer_create_ret, v209 + 8, Position.Z);
        local v210 = writeRot(buffer_create_ret, v209 + 12, v.CFrame);
        local Size = v.Size;
        local math_floor_ret = math.floor(Size.X * 256 + 0.5);
        local math_clamp_ret = math.clamp(math_floor_ret, 1, 65535);
        buffer.writeu16(buffer_create_ret, v210, math_clamp_ret);
        local math_floor_ret2 = math.floor(Size.Y * 256 + 0.5);
        local math_clamp_ret2 = math.clamp(math_floor_ret2, 1, 65535);
        buffer.writeu16(buffer_create_ret, v210 + 2, math_clamp_ret2);
        local math_floor_ret3 = math.floor(Size.Z * 256 + 0.5);
        local math_clamp_ret3 = math.clamp(math_floor_ret3, 1, 65535);
        buffer.writeu16(buffer_create_ret, v210 + 4, math_clamp_ret3);
        v207 = writeVel(buffer_create_ret, v210 + 6, v.Velocity, v.Angular);
    end;

    return buffer_create_ret;
end;

function u1.joinLand(p211) -- Line: 575
    local buffer_create_ret = buffer.create(#p211 * 39 + 2);
    buffer.writeu16(buffer_create_ret, 0, #p211);

    for i, v in p211 do
        buffer.copy(buffer_create_ret, 2 + (i - 1) * 39, v, 2, 39);
    end;

    return buffer_create_ret;
end;

function u1.decodeLand(p212) -- Line: 584
    -- upvalues: readRot (copy), readVel (copy)
    local buffer_readu16_ret = buffer.readu16(p212, 0);
    local table_create_ret = table.create(buffer_readu16_ret);
    local v213 = 2;

    for i = 1, buffer_readu16_ret do
        local v214 = {};
        local v215 = buffer.readu16(p212, v213) + buffer.readu8(p212, v213 + 2) * 65536;
        local v216 = v213 + 3;
        v214.UID = v215;
        local v217 = buffer.readu16(p212, v216) + buffer.readu8(p212, v216 + 2) * 65536;
        local v218 = v216 + 3;
        v214.Id = v217;
        local buffer_readf32_ret = buffer.readf32(p212, v218);
        local buffer_readf32_ret2 = buffer.readf32(p212, v218 + 4);
        local buffer_readf32_ret3 = buffer.readf32(p212, v218 + 8);
        local Vector3_new_ret = Vector3.new(buffer_readf32_ret, buffer_readf32_ret2, buffer_readf32_ret3);
        local v219, v220 = readRot(p212, v218 + 12, Vector3_new_ret);
        v214.CFrame = v219;
        local v221 = buffer.readu16(p212, v220) / 256;
        local v222 = buffer.readu16(p212, v220 + 2) / 256;
        local v223 = buffer.readu16(p212, v220 + 4) / 256;
        v214.Size = Vector3.new(v221, v222, v223);
        local v224, v225;
        v224, v225, v213 = readVel(p212, v220 + 6);
        v214.Velocity = v224;
        v214.Angular = v225;
        table_create_ret[i] = v214;
        local _ = i;
    end;

    return table_create_ret;
end;

function u1.encodeChunks(p226) -- Line: 602
    -- upvalues: writeRot (copy), writeVel (copy)
    local buffer_create_ret = buffer.create(#p226 * 31 + 2);
    buffer.writeu16(buffer_create_ret, 0, #p226);
    local v227 = 2;

    for _, v in p226 do
        local UID = v.UID;
        buffer.writeu16(buffer_create_ret, v227, UID % 65536);
        buffer.writeu8(buffer_create_ret, v227 + 2, UID // 65536 % 256);
        local v228 = v227 + 3;
        buffer.writeu8(buffer_create_ret, v228, v.Awake and 1 or 0);
        local v229 = v228 + 1;
        local Position = v.CFrame.Position;
        buffer.writef32(buffer_create_ret, v229, Position.X);
        buffer.writef32(buffer_create_ret, v229 + 4, Position.Y);
        buffer.writef32(buffer_create_ret, v229 + 8, Position.Z);
        v227 = writeVel(buffer_create_ret, writeRot(buffer_create_ret, v229 + 12, v.CFrame), v.Velocity or Vector3.new(0, 0, 0), v.Angular or Vector3.new(0, 0, 0));
    end;

    return buffer_create_ret;
end;

function u1.decodeChunks(p230) -- Line: 616
    -- upvalues: readRot (copy), readVel (copy)
    local buffer_readu16_ret = buffer.readu16(p230, 0);
    local table_create_ret = table.create(buffer_readu16_ret);
    local v231 = 2;

    for i = 1, buffer_readu16_ret do
        local v232 = {};
        local v233 = buffer.readu16(p230, v231) + buffer.readu8(p230, v231 + 2) * 65536;
        local v234 = v231 + 3;
        v232.UID = v233;
        v232.Awake = buffer.readu8(p230, v234) == 1;
        local v235 = v234 + 1;
        local buffer_readf32_ret = buffer.readf32(p230, v235);
        local buffer_readf32_ret2 = buffer.readf32(p230, v235 + 4);
        local buffer_readf32_ret3 = buffer.readf32(p230, v235 + 8);
        local Vector3_new_ret = Vector3.new(buffer_readf32_ret, buffer_readf32_ret2, buffer_readf32_ret3);
        local v236, v237 = readRot(p230, v235 + 12, Vector3_new_ret);
        v232.CFrame = v236;
        local v238, v239;
        v238, v239, v231 = readVel(p230, v237);
        v232.Velocity = v238;
        v232.Angular = v239;
        table_create_ret[i] = v232;
        local _ = i;
    end;

    return table_create_ret;
end;

return u1;