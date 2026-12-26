-- ModuleScript: LightningModule
-- Path: ReplicatedStorage/Resources/LightningModule

-- Decompiled with Potassium's decompiler.

local v1 = {};
local AssetService = game:GetService("AssetService");
local RunService = game:GetService("RunService");
local u2 = 0;
local u3 = {};

local function warnThrottled(p4, p5, p6) -- Line: 12
    -- upvalues: u3 (copy)
    local os_clock_ret = os.clock();

    if ((type(p5) ~= "number" or (p5 <= 0 or not p5)) and 0.2 or p5) > os_clock_ret - (u3[p4] or 0) then
        return;
    end;

    u3[p4] = os_clock_ret;
    warn("[LightningV2ModuleDiag] " .. tostring(p6));
end;

local function fmtVec3(p7) -- Line: 23
    if typeof(p7) == "Vector3" then
        return string.format("(%.2f, %.2f, %.2f)", p7.X, p7.Y, p7.Z);
    end;

    return tostring(p7);
end;

local u8 = {
    Thickness = 0.35,
    JitterScale = 1,
    Generations = 5,
    Duration = 0.35,
    TravelTime = 0,
    DriftSpeed = 0.5,
    DriftAmp = 0.5,
    DriftFreq = 0.2,
    TextureRes = 128,
    SparksEnabled = false,
    SparkCount = 6,
    SparkLength = 5,
    SparkThickness = 0.15,
    Color = Color3.fromRGB(158, 197, 238)
};
local u9 = nil;

local function GetElectricTexture(u10) -- Line: 58
    -- upvalues: u9 (ref), AssetService (copy)
    if u9 then
        return u9;
    end;

    local success, result = pcall(function() -- Line: 61
        -- upvalues: AssetService (ref), u10 (copy)
        return AssetService:CreateEditableImage({
            Size = Vector2.new(u10, u10)
        });
    end);

    if not success then
        return nil;
    end;

    local buffer_create_ret = buffer.create(u10 * u10 * 4);

    for i = 0, u10 - 1 do
        local v11 = i;

        for i2 = 0, u10 - 1 do
            local v12 = math.noise(i2 * 0.1, v11 * 0.5, 999) + 0.5;
            local v13 = math.clamp(v12, 0, 1) * (1 - (math.abs(i2 / u10 - 0.5) * 2) ^ 2) * 255;
            local math_floor_ret = math.floor(v13);
            local v14 = (v11 * u10 + i2) * 4;
            buffer.writeu8(buffer_create_ret, v14, 255);
            buffer.writeu8(buffer_create_ret, v14 + 1, 255);
            buffer.writeu8(buffer_create_ret, v14 + 2, 255);
            buffer.writeu8(buffer_create_ret, v14 + 3, math_floor_ret);
            local _ = i2;
        end;
    end;

    result:WritePixelsBuffer(Vector2.zero, Vector2.new(u10, u10), buffer_create_ret);
    u9 = result;

    return result;
end;

local function GetCurrentPosition(p15) -- Line: 89
    if typeof(p15) == "Vector3" then
        return p15;
    end;

    if typeof(p15) == "Instance" then
        if p15:IsA("Attachment") then
            return p15.WorldPosition;
        end;

        if p15:IsA("BasePart") then
            return p15.Position;
        end;
    end;

    return (typeof(p15) ~= "table" or not p15.Part) and Vector3.new(0, 0, 0) or p15.Part.CFrame:PointToWorldSpace(p15.Position or Vector3.new(0, 0, 0));
end;

