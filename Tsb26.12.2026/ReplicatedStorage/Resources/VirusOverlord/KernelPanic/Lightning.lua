-- ModuleScript: Lightning
-- Path: ReplicatedStorage/Resources/VirusOverlord/KernelPanic/Lightning

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local PartCache = require(script.Parent:WaitForChild("Hooks")).PartCache;
local CFrame_new_ret = CFrame.new(-49914.388, -68206.557, -30686.899);
local u1 = {
    Siphon = {
        Grow = 0.0587017,
        Hold = 0.0391345,
        Retract = 0.078269,
        Refresh = 0.0260897,
        Jaggedness = 0.2,
        Width = 0.15,
        WidthEnd = 0.12,
        Route = { Vector3.new(0, 0, 0), Vector3.new(-0.0066, 0, -0.6865), Vector3.new(-0.0291, 0, -1.3727), Vector3.new(-0.0585, 0, -2.0587), Vector3.new(-0.0921, 0, -2.7444), Vector3.new(-0.1285, 0, -3.43), Vector3.new(-0.1667, 0, -4.1155), Vector3.new(-0.2063, 0, -4.801), Vector3.new(-0.2467, 0, -5.4864), Vector3.new(-0.2877, 0, -6.1717), Vector3.new(-0.3289, 0, -6.8571), Vector3.new(-0.3697, 0, -7.5424), Vector3.new(-0.4094, 0, -8.2279), Vector3.new(-0.4466, 0, -8.9134), Vector3.new(-0.4753, 0, -9.5994), Vector3.new(-0.3926, 0, -9.416) },
        Tangents = { Vector3.new(-0.0263, 0, -0.9997), Vector3.new(-0.0395, 0, -0.9992), Vector3.new(-0.0468, 0, -0.9989), Vector3.new(-0.0515, 0, -0.9987), Vector3.new(-0.0547, 0, -0.9985), Vector3.new(-0.0569, 0, -0.9984), Vector3.new(-0.0585, 0, -0.9983), Vector3.new(-0.0595, 0, -0.9982), Vector3.new(-0.0599, 0, -0.9982), Vector3.new(-0.0598, 0, -0.9982), Vector3.new(-0.0588, 0, -0.9983), Vector3.new(-0.0563, 0, -0.9984), Vector3.new(-0.0499, 0, -0.9988), Vector3.new(-0.0163, 0, -0.9999) }
    },
    Laser = {
        Grow = 0.0470502,
        Hold = 0.1603025,
        Retract = 0.0627335,
        Refresh = 0.0209112,
        Jaggedness = 0.4,
        Width = 0.6,
        WidthEnd = 0.48,
        Route = { Vector3.new(0, 0, 0), Vector3.new(-0.0168, -0.0614, -1.4747), Vector3.new(-0.0499, -0.1504, -2.9479), Vector3.new(-0.0871, -0.2475, -4.4205), Vector3.new(-0.1261, -0.3494, -5.8927), Vector3.new(-0.166, -0.4547, -7.3647), Vector3.new(-0.2062, -0.5626, -8.8364), Vector3.new(-0.2463, -0.673, -10.308), Vector3.new(-0.286, -0.7855, -11.7794), Vector3.new(-0.3249, -0.9003, -13.2507), Vector3.new(-0.3625, -1.0175, -14.7218), Vector3.new(-0.3982, -1.1374, -16.1927), Vector3.new(-0.431, -1.2608, -17.6635), Vector3.new(-0.4589, -1.3893, -19.1338), Vector3.new(-0.4763, -1.5272, -20.6035), Vector3.new(-0.3926, -1.7029, -21.6344) },
        Tangents = { Vector3.new(-0.0204, -0.0566, -0.9982), Vector3.new(-0.0244, -0.064, -0.9977), Vector3.new(-0.026, -0.0679, -0.9974), Vector3.new(-0.0268, -0.0704, -0.9972), Vector3.new(-0.0272, -0.0724, -0.997), Vector3.new(-0.0273, -0.0741, -0.9969), Vector3.new(-0.0271, -0.0756, -0.9968), Vector3.new(-0.0266, -0.0771, -0.9967), Vector3.new(-0.0259, -0.0787, -0.9966), Vector3.new(-0.0248, -0.0804, -0.9965), Vector3.new(-0.0232, -0.0825, -0.9963), Vector3.new(-0.0206, -0.0853, -0.9961), Vector3.new(-0.0159, -0.0898, -0.9958), Vector3.new(-0.0033, -0.1008, -0.9949) }
    }
};
local u2 = {};
local u3 = {};
local u4 = {};
local u5 = {};
local u6 = nil;
local u7 = nil;
local u8 = nil;
local u9 = nil;
local u10 = 0;

