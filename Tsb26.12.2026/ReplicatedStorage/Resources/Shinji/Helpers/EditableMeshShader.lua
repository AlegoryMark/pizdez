-- ModuleScript: EditableMeshShader
-- Path: ReplicatedStorage/Resources/Shinji/Helpers/EditableMeshShader

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local AssetService = game:GetService("AssetService");
local u1 = {};
u1.__index = u1;
local u2 = {};
local u3 = nil;

local function UpdateShader(p4, p5) -- Line: 10
    p4.FixedTime = p4.FixedTime + p5;

    if p4.SpeedValue then
        p4.Time = p4.Time + p5 * p4.SpeedValue.Value;
    else
        p4.Time = p4.FixedTime;
    end;

    local Time = p4.Time;
    local EditableMesh = p4.EditableMesh;

    if not EditableMesh then
        local Mesh = p4.Mesh;
        Mesh.CFrame = Mesh.CFrame * CFrame.Angles(0, 0, -1.5707963267948966 * p5 * (not p4.SpeedValue and 1 or p4.SpeedValue.Value));

        return;
    end;

    local VertexCallback = p4.VertexCallback;

    if VertexCallback and #p4.VertexIds > 0 then
        local BasePositions = p4.BasePositions;
        local OutPositions = p4.OutPositions;

        for i = 1, #BasePositions do
            OutPositions[i] = VertexCallback(BasePositions[i], Time, p5);
            local _ = i;
        end;

        EditableMesh:BatchSetValues(p4.VertexIds, OutPositions);
    end;

    local FragmentCallback = p4.FragmentCallback;

    if FragmentCallback and #p4.UVIds > 0 then
        local BaseUVs = p4.BaseUVs;
        local OutUVs = p4.OutUVs;

        for i = 1, #BaseUVs do
            OutUVs[i] = FragmentCallback(BaseUVs[i], Time, p5);
            local _ = i;
        end;

        EditableMesh:BatchSetValues(p4.UVIds, OutUVs);
    end;
end;

local function GlobalUpdate(p6) -- Line: 44
    -- upvalues: u2 (copy), UpdateShader (copy)
    for i = #u2, 1, -1 do
        local v7 = u2[i];
        local v8;

        if v7 and v7.Mesh then
            UpdateShader(v7, p6);
            v8 = i;
        else
            v8 = i;
        end;
    end;
end;

local function ConnectLoop() -- Line: 53
    -- upvalues: u3 (ref), u2 (copy), RunService (copy), GlobalUpdate (copy)
    if not u3 and #u2 > 0 then
        u3 = RunService.PreRender:Connect(GlobalUpdate);
    end;
end;

local function DisconnectLoop() -- Line: 59
    -- upvalues: u3 (ref), u2 (copy)
    if u3 and #u2 == 0 then
        u3:Disconnect();
        u3 = nil;
    end;
end;

local u9 = {
    ["72292397630750"] = false
};

local function BuildTube() -- Line: 68
    -- upvalues: AssetService (copy)
    local u10 = AssetService:CreateEditableMesh();
    local u11 = {};
    local u12 = {};
    local u13 = {};

    for i = 0, 32 do
        local v14 = i * 3.141592653589793 / 16;
        local math_cos_ret = math.cos(v14);
        local math_sin_ret = math.sin(v14);
        u11[i] = u10:AddNormal((Vector3.new(-math_cos_ret, -math_sin_ret, 0)));
        u12[i] = {};
        u13[i] = {};
        local v15 = i;

        for i2 = 0, 24 do
            local v16 = i2 / 24;
            local v17 = u12[v15];
            local v18;

            if v15 == 32 then
                v18 = u12[0][i2];
            else
                v18 = u10:AddVertex((Vector3.new(math_cos_ret * 0.5, math_sin_ret * 0.5, v16 * 5 - 2.5)));
            end;

            v17[i2] = v18;
            u13[v15][i2] = u10:AddUV(Vector2.new(v15 / 32 + 0.25 - (1 - v16) ^ 2, v16));
            local _ = i2;
        end;
    end;

    local function Face(p19, p20, p21, p22, p23, p24) -- Line: 82
        -- upvalues: u10 (copy), u12 (copy), u13 (copy), u11 (copy)
        local v25 = u10:AddTriangle(u12[p19][p20], u12[p21][p22], u12[p23][p24]);
        u10:SetFaceUVs(v25, { u13[p19][p20], u13[p21][p22], u13[p23][p24] });
        u10:SetFaceNormals(v25, { u11[p19], u11[p21], u11[p23] });
    end;

    for i = 0, 31 do
        local v26 = i;

        for i2 = 0, 23 do
            Face(v26, i2, v26, i2 + 1, v26 + 1, i2 + 1);
            Face(v26, i2, v26 + 1, i2 + 1, v26 + 1, i2);
            local _ = i2;
        end;
    end;

    return u10;
