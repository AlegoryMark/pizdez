-- ModuleScript: Gradient
-- Path: ReplicatedStorage/Resources/Zombie/CutThroughFX/VoidEmitter/Runtime/Gradient

-- Decompiled with Potassium's decompiler.

local AssetService = game:GetService("AssetService");
local Schema = require(script.Parent.Schema);
local v1 = {};

local function primitive(p2) -- Line: 7
    -- upvalues: AssetService (copy)
    local v3 = AssetService:CreateEditableMesh();
    assert(v3, "Couldn\'t allocate an EditableMesh");

    if not p2:IsA("Part") or p2.Shape ~= Enum.PartType.Ball then
        for _, v in { { Vector3.new(1, 0, 0), Vector3.new(0, 1, 0), Vector3.new(0, 0, 1) }, { Vector3.new(-1, -0, -0), Vector3.new(0, 1, 0), Vector3.new(-0, -0, -1) }, { Vector3.new(0, 1, 0), Vector3.new(0, 0, 1), Vector3.new(1, 0, 0) }, { Vector3.new(-0, -1, -0), Vector3.new(0, 0, 1), Vector3.new(-1, -0, -0) }, { Vector3.new(0, 0, 1), Vector3.new(1, 0, 0), Vector3.new(0, 1, 0) }, { Vector3.new(-0, -0, -1), Vector3.new(1, 0, 0), Vector3.new(-0, -1, -0) } } do
            local v4 = v;
            local v5 = {};

            for i = 0, 8 do
                v5[i] = {};
                local v6 = i;

                for i2 = 0, 8 do
                    v5[v6][i2] = v3:AddVertex(v4[1] * 0.5 + v4[2] * (i2 / 8 - 0.5) + v4[3] * (v6 / 8 - 0.5));
                    local _ = i2;
                end;
            end;

            for i = 0, 7 do
                local v7 = i;

                for i2 = 0, 7 do
                    v3:AddTriangle(v5[v7][i2], v5[v7][i2 + 1], v5[v7 + 1][i2 + 1]);
                    v3:AddTriangle(v5[v7][i2], v5[v7 + 1][i2 + 1], v5[v7 + 1][i2]);
                    local _ = i2;
                end;
            end;
        end;

        return v3;
    end;

    local v8 = {};

    for i = 0, 12 do
        v8[i] = {};
        local v9 = 3.141592653589793 * i / 12;
        local v10 = i;

        for i2 = 0, 23 do
            local v11 = 6.283185307179586 * i2 / 24;
            local v12 = v8[v10];
            local v13 = math.sin(v9) * math.cos(v11);
            local math_cos_ret = math.cos(v9);
            local v14 = math.sin(v9) * math.sin(v11);
            v12[i2] = v3:AddVertex(Vector3.new(v13, math_cos_ret, v14) * 0.5);
            local _ = i2;
        end;
    end;

    for i = 0, 11 do
        local v15 = i;

        for i2 = 0, 23 do
            local v16 = (i2 + 1) % 24;
            v3:AddTriangle(v8[v15][i2], v8[v15 + 1][i2], v8[v15 + 1][v16]);
            v3:AddTriangle(v8[v15][i2], v8[v15 + 1][v16], v8[v15][v16]);
            local _ = i2;
        end;
    end;

    return v3;
end;

function v1.Prepare(u17, u18) -- Line: 49
    -- upvalues: AssetService (copy), primitive (copy), Schema (copy)
    local u19 = nil;
    local u20 = nil;
    local success, result = pcall(function() -- Line: 51
        -- upvalues: u17 (copy), u19 (ref), AssetService (ref), primitive (ref), u18 (copy), Schema (ref), u20 (ref)
        local v21 = u17:FindFirstChildOfClass("SpecialMesh");

        if u17:IsA("MeshPart") then
            u19 = AssetService:CreateEditableMeshAsync(u17.MeshContent, {
                FixedSize = false
            });
        elseif v21 and v21.MeshType == Enum.MeshType.FileMesh then
            u19 = AssetService:CreateEditableMeshAsync(Content.fromUri(v21.MeshId), {
                FixedSize = false
            });
        else
            local v22 = u17:IsA("Part") and (u17.Shape == Enum.PartType.Block and true or u17.Shape == Enum.PartType.Ball);
            assert(v22, "Surface gradients need a MeshPart, block or sphere");
            u19 = primitive(u17);
        end;

        assert(u19, "EditableMesh unavailable");
        local Vertices = u19:GetVertices();
        local v23 = (1 / 0);
        local v24 = (-1 / 0);

        for _, v in Vertices do
            local v25 = u19:GetPosition(v)[u18.GradientAxis];
            v23 = math.min(v23, v25);
            v24 = math.max(v24, v25);
        end;

        local v26 = {};

        for _, v in Vertices do
            local v27 = (u19:GetPosition(v)[u18.GradientAxis] - v23) / math.max(0.00001, v24 - v23);
            v26[v] = u19:AddColor(Schema.ColorAt(u18.SurfaceColors, v27), 1);
        end;

        for _, v in u19:GetFaces() do
            local v28 = {};

            for _, v2 in u19:GetFaceVertices(v) do
                table.insert(v28, v26[v2]);
            end;

            u19:SetFaceColors(v, v28);
        end;

        u20 = AssetService:CreateMeshPartAsync(Content.fromObject(u19));
        u20.Size = u17.Size;

        if v21 then
            u20.Size = v21.Scale;
        end;

        u20.DoubleSided = true;
        u20.Material = u17.Material;
        u20.Color = Color3.new(1, 1, 1);
        u20.Anchored = true;
        u20.CanCollide = false;
    end);

    if not success then
        if u20 then
            u20:Destroy();
        end;

        if u19 then
            u19:Destroy();
        end;

        error("Surface gradient: " .. tostring(result), 0);
    end;

    return {
        part = u20,
        mesh = u19
    };
end;

return v1;