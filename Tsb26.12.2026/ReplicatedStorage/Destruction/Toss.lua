-- ModuleScript: Toss
-- Path: ReplicatedStorage/Destruction/Toss

-- Decompiled with Potassium's decompiler.

local u1 = {
    MaxTime = 6,
    Distance = 1500,
    PuffVolume = 60000,
    PuffMax = 6,
    LiftArea = 900,
    Shake = 0.004,
    ShakeHit = 0.8,
    ShakeTick = 0.35,
    ShakeRange = 300,
    AirEvery = 0.035,
    LateImpact = 0.5
};

local function writeV3(p2, p3, p4) -- Line: 18
    buffer.writef32(p2, p3, p4.X);
    buffer.writef32(p2, p3 + 4, p4.Y);
    buffer.writef32(p2, p3 + 8, p4.Z);

    return p3 + 12;
end;

local function readV3(p5, p6) -- Line: 25
    local buffer_readf32_ret = buffer.readf32(p5, p6);
    local buffer_readf32_ret2 = buffer.readf32(p5, p6 + 4);
    local buffer_readf32_ret3 = buffer.readf32(p5, p6 + 8);

    return Vector3.new(buffer_readf32_ret, buffer_readf32_ret2, buffer_readf32_ret3), p6 + 12;
end;

local function rotOf(p7) -- Line: 29
    local v8, v9 = p7:ToAxisAngle();

    return v8 * v9;
end;

local function fromRot(p10, p11) -- Line: 34
    local Magnitude = p10.Magnitude;

    if Magnitude < 1e-6 then
        return CFrame.new(p11);
    end;

    return CFrame.fromAxisAngle(p10 / Magnitude, Magnitude) + p11;
end;