end;

local function Source(p27) -- Line: 96
    -- upvalues: u9 (copy), BuildTube (copy), AssetService (copy)
    local string_match_ret = string.match(p27.MeshId, "%d+$");

    if string_match_ret == nil or u9[string_match_ret] == nil then
        return p27.MeshContent;
    end;

    if not u9[string_match_ret] then
        local v28 = BuildTube();
        local _, v29 = AssetService:CreateDataModelContentAsync(Content.fromObject(v28));
        v28:Destroy();
        u9[string_match_ret] = v29;
    end;

    return u9[string_match_ret];
end;

local function Spin(p30, p31, p32) -- Line: 108
    -- upvalues: u1 (copy)
    local u33 = setmetatable({
        FixedTime = 0,
        Time = 0,
        Mesh = p30,
        SpeedValue = p31
    }, u1);
    p30.Destroying:Once(function() -- Line: 110
        -- upvalues: u33 (copy)
        u33:Destroy();
    end);

    if not p32 then
        u33:Animate();
    end;

    return u33;
end;

function u1.new(u34, p35, p36, p37, p38) -- Line: 119
    -- upvalues: AssetService (copy), Source (copy), Spin (copy), u1 (copy)
    local success, result = pcall(function() -- Line: 120
        -- upvalues: AssetService (ref), Source (ref), u34 (copy)
        return AssetService:CreateEditableMeshAsync((Source(u34)));
    end);

    if not (success and result) then
        return Spin(u34, p37, p38);
    end;

    local success2, result2 = pcall(function() -- Line: 127
        -- upvalues: AssetService (ref), result (copy)
        return AssetService:CreateMeshPartAsync(Content.fromObject(result), {
            CollisionFidelity = Enum.CollisionFidelity.Box
        });
    end);

    if not (success2 and result2) then
        result:Destroy();

        return Spin(u34, p37, p38);
    end;

    if not u34:IsDescendantOf(workspace) then
        result2:Destroy();
        result:Destroy();

        return nil;
    end;

    u34:ApplyMesh(result2);
    result2:Destroy();
    local u39 = setmetatable({}, u1);
    u39.Mesh = u34;
    u39.EditableMesh = result;
    u39.VertexCallback = p35;
    u39.FragmentCallback = p36;
    u39.SpeedValue = p37;
    u39.FixedTime = 0;
    u39.Time = 0;
    u39.VertexIds = result:GetVertices();
    u39.BasePositions = #u39.VertexIds <= 0 and {} or result:BatchGetValues(u39.VertexIds);
    u39.OutPositions = table.create(#u39.VertexIds);
    u39.UVIds = result:GetUVs();
    u39.BaseUVs = #u39.UVIds <= 0 and {} or result:BatchGetValues(u39.UVIds);
    u39.OutUVs = table.create(#u39.UVIds);
    u34.Destroying:Once(function() -- Line: 159
        -- upvalues: u39 (copy)
        u39:Destroy();
    end);

    if not p38 then
        u39:Animate();
    end;

    return u39;
end;

function u1.Animate(p40) -- Line: 170
    -- upvalues: u2 (copy), u3 (ref), RunService (copy), GlobalUpdate (copy)
    if p40.Destroyed or table.find(u2, p40) then
        return;
    end;

    table.insert(u2, p40);

    if not u3 and #u2 > 0 then
        u3 = RunService.PreRender:Connect(GlobalUpdate);
    end;
end;

function u1.Stop(p41) -- Line: 176
    -- upvalues: u2 (copy), u3 (ref)
    local table_find_ret = table.find(u2, p41);

    if table_find_ret then
        table.remove(u2, table_find_ret);
    end;

    if u3 and #u2 == 0 then
        u3:Disconnect();
        u3 = nil;
    end;
end;

function u1.Destroy(p42) -- Line: 184
    if p42.Destroyed then
        return;
    end;

    p42:Stop();

    if p42.EditableMesh then
        p42.EditableMesh:Destroy();
    end;

    table.clear(p42);
    p42.Destroyed = true;
end;

return u1;