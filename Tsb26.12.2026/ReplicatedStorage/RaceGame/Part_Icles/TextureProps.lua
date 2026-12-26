-- ModuleScript: TextureProps
-- Path: ReplicatedStorage/RaceGame/Part_Icles/TextureProps

-- Decompiled with Potassium's decompiler.

local u1 = {
    Decal = { "Texture" },
    Texture = { "Texture" },
    ParticleEmitter = { "Texture" },
    Beam = { "Texture" },
    Trail = { "Texture" },
    ImageLabel = { "Image" },
    ImageButton = { "Image" },
    SpecialMesh = { "TextureId" },
    MeshPart = { "TextureID" },
    SurfaceAppearance = { "ColorMap", "NormalMap", "MetalnessMap", "RoughnessMap" }
};
local v2 = {};
local v3 = {};
local u4 = {
    SurfaceAppearance = true
};

for i in pairs(u1) do
    table.insert(v2, i);
end;

table.sort(v2);
v3.SELECTOR = table.concat(v2, ", ");

function v3.holds(p5) -- Line: 43
    -- upvalues: u1 (copy)
    return u1[p5.ClassName] ~= nil;
end;

function v3.of(u6) -- Line: 47
    -- upvalues: u1 (copy), u4 (copy)
    local v7 = u1[u6.ClassName];
    local v8 = {};

    if not v7 then
        return v8;
    end;

    local v9 = u4[u6.ClassName];

    for i, v in ipairs(v7) do
        local v10;

        if v9 then
            local v11;
            v11, v10 = pcall(function() -- Line: 57
                -- upvalues: u6 (copy), v (copy)
                return u6[v];
            end);

            if not v11 then
                v10 = nil;
            end;
        else
            v10 = u6[v];
        end;

        if type(v10) == "string" and v10 ~= "" then
            table.insert(v8, {
                property = v,
                content = v10,
                primary = i == 1
            });
        end;
    end;

    return v8;
end;

return v3;