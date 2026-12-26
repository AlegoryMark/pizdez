-- ModuleScript: KartContact
-- Path: ReplicatedStorage/RaceGame/KartShared/KartContact

-- Decompiled with Potassium's decompiler.

local v1 = {};

local function axesOf(p2) -- Line: 6
    local CFrame = p2.CFrame;
    local Vector3_new_ret = Vector3.new(CFrame.LookVector.X, 0, CFrame.LookVector.Z);

    if Vector3_new_ret.Magnitude < 0.01 then
        Vector3_new_ret = Vector3.new(CFrame.UpVector.X, 0, CFrame.UpVector.Z);
    end;

    local v3 = Vector3_new_ret.Magnitude <= 0.001 and Vector3.new(0, 0, -1) or Vector3_new_ret.Unit;

    return Vector3.new(-v3.Z, 0, v3.X), v3;
end;

function v1.touch(p4, p5, p6, p7) -- Line: 16
    local v8 = p6 or 0;
    local Position = p4.Position;
    local Position2 = p5.Position;
    local Size = p4.Size;
    local Size2 = p5.Size;

    if math.abs(Position.Y - Position2.Y) > (Size.Y + Size2.Y) / 2 + 3 then
        return nil;
    end;

    local v9 = Size / 2;
    local v10 = Size2 / 2;
    local v11 = Position - Position2;
    local Vector3_new_ret = Vector3.new(v11.X, 0, v11.Z);
    local v12 = (math.sqrt(v9.X * v9.X + v9.Z * v9.Z) + math.sqrt(v10.X * v10.X + v10.Z * v10.Z) + math.max(v8, 0)) * 1.4142135623730951;

    if Vector3_new_ret.X * Vector3_new_ret.X + Vector3_new_ret.Z * Vector3_new_ret.Z > v12 * v12 then
        return nil;
    end;

    local CFrame = p4.CFrame;
    local Vector3_new_ret2 = Vector3.new(CFrame.LookVector.X, 0, CFrame.LookVector.Z);

    if Vector3_new_ret2.Magnitude < 0.01 then
        Vector3_new_ret2 = Vector3.new(CFrame.UpVector.X, 0, CFrame.UpVector.Z);
    end;

    local v13 = Vector3_new_ret2.Magnitude <= 0.001 and Vector3.new(0, 0, -1) or Vector3_new_ret2.Unit;
    local Vector3_new_ret3 = Vector3.new(-v13.Z, 0, v13.X);
    local CFrame2 = p5.CFrame;
    local Vector3_new_ret4 = Vector3.new(CFrame2.LookVector.X, 0, CFrame2.LookVector.Z);

    if Vector3_new_ret4.Magnitude < 0.01 then
        Vector3_new_ret4 = Vector3.new(CFrame2.UpVector.X, 0, CFrame2.UpVector.Z);
    end;

    local v14 = Vector3_new_ret4.Magnitude <= 0.001 and Vector3.new(0, 0, -1) or Vector3_new_ret4.Unit;
    local Vector3_new_ret5 = Vector3.new(-v14.Z, 0, v14.X);
    local v15 = {};
    local v16 = nil;
    local v17 = {};

    for i, v in {
        Vector3_new_ret3,
        v13,
        Vector3_new_ret5,
        v14
    } do
        local X = v9.X;
        local v18 = Vector3_new_ret3:Dot(v);
        local v19 = X * math.abs(v18);
        local Z = v9.Z;
        local v20 = v13:Dot(v);
        local v21 = v19 + Z * math.abs(v20);
        local X2 = v10.X;
        local v22 = Vector3_new_ret5:Dot(v);
        local v23 = X2 * math.abs(v22);
        local Z2 = v10.Z;
        local v24 = v14:Dot(v);
        local v25 = v23 + Z2 * math.abs(v24);
        local v26 = Vector3_new_ret:Dot(v);
        local v27 = v21 + v25 - math.abs(v26);

        if v27 < -v8 then
            return nil;
        end;

        local v28;

        if v26 >= 0 then
            v28 = v;
        else
            v28 = -v;
        end;

        v17[i] = v28;
        v15[i] = v27;

        if not v16 or v27 < v15[v16] then
            v16 = i;
        end;
    end;

    if p7 then
        local v29 = nil;

        for i, v in v17 do
            local v30 = v:Dot(v17[v16]);

            if math.abs(v30) < 0.5 and (not v29 or v15[i] < v15[v29]) then
                v29 = i;
            end;
        end;

        if v29 and v15[v29] < p7 then
            return v17[v29], v15[v29];
        end;
    end;

    return v17[v16], v15[v16];
end;

function v1.bumpStrength(p31, p32, p33, p34, p35) -- Line: 68
    local v36 = p31.bumpedAt[p32];
    p31.bumpedAt[p32] = p34;

    return (v36 and p34 - v36 < p35.KartBumpCooldown or p31.lastKartBump and p34 - p31.lastKartBump < p35.KartBumpInterval) and 0 or math.clamp((p33 - p35.KartBumpMinSpeed) * p35.KartBumpScale, 0, p35.KartBumpPush);
end;

function v1.softenLongitudinal(p37, p38, p39) -- Line: 78
    return p37 - p38 * (p37:Dot(p38) * (1 - p39.KartBumpLongitudinal));
end;

return v1;