function u1.encode(p12) -- Line: 42
    local List = p12.List;
    local buffer_create_ret = buffer.create(#List * 70 + 16);
    buffer.writeu16(buffer_create_ret, 0, p12.Id);
    buffer.writef64(buffer_create_ret, 2, p12.T0);
    buffer.writef32(buffer_create_ret, 10, p12.G);
    buffer.writeu16(buffer_create_ret, 14, #List);
    local v13 = 16;

    for _, v in List do
        buffer.writeu32(buffer_create_ret, v13, v.Id);
        buffer.writeu16(buffer_create_ret, v13 + 4, v.Link or 0);
        local v14 = v13 + 6;
        local Position = v.CFrame.Position;
        buffer.writef32(buffer_create_ret, v14, Position.X);
        buffer.writef32(buffer_create_ret, v14 + 4, Position.Y);
        buffer.writef32(buffer_create_ret, v14 + 8, Position.Z);
        local v15 = v14 + 12;
        local v16, v17 = v.CFrame:ToAxisAngle();
        local v18 = v16 * v17;
        buffer.writef32(buffer_create_ret, v15, v18.X);
        buffer.writef32(buffer_create_ret, v15 + 4, v18.Y);
        buffer.writef32(buffer_create_ret, v15 + 8, v18.Z);
        local v19 = v15 + 12;
        local Size = v.Size;
        buffer.writef32(buffer_create_ret, v19, Size.X);
        buffer.writef32(buffer_create_ret, v19 + 4, Size.Y);
        buffer.writef32(buffer_create_ret, v19 + 8, Size.Z);
        local v20 = v19 + 12;
        local v21 = v.Velocity or Vector3.new(0, 0, 0);
        buffer.writef32(buffer_create_ret, v20, v21.X);
        buffer.writef32(buffer_create_ret, v20 + 4, v21.Y);
        buffer.writef32(buffer_create_ret, v20 + 8, v21.Z);
        local v22 = v20 + 12;
        local v23 = v.Spin or Vector3.new(0, 0, 0);
        buffer.writef32(buffer_create_ret, v22, v23.X);
        buffer.writef32(buffer_create_ret, v22 + 4, v23.Y);
        buffer.writef32(buffer_create_ret, v22 + 8, v23.Z);
        local v24 = v22 + 12;
        buffer.writef32(buffer_create_ret, v24, v.Delay or 0);
        v13 = v24 + 4;
    end;

    return buffer_create_ret;
end;

function u1.decode(p25) -- Line: 64
    local v26 = {
        Id = buffer.readu16(p25, 0),
        T0 = buffer.readf64(p25, 2),
        G = buffer.readf32(p25, 10)
    };
    local buffer_readu16_ret = buffer.readu16(p25, 14);
    local table_create_ret = table.create(buffer_readu16_ret);
    local v27 = 16;

    for i = 1, buffer_readu16_ret do
        local v28 = {
            Id = buffer.readu32(p25, v27),
            Link = buffer.readu16(p25, v27 + 4)
        };
        local v29 = v27 + 6;
        local buffer_readf32_ret = buffer.readf32(p25, v29);
        local buffer_readf32_ret2 = buffer.readf32(p25, v29 + 4);
        local buffer_readf32_ret3 = buffer.readf32(p25, v29 + 8);
        local Vector3_new_ret = Vector3.new(buffer_readf32_ret, buffer_readf32_ret2, buffer_readf32_ret3);
        local v30 = v29 + 12;
        local buffer_readf32_ret4 = buffer.readf32(p25, v30);
        local buffer_readf32_ret5 = buffer.readf32(p25, v30 + 4);
        local buffer_readf32_ret6 = buffer.readf32(p25, v30 + 8);
        local Vector3_new_ret2 = Vector3.new(buffer_readf32_ret4, buffer_readf32_ret5, buffer_readf32_ret6);
        local v31 = v30 + 12;
        local Magnitude = Vector3_new_ret2.Magnitude;
        local v32;

        if Magnitude < 1e-6 then
            v32 = CFrame.new(Vector3_new_ret);
        else
            v32 = CFrame.fromAxisAngle(Vector3_new_ret2 / Magnitude, Magnitude) + Vector3_new_ret;
        end;

        v28.CFrame = v32;
        local buffer_readf32_ret7 = buffer.readf32(p25, v31);
        local buffer_readf32_ret8 = buffer.readf32(p25, v31 + 4);
        local buffer_readf32_ret9 = buffer.readf32(p25, v31 + 8);
        local Vector3_new_ret3 = Vector3.new(buffer_readf32_ret7, buffer_readf32_ret8, buffer_readf32_ret9);
        local v33 = v31 + 12;
        v28.Size = Vector3_new_ret3;
        local buffer_readf32_ret10 = buffer.readf32(p25, v33);
        local buffer_readf32_ret11 = buffer.readf32(p25, v33 + 4);
        local buffer_readf32_ret12 = buffer.readf32(p25, v33 + 8);
        local Vector3_new_ret4 = Vector3.new(buffer_readf32_ret10, buffer_readf32_ret11, buffer_readf32_ret12);
        local v34 = v33 + 12;
        v28.Velocity = Vector3_new_ret4;
        local buffer_readf32_ret13 = buffer.readf32(p25, v34);
        local buffer_readf32_ret14 = buffer.readf32(p25, v34 + 4);
        local buffer_readf32_ret15 = buffer.readf32(p25, v34 + 8);
        local Vector3_new_ret5 = Vector3.new(buffer_readf32_ret13, buffer_readf32_ret14, buffer_readf32_ret15);
        local v35 = v34 + 12;
        v28.Spin = Vector3_new_ret5;
        v28.Delay = buffer.readf32(p25, v35);
        v27 = v35 + 4;
        table_create_ret[i] = v28;
        local _ = i;
    end;

    v26.List = table_create_ret;

    return v26;
end;

function u1.encodeLand(p36, p37) -- Line: 91
    local buffer_create_ret = buffer.create(#p37 * 4 + 4);
    buffer.writeu16(buffer_create_ret, 0, p36);
    buffer.writeu16(buffer_create_ret, 2, #p37);

    for i, v in p37 do
        buffer.writef32(buffer_create_ret, 4 + (i - 1) * 4, v);
    end;

    return buffer_create_ret;
end;

function u1.decodeLand(p38) -- Line: 101
    local buffer_readu16_ret = buffer.readu16(p38, 0);
    local buffer_readu16_ret2 = buffer.readu16(p38, 2);
    local table_create_ret = table.create(buffer_readu16_ret2);

    for i = 1, buffer_readu16_ret2 do
        table_create_ret[i] = buffer.readf32(p38, (i - 1) * 4 + 4);
        local _ = i;
    end;

    return buffer_readu16_ret, table_create_ret;
end;

function u1.pose(p39, p40, p41) -- Line: 111
    local CFrame2 = p39.CFrame;
    local v42 = CFrame2.Position + p39.Velocity * p40 - Vector3.new(0, 0.5 * p41 * p40 * p40, 0);
    local Spin = p39.Spin;
    local Magnitude = Spin.Magnitude;

    if Magnitude * p40 > 0.00001 then
        return CFrame.fromAxisAngle(Spin / Magnitude, Magnitude * p40) * CFrame2.Rotation + v42;
    end;

    return CFrame2.Rotation + v42;
end;

local u43 = { Vector3.new(-0.5, -0.5, -0.5), Vector3.new(0.5, -0.5, -0.5), Vector3.new(-0.5, 0.5, -0.5), Vector3.new(0.5, 0.5, -0.5), Vector3.new(-0.5, -0.5, 0.5), Vector3.new(0.5, -0.5, 0.5), Vector3.new(-0.5, 0.5, 0.5), Vector3.new(0.5, 0.5, 0.5) };
u1.Corners = u43;

function u1.lowest(p44, p45) -- Line: 128
    -- upvalues: u43 (copy)
    local v46 = nil;

    for _, v in u43 do
        local v47 = p44 * (v * p45);

        if not v46 or v47.Y < v46.Y then
            v46 = v47;
        end;
    end;

    return v46;
end;

function u1.Player(p48) -- Line: 139
    -- upvalues: u1 (copy)
    local Core = p48.Core;
    local Client = p48.Client;
    local Smoke = p48.Smoke;
    local Sound = p48.Sound;
    local Root = p48.Root;
    local u49 = {};
    local u50 = setmetatable({}, {
        __mode = "k"
    });
    local u51 = 0;
    local u52 = 0;
    local os_clock_ret = os.clock();
    local v53 = {};

    local function look(p54) -- Line: 147
        -- upvalues: u50 (copy)
        local v55 = u50[p54];

        if not v55 then
            local v56;
            v56, v55 = pcall(p54.Clone, p54);

            if not (v56 and v55) then
                return nil;
            end;

            v55:ClearAllChildren();

            for i in v55:GetAttributes() do
                v55:SetAttribute(i, nil);
            end;

            v55.Anchored = true;
            v55.CanCollide = false;
            v55.CanQuery = false;
            v55.CanTouch = false;
            v55.Name = "DestructionToss";
            u50[p54] = v55;
        end;

        return v55:Clone();
    end;

    function v53.apply(p57, p58) -- Line: 169
        -- upvalues: u1 (ref), Client (copy), Core (copy), look (copy), u49 (copy)
        if p58 then
            return;
        end;

        local v59 = u1.decode(p57);
        local workspace_CurrentCamera = workspace.CurrentCamera;

        if workspace_CurrentCamera then
            workspace_CurrentCamera = workspace_CurrentCamera.CFrame.Position;
        end;

        local v60 = not workspace_CurrentCamera;

        if workspace_CurrentCamera then
            for _, v in v59.List do
                if (v.CFrame.Position - workspace_CurrentCamera).Magnitude < u1.Distance then
                    v60 = true;
                    break;
                end;
            end;
        end;

        if not v60 then
            return;
        end;

        local v61 = workspace:FindFirstChild("Thrown") or workspace;
        local FallDustMats = Client.FallDustMats;
        v59.Parts = {};

        for i, v in v59.List do
            local v62 = Core.byId[v.Id];

            if v62 then
                v62 = look(v62);
            end;

            if v62 then
                v62.Size = v.Size;
                v62.CFrame = v.CFrame;
                v62.Parent = v61;
                v59.Parts[i] = v62;
                v.Tint = v62.Color:Lerp(Client.FallDust, Client.FallDustShare);
                v.Dust = FallDustMats and (FallDustMats[v62.Material.Name] or 1) or 1;
                v.Mat = Client.SoundMaterials[v62.Material.Name] or Client.SoundMaterial;
            end;

            local v63;

            if v.Link > 0 then
                v63 = v59.List[v.Link];
            else
                v63 = false;
            end;

            if v63 then
                v.Boss = v63;
                v.Rel = v63.CFrame:Inverse() * v.CFrame;
            end;
        end;

        local v64 = u49[v59.Id];

        if v64 then
            for _, v in v64.Parts do
                v:Destroy();
            end;
        end;

        u49[v59.Id] = v59;
    end;

    function v53.applyLand(p65) -- Line: 218
        -- upvalues: u1 (ref), u49 (copy)
        local v66, v67 = u1.decodeLand(p65);
        local v68 = u49[v66];

        if not v68 then
            return;
        end;

        for i, v in v67 do
            local v69 = v68.List[i];

            if v69 then
                v69.Land = v >= 0 and v and v or false;
            end;
        end;
    end;

    function v53.step(p70) -- Line: 232
        -- upvalues: os_clock_ret (ref), u49 (copy), u51 (ref), u52 (ref), Root (copy), u1 (ref), Smoke (copy), Sound (copy)
        local math_clamp_ret = math.clamp(p70 - os_clock_ret, 0, 0.1);
        os_clock_ret = p70;

        if next(u49) == nil then
            u51 = 0;
            u52 = 0;

            return;
        end;

        local ServerTimeNow = workspace:GetServerTimeNow();
        local v71 = Root();

        if v71 then
            v71 = v71.Position;
        end;

        local v72 = {};
        local v73 = {};
        local v74 = {};

        for i, v in u49 do
            local v75 = i;
            local v76 = v;
            local v77 = 0;

            for i2, v2 in v.List do
                local v78 = v76.Parts[i2];

                if v78 and not v2.Gone then
                    local v79 = v2.Boss or v2;
                    local v80 = ServerTimeNow - v76.T0 - v79.Delay;
                    local Land = v79.Land;

                    if u1.MaxTime <= v80 or Land and Land <= v80 then
                        v2.Gone = true;

                        if Land and (Land <= v80 and v80 - Land < u1.LateImpact) then
                            local v81 = u1.pose(v79, Land, v76.G);

                            if v2.Boss then
                                v81 = v81 * v2.Rel;
                            end;

                            local Size = v2.Size;
                            local v82 = u1.lowest(v81, Size);
                            local Position = v81.Position;
                            local v83 = Size.X * Size.Y * Size.Z;
                            local Vector3_new_ret = Vector3.new((v82.X + Position.X) / 2, v82.Y + 2, (v82.Z + Position.Z) / 2);
                            local math_clamp_ret2 = math.clamp(v83 / u1.PuffVolume, 1, u1.PuffMax);
                            Smoke(Vector3_new_ret, p70, v2.Tint, false, math_clamp_ret2, v2.Dust);
                            Smoke(Position, p70, v2.Tint, true, math_clamp_ret2 * 0.5, v2.Dust);

                            if not v2.Boss then
                                Sound("Heavy", Vector3_new_ret, v2.Mat);

                                if v71 then
                                    local v84 = 1 - (Vector3_new_ret - v71).Magnitude / u1.ShakeRange;

                                    if v84 > 0 then
                                        local v85 = math.sqrt(v83) * v84 * v84 * u1.Shake;
                                        u51 = u51 + math.min(v85, u1.ShakeHit);
                                    end;
                                end;
                            end;
                        end;

                        v78:Destroy();
                    else
                        v77 = v77 + 1;
                        local v86;

                        if v80 <= 0 then
                            v86 = v2.CFrame;
                        else
                            if not v2.Up then
                                v2.Up = true;

                                if not v2.Boss then
                                    local Size = v2.Size;
                                    Smoke(v2.CFrame * Vector3.new(0, -Size.Y / 2 + 3, 0), p70, v2.Tint, false, math.clamp(Size.X * Size.Z / u1.LiftArea, 1, u1.PuffMax), v2.Dust);
                                end;
                            end;

                            v86 = u1.pose(v79, v80, v76.G);

                            if v2.Boss then
                                v86 = v86 * v2.Rel;
                            end;

                            table.insert(v72, { v86, v2 });
                        end;

                        table.insert(v73, v78);
                        table.insert(v74, v86);
                    end;
                end;
            end;

            if v77 == 0 then
                u49[v75] = nil;
            end;
        end;

        if #v73 > 0 then
            workspace:BulkMoveTo(v73, v74, Enum.BulkMoveMode.FireCFrameChanged);
        end;

        if #v72 > 0 then
            u52 = math.min(u52 + math_clamp_ret / u1.AirEvery, 3);

            if u52 >= 1 then
                local v87 = v72[math.random(#v72)];
                local Size = v87[2].Size;
                local v88 = v87[1];
                local v89 = (math.random() - 0.5) * Size.X;
                local v90 = (math.random() - 0.5) * Size.Y;
                local v91 = (math.random() - 0.5) * Size.Z;
                Smoke(v88 * Vector3.new(v89, v90, v91), p70, v87[2].Tint, true, u52, v87[2].Dust);
                u52 = 0;
            end;
        else
            u52 = 0;
        end;

        if u51 > 0 then
            local math_min_ret = math.min(u51, u1.ShakeTick);
            u51 = u51 - math_min_ret;
            local shared_addshake = shared.addshake;

            if shared_addshake then
                shared_addshake(math_min_ret);
            end;
        end;
    end;

    return v53;
end;

return u1;