local function Ease(p11: number) -- Line: 106
    local v12 = p11;

    for i = 1, 6 do
        p11 = math.clamp(p11 - (p11 * (p11 * (p11 * 0.4 + -0.15) + 0.75) - v12) / (p11 * (p11 * 1.2 + -0.3) + 0.75), 0, 1);
        local _ = i;
    end;

    return p11 * (p11 * (0.06 - p11 * 0.44) + 1.38);
end;

local function Scatter(p13) -- Line: 114
    local Base = p13.Base;
    local Rights = p13.Rights;
    local Ups = p13.Ups;
    local Points = p13.Points;
    local Jaggedness = p13.Kind.Jaggedness;
    local v14 = Base[1];

    for i = 2, 15 do
        local v15 = Base[i];
        local v16 = Jaggedness * (v15 - v14).Magnitude;
        local v17 = math.random() * 6.283185307179586;
        v14 = v15 + (Rights[i] * math.cos(v17) + Ups[i] * math.sin(v17)) * v16;
        Points[i] = v14;
        local _ = i;
    end;
end;

local function Update(p18: number) -- Line: 130
    -- upvalues: u2 (copy), u4 (copy), u5 (copy), CFrame_new_ret (copy), u3 (copy), Ease (copy), Scatter (copy), u10 (ref), u6 (ref), u8 (ref), u9 (ref), PartCache (copy)
    local v19 = 0;

    for i = #u2, 1, -1 do
        local v20 = u2[i];
        local Kind = v20.Kind;
        local Parts = v20.Parts;
        local Placed = v20.Placed;
        local Grow = Kind.Grow;
        local v21 = Grow + Kind.Hold;
        local v22 = v20.Age + p18;
        v20.Age = v22;
        local v23;

        if v21 + Kind.Retract <= v22 then
            v23 = i;

            for i2 = 1, 15 do
                local v24 = Parts[i2];

                if Placed[i2] then
                    v19 = v19 + 1;
                    u4[v19] = v24;
                    u5[v19] = CFrame_new_ret;
                end;

                table.insert(u3, v24);
                local _ = i2;
            end;

            u2[v23] = u2[#u2];
            u2[#u2] = nil;
        else
            local v25 = v22 >= Grow and 1 or Ease(v22 / Grow);
            local v26 = v21 >= v22 and 0 or Ease((v22 - v21) / Kind.Retract);
            local v27;

            if v22 < Grow then
                v27 = Kind.Width + (Kind.WidthEnd - Kind.Width) * v22 / Grow;
            else
                v27 = Kind.WidthEnd;
            end;

            if v22 <= v21 then
                local v28 = v20.Waited + p18;

                if Kind.Refresh <= v28 then
                    Scatter(v20);
                    v28 = 0;
                end;

                v20.Waited = v28;
            end;

            local Points = v20.Points;
            v23 = i;

            for i2 = 1, 15 do
                local v29 = (i2 - 1) / 15;
                local v30 = Points[i2];
                local v31 = Points[i2 + 1];
                local v32;

                if v26 < i2 / 15 and v29 < v25 then
                    local v33;

                    if v29 < v26 then
                        v33 = v30:Lerp(v31, (v26 - v29) * 15);
                    else
                        v33 = v30;
                    end;

                    if v25 < i2 / 15 then
                        v31 = v30:Lerp(v31, (v25 - v29) * 15);
                    end;

                    local Magnitude = (v31 - v33).Magnitude;

                    if Magnitude > 0.001 then
                        local v34 = Parts[i2];
                        v34.Size = vector.create(v27, v27, Magnitude);
                        Placed[i2] = true;
                        v19 = v19 + 1;
                        u4[v19] = v34;
                        u5[v19] = CFrame.lookAt((v33 + v31) * 0.5, v31);
                        v32 = i2;
                    else
                        v32 = i2;
                    end;
                elseif Placed[i2] then
                    Placed[i2] = false;
                    v19 = v19 + 1;
                    u4[v19] = Parts[i2];
                    u5[v19] = CFrame_new_ret;
                    v32 = i2;
                else
                    v32 = i2;
                end;
            end;
        end;
    end;

    if v19 > 0 then
        workspace:BulkMoveTo(u4, u5, Enum.BulkMoveMode.FireCFrameChanged);
        table.clear(u4);
        table.clear(u5);
    end;

    if #u2 > 0 then
        u10 = 0;

        return;
    end;

    u10 = u10 + p18;

    if u10 < 1 then
        return;
    end;

    u6:Disconnect();
    u6 = nil;
    u8.Enabled = false;

    for _, v in u3 do
        v.CastShadow = false;
        v.Parent = u9;
    end;

    PartCache:ReturnParts(u3);
    table.clear(u3);
end;

return function(p35, p36: string) -- Line: 213
    -- upvalues: u1 (copy), u7 (ref), u3 (copy), u8 (ref), PartCache (copy), u9 (ref), Scatter (copy), u2 (copy), u10 (ref), u6 (ref), RunService (copy), Update (copy)
    local v37 = u1[p36];
    local Route = v37.Route;
    local Tangents = v37.Tangents;

    if not (u7 and u7.Parent) then
        table.clear(u3);
        u7 = Instance.new("Model");
        u7.Name = "KernelPanicLightning";
        u8 = Instance.new("Highlight");
        u8.FillColor = Color3.new();
        u8.OutlineColor = Color3.new();
        u8.FillTransparency = 0;
        u8.OutlineTransparency = 0;
        u8.DepthMode = Enum.HighlightDepthMode.Occluded;
        u8.Parent = u7;
        u7.Parent = workspace.Thrown;
    end;

    u8.Enabled = true;
    local table_create_ret = table.create(16);
    local table_create_ret2 = table.create(15);
    local table_create_ret3 = table.create(15);
    local table_create_ret4 = table.create(15);

    for i = 1, 16 do
        table_create_ret[i] = p35 * Route[i];
        local _ = i;
    end;

    for i = 2, 15 do
        local v38 = p35:VectorToWorldSpace(Tangents[i - 1]);
        local v39 = v38:Cross(Vector3.new(0, 1, 0));

        if v39.Magnitude < 0.001 then
            v39 = v38:Cross(Vector3.new(0, 0, 1));
        end;

        local Unit = v39.Unit;
        table_create_ret2[i] = Unit;
        table_create_ret3[i] = v38:Cross(Unit).Unit;
        local _ = i;
    end;

    for i = 1, 15 do
        local table_remove_ret = table.remove(u3);

        if not table_remove_ret then
            table_remove_ret = PartCache:GetPart();
            u9 = table_remove_ret.Parent;
            table_remove_ret.Anchored = true;
            table_remove_ret.CanCollide = false;
            table_remove_ret.CanQuery = false;
            table_remove_ret.CanTouch = false;
            table_remove_ret.CastShadow = true;
            table_remove_ret.Material = Enum.Material.Neon;
            table_remove_ret.Color = Color3.new(1, 0, 0);
            table_remove_ret.Transparency = 0;
            table_remove_ret.Parent = u7;
        end;

        table_create_ret4[i] = table_remove_ret;
        local _ = i;
    end;

    local v40 = {
        Age = 0,
        Waited = 0,
        Kind = v37,
        Base = table_create_ret,
        Rights = table_create_ret2,
        Ups = table_create_ret3,
        Points = table.clone(table_create_ret),
        Parts = table_create_ret4,
        Placed = table.create(15, false)
    };
    Scatter(v40);
    table.insert(u2, v40);
    u10 = 0;

    if not u6 then
        u6 = RunService.Heartbeat:Connect(Update);
    end;
end;