local function GenerateFractalPoints(p16, p17, p18, p19) -- Line: 102
    -- upvalues: fmtVec3 (copy), u3 (copy)
    local v20 = { p16, p17 };

    for i = 1, p19 do
        local v21 = {};
        table.insert(v21, v20[1]);
        local v22 = i;

        for i2 = 1, #v20 - 1 do
            local v23 = v20[i2];
            local v24 = v20[i2 + 1];
            local v25 = v24 - v23;

            if v25.Magnitude < 1e-6 then
                local string_format = string.format;
                local v26;

                if typeof(v23) == "Vector3" then
                    v26 = string.format("(%.2f, %.2f, %.2f)", v23.X, v23.Y, v23.Z);
                else
                    v26 = tostring(v23);
                end;

                local v27 = string_format("GenerateFractalPoints zero segment gen=%d idx=%d p1=%s p2=%s", v22, i2, v26, fmtVec3(v24));
                local os_clock_ret = os.clock();

                if os_clock_ret - (u3.fractal_zero_seg or 0) >= 0.2 then
                    u3.fractal_zero_seg = os_clock_ret;
                    warn("[LightningV2ModuleDiag] " .. tostring(v27));
                end;
            end;

            local Unit = v25.Unit;
            local v28 = math.random() - 0.5;
            local v29 = math.random() - 0.5;
            local v30 = math.random() - 0.5;
            local v31 = Unit:Cross((Vector3.new(v28, v29, v30)));

            if v31.Magnitude < 0.001 then
                v31 = Unit:Cross(Vector3.new(0, 1, 0));
            end;

            local v32 = (v23 + v24) / 2 + v31.Unit * (math.random() - 0.5) * p18;
            table.insert(v21, v32);
            table.insert(v21, v24);
            local _ = i2;
        end;

        p18 = p18 / 2;
        v20 = v21;
    end;

    return v20;
end;

function v1.Cast(p33, p34, p35) -- Line: 134
    -- upvalues: u2 (ref), u8 (copy), AssetService (copy), GetCurrentPosition (copy), u3 (copy), GenerateFractalPoints (copy), fmtVec3 (copy), RunService (copy)
    if u2 >= 16 then
        return;
    end;

    local u36 = setmetatable({}, {
        __index = u8
    });

    if p35 then
        for i, v in pairs(p35) do
            u36[i] = v;
        end;
    end;

    local success, result = pcall(function() -- Line: 142
        -- upvalues: AssetService (ref)
        return AssetService:CreateEditableMesh();
    end);

    if not (success and result) then
        warn("Lightning: Memory limit reached, skipping bolt.");

        return;
    end;

    u2 = u2 + 1;
    local u37 = false;

    local function release() -- Line: 153
        -- upvalues: u37 (ref), u2 (ref)
        if u37 then
            return;
        end;

        u37 = true;
        u2 = u2 - 1;
    end;

    local v38 = GetCurrentPosition(p33);
    local v39 = GetCurrentPosition(p34);
    local Magnitude = (v39 - v38).Magnitude;

    if Magnitude < 0.01 then
        local string_format = string.format;
        local v40;

        if typeof(v38) == "Vector3" then
            v40 = string.format("(%.2f, %.2f, %.2f)", v38.X, v38.Y, v38.Z);
        else
            v40 = tostring(v38);
        end;

        local v41;

        if typeof(v39) == "Vector3" then
            v41 = string.format("(%.2f, %.2f, %.2f)", v39.X, v39.Y, v39.Z);
        else
            v41 = tostring(v39);
        end;

        local v42 = string_format("Cast zero-length start=%s end=%s len=%.5f", v40, v41, Magnitude);
        local os_clock_ret = os.clock();

        if os_clock_ret - (u3.cast_zero_len or 0) >= 0.2 then
            u3.cast_zero_len = os_clock_ret;
            warn("[LightningV2ModuleDiag] " .. tostring(v42));
        end;
    end;

    local v43 = GenerateFractalPoints(v38, v39, Magnitude / u36.JitterScale, u36.Generations);
    local u44 = {
        {
            points = v43,
            width = u36.Thickness
        }
    };

    if u36.SparksEnabled and u36.SparkCount > 0 then
        for i = 1, u36.SparkCount do
            local v45 = v43[math.random(1, #v43)];
            local v46 = math.random() - 0.5;
            local v47 = math.random() - 0.5;
            local v48 = math.random() - 0.5;
            local v49 = {
                points = GenerateFractalPoints(v45, v45 + Vector3.new(v46, v47, v48).Unit * u36.SparkLength, u36.SparkLength / 1.5, 3),
                width = u36.SparkThickness
            };
            table.insert(u44, v49);
            local _ = i;
        end;
    end;

    local u50 = {};
    local u51 = math.random() * 1000;

    local function RenderStrip(p52, p53) -- Line: 190
        -- upvalues: u36 (copy), fmtVec3 (ref), u3 (ref), result (copy), u50 (copy)
        local v54 = {};

        for i, v in ipairs(p52) do
            local v55 = (i - 1) / (#p52 - 1);
            local v56 = p53 < u36.Thickness and i == #p52 and 0 or p53;
            local v57 = i < #p52 and p52[i + 1] - v or v - p52[i - 1];

            if v57.Magnitude < 1e-6 then
                local string_format_ret = string.format("RenderStrip zero forward delta idx=%d pos=%s", i, fmtVec3(v));
                local os_clock_ret = os.clock();

                if os_clock_ret - (u3.strip_zero_forward or 0) >= 0.2 then
                    u3.strip_zero_forward = os_clock_ret;
                    warn("[LightningV2ModuleDiag] " .. tostring(string_format_ret));
                end;
            end;

            local Unit = v57.Unit;
            local v58 = Unit:Cross(Vector3.new(0, 1, 0));

            if v58.Magnitude < 1e-6 then
                local string_format_ret = string.format("RenderStrip forward parallel to up idx=%d forward=%s", i, fmtVec3(Unit));
                local os_clock_ret = os.clock();

                if os_clock_ret - (u3.strip_right_cross_zero or 0) >= 0.2 then
                    u3.strip_right_cross_zero = os_clock_ret;
                    warn("[LightningV2ModuleDiag] " .. tostring(string_format_ret));
                end;
            end;

            local v59 = v58.Magnitude > 1e-6 and v58.Unit or Vector3.new(1, 0, 0);
            local Unit2 = v59:Cross(Unit).Unit;
            local v60 = result:AddVertex(v + v59 * v56);
            local v61 = result:AddVertex(v - v59 * v56);
            local v62 = result:AddVertex(v + Unit2 * v56);
            local v63 = result:AddVertex(v - Unit2 * v56);
            table.insert(u50, {
                node = {
                    idx = i,
                    w = p53 == u36.Thickness and (i == 1 or i == #p52) and 0 or 1,
                    t = v56,
                    ratio = v55,
                    c = v,
                    dir = v59,
                    dirUp = Unit2
                },
                v1 = v60,
                v2 = v61,
                v3 = v62,
                v4 = v63
            });
            local v64 = {
                v = {
                    v60,
                    v61,
                    v62,
                    v63
                },
                u = { result:AddUV(Vector2.new(0, v55)), (result:AddUV(Vector2.new(1, v55))) },
                c = result:AddColor(u36.Color, 1)
            };
            table.insert(v54, v64);
        end;

        for i = 1, #v54 - 1 do
            local v65 = v54[i];
            local v66 = v54[i + 1];
            local c = v65.c;
            local c2 = v66.c;

            local function AddQ(p67, p68, p69) -- Line: 240
                -- upvalues: result (ref)
                local v70 = result:AddTriangle(p67[1], p67[2], p67[3]);
                result:SetFaceUVs(v70, { p68[1], p68[2], p68[3] });
                result:SetFaceColors(v70, { p69[1], p69[2], p69[1] });
                local v71 = result:AddTriangle(p67[2], p67[4], p67[3]);
                result:SetFaceUVs(v71, { p68[2], p68[4], p68[3] });
                result:SetFaceColors(v71, { p69[2], p69[2], p69[1] });
            end;

            AddQ({
                v65.v[1],
                v66.v[1],
                v65.v[2],
                v66.v[2]
            }, {
                v65.u[1],
                v66.u[1],
                v65.u[2],
                v66.u[2]
            }, { c, c2 });
            AddQ({
                v65.v[2],
                v66.v[2],
                v65.v[1],
                v66.v[1]
            }, {
                v65.u[2],
                v66.u[2],
                v65.u[1],
                v66.u[1]
            }, { c, c2 });
            AddQ({
                v65.v[3],
                v66.v[3],
                v65.v[4],
                v66.v[4]
            }, {
                v65.u[1],
                v66.u[1],
                v65.u[2],
                v66.u[2]
            }, { c, c2 });
            AddQ({
                v65.v[4],
                v66.v[4],
                v65.v[3],
                v66.v[3]
            }, {
                v65.u[2],
                v66.u[2],
                v65.u[1],
                v66.u[1]
            }, { c, c2 });
            local _ = i;
        end;
    end;

    local success2, result2 = pcall(function() -- Line: 255
        -- upvalues: u44 (copy), RenderStrip (copy), AssetService (ref), result (copy)
        for _, v in ipairs(u44) do
            RenderStrip(v.points, v.width);
        end;

        return AssetService:CreateMeshPartAsync(Content.fromObject(result));
    end);

    if success2 and typeof(result2) == "Instance" then
        result2.CanQuery = false;
        result2.CanTouch = false;
        result2.Name = "LightningBolt";
        task.delay(10, function() -- Line: 269
            -- upvalues: result2 (copy), u37 (ref), u2 (ref)
            if result2 and result2.Parent then
                result2:Destroy();
            end;

            if u37 then
                return;
            end;

            u37 = true;
            u2 = u2 - 1;
        end);
        result2.Color = Color3.fromRGB(253, 250, 255);
        result2.Anchored = true;
        result2.CanCollide = false;
        result2.CastShadow = false;
        result2.Material = Enum.Material.Neon;
        result2.Parent = workspace.Terrain;
        result2.CFrame = CFrame.new(0, 0, 0);
        local u72 = {
            TimeScale = 1,
            IsActive = true,
            Object = result2
        };
        task.spawn(function() -- Line: 292
            -- upvalues: u36 (copy), u72 (copy), result2 (copy), RunService (ref), u50 (copy), result (copy), u51 (copy), u37 (ref), u2 (ref)
            local v73 = u36.TravelTime or 0;
            local v74 = u36.Duration + v73;
            local v75 = 0;

            while u72.IsActive and result2.Parent do
                v75 = v75 + RunService.Heartbeat:Wait() * u72.TimeScale;

                if v74 <= v75 then
                    break;
                end;

                local v76 = v73 <= 0 and 1 or math.clamp(v75 / v73, 0, 1);
                local v77 = v73 >= v75 and 0 or (v75 - v73) / u36.Duration;
                local v78 = 1 - math.pow(v77, 0.5);
                local v79 = v75 * u36.DriftSpeed;

                for _, v in ipairs(u50) do
                    local node = v.node;

                    if v76 < node.ratio then
                        result:SetPosition(v.v1, node.c);
                        result:SetPosition(v.v2, node.c);
                        result:SetPosition(v.v3, node.c);
                        result:SetPosition(v.v4, node.c);
                    else
                        local v80 = node.idx * u36.DriftFreq;
                        local math_noise_ret = math.noise(v80, v79, u51);
                        local math_noise_ret2 = math.noise(v80, v79, u51 + 100);
                        local math_noise_ret3 = math.noise(v80, v79, u51 + 200);
                        local v81 = Vector3.new(math_noise_ret, math_noise_ret2, math_noise_ret3) * u36.DriftAmp * node.w * (1 - v77);
                        local v82 = node.t * v78;
                        local v83 = node.c + v81;
                        result:SetPosition(v.v1, v83 + node.dir * v82);
                        result:SetPosition(v.v2, v83 - node.dir * v82);
                        result:SetPosition(v.v3, v83 + node.dirUp * v82);
                        result:SetPosition(v.v4, v83 - node.dirUp * v82);
                    end;
                end;
            end;

            u72.IsActive = false;

            if result2 then
                result2:Destroy();
            end;

            if result then
                result:Destroy();
            end;

            if u37 then
                return;
            end;

            u37 = true;
            u2 = u2 - 1;
        end);

        return u72;
    end;

    warn("Lightning: build/mesh failed: " .. tostring(result2));

    if result then
        result:Destroy();
    end;

    if not u37 then
        u37 = true;
        u2 = u2 - 1;
    end;
end;

return v1;