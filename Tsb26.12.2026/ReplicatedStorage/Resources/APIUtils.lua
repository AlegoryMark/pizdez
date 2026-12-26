-- ModuleScript: APIUtils
-- Path: ReplicatedStorage/Resources/APIUtils

-- Decompiled with Potassium's decompiler.

local v1 = {};
local u2 = {};
local AssetService = game:GetService("AssetService");
local u3 = { {
        x1 = 0.39487179487179486,
        y1 = 0.13237924865831843,
        x2 = 0.611965811965812,
        y2 = 0.3595706618962433
    }, {
        x1 = 0.03076923076923077,
        y1 = 0.6350626118067979,
        x2 = 0.24786324786324787,
        y2 = 0.8622540250447227
    }, {
        x1 = 0.582905982905983,
        y1 = 0.6350626118067979,
        x2 = 0.8,
        y2 = 0.8622540250447227
    } };
local u4 = { {
        x1 = 0.03076923076923077,
        y1 = 0.6350626118067979,
        x2 = 0.24786324786324787,
        y2 = 0.8622540250447227
    }, {
        x1 = 0.582905982905983,
        y1 = 0.6350626118067979,
        x2 = 0.8,
        y2 = 0.8622540250447227
    } };

local function isInArea(p5, p6, p7, p8, p9) -- Line: 30
    for _, v in ipairs(p9) do
        if v.x1 * p7 <= p5 and (p5 <= v.x2 * p7 and (v.y1 * p8 <= p6 and p6 <= v.y2 * p8)) then
            return true;
        end;
    end;

    return false;
end;

function v1.getClothingColor(p10: userdata) -- Line: 43
    -- upvalues: u3 (copy), u4 (copy), u2 (copy), AssetService (copy), isInArea (copy)
    if not p10 then
        return nil;
    end;

    local v11 = nil;
    local v12 = nil;
    local v13 = false;

    if p10:IsA("Shirt") then
        v11 = p10.ShirtTemplate;
        v12 = u3;
    elseif p10:IsA("Pants") then
        v11 = p10.PantsTemplate;
        v12 = u4;
    else
        if not p10:IsA("Accessory") then
            return nil;
        end;

        if p10.AccessoryType ~= Enum.AccessoryType.Hat and p10.AccessoryType ~= Enum.AccessoryType.Hair then
            return nil;
        end;

        v13 = true;
    end;

    local function extractAssetId(p14: string?) -- Line: 67
        if p14 and p14 ~= "" then
            return string.match(p14, "%d+");
        end;

        return nil;
    end;

    local function getAccessoryTextureId(p15: userdata) -- Line: 74
        local Handle = p15:FindFirstChild("Handle");

        if not Handle then
            return nil;
        end;

        if Handle:IsA("MeshPart") then
            local TextureID = Handle.TextureID;
            local v16;

            if TextureID and TextureID ~= "" then
                v16 = string.match(TextureID, "%d+");
            else
                v16 = nil;
            end;

            if v16 then
                return v16;
            end;
        end;

        local v17 = Handle:FindFirstChildOfClass("SpecialMesh");

        if v17 then
            local TextureId = v17.TextureId;
            local v18;

            if TextureId and TextureId ~= "" then
                v18 = string.match(TextureId, "%d+");
            else
                v18 = nil;
            end;

            if v18 then
                return v18;
            end;
        end;

        local v19 = Handle:FindFirstChildOfClass("Decal");

        if v19 then
            local Texture = v19.Texture;
            local v20;

            if Texture and Texture ~= "" then
                v20 = string.match(Texture, "%d+");
            else
                v20 = nil;
            end;

            if v20 then
                return v20;
            end;
        end;

        return nil;
    end;

    local v21;

    if v13 then
        v21 = getAccessoryTextureId(p10);

        if not v21 then
            local Handle = p10:FindFirstChild("Handle");

            if Handle and Handle:IsA("BasePart") then
                return Handle.Color;
            end;

            return nil;
        end;
    else
        if v11 and v11 ~= "" then
            v21 = string.match(v11, "%d+");
        else
            v21 = nil;
        end;

        if not v21 then
            return nil;
        end;
    end;

    local v22 = (v13 and "a" or (v12 == u3 and "s" or "p")) .. v21;

    if u2[v22] then
        return u2[v22];
    end;

    local u23 = "rbxthumb://type=Asset&id=" .. v21 .. "&w=420&h=420";
    local success, result = pcall(function() -- Line: 125
        -- upvalues: AssetService (ref), u23 (copy)
        return AssetService:CreateEditableImageAsync(Content.fromUri(u23));
    end);

    if not (success and result) then
        return nil;
    end;

    local X = result.Size.X;
    local Y = result.Size.Y;
    local v24 = result:ReadPixelsBuffer(Vector2.zero, result.Size);
    result:Destroy();
    local v25 = {};
    local v26 = 0;

    for i = 0, Y - 1, 3 do
        local v27 = i;

        for i2 = 0, X - 1, 3 do
            local v28;

            if v13 or isInArea(i2, v27, X, Y, v12) then
                local v29 = (v27 * X + i2) * 4;

                if buffer.readu8(v24, v29 + 3) > 200 then
                    local buffer_readu8_ret = buffer.readu8(v24, v29);
                    local buffer_readu8_ret2 = buffer.readu8(v24, v29 + 1);
                    local buffer_readu8_ret3 = buffer.readu8(v24, v29 + 2);

                    if buffer_readu8_ret < 30 and (buffer_readu8_ret2 < 30 and buffer_readu8_ret3 < 30) then
                        v28 = i2;
                    else
                        local v30 = math.floor(buffer_readu8_ret / 25) * 25;
                        local v31 = math.floor(buffer_readu8_ret2 / 25) * 25;
                        local v32 = math.floor(buffer_readu8_ret3 / 25) * 25;
                        local v33 = v30 .. "_" .. v31 .. "_" .. v32;

                        if not v25[v33] then
                            v25[v33] = {
                                Count = 0,
                                Color = Color3.fromRGB(v30, v31, v32)
                            };
                        end;

                        local v34 = v25[v33];
                        v34.Count = v34.Count + 1;
                        v26 = v26 + 1;
                        v28 = i2;
                    end;
                else
                    v28 = i2;
                end;
            else
                v28 = i2;
            end;
        end;
    end;

    if v26 == 0 then
        if v13 then
            local Handle = p10:FindFirstChild("Handle");

            if Handle and Handle:IsA("BasePart") then
                return Handle.Color;
            end;
        end;

        return nil;
    end;

    local v35 = {};

    for _, v in pairs(v25) do
        table.insert(v35, v);
    end;

    table.sort(v35, function(p36, p37) -- Line: 190
        return p36.Count > p37.Count;
    end);

    if #v35 <= 0 then
        return nil;
    end;

    u2[v22] = v35[1].Color;

    return v35[1].Color;
end;

local u38 = { { 165, 555, 74, 202 } };
local u39 = { { 19, 281, 355, 483 }, { 308, 570, 355, 483 } };
local u40 = {};

local function readTemplate(u41) -- Line: 207
    -- upvalues: AssetService (copy)
    local success, result = pcall(function() -- Line: 208
        -- upvalues: AssetService (ref), u41 (copy)
        return AssetService:CreateEditableImageAsync(Content.fromUri("rbxthumb://type=Asset&id=" .. u41 .. "&w=420&h=420"));
    end);

    if not (success and result) then
        return nil;
    end;

    local v42 = {
        Width = result.Size.X,
        Height = result.Size.Y,
        Data = result:ReadPixelsBuffer(Vector2.zero, result.Size)
    };
    result:Destroy();

    return v42;
end;

local function wornColor(p43, p44, p45) -- Line: 223
    local v46 = Vector3.new(p45.R, p45.G, p45.B) * 255;
    local v47 = 0;
    local v48 = nil;
    local v49 = 0;
    local v50 = {};

    for _, v in ipairs(p43) do
        local v51 = v;

        for i = v[3], v[4] - 1, 4 do
            local v52 = i;

            for i2 = v51[1], v51[2] - 1, 4 do
                v47 = v47 + 1;
                local v53 = i2;
                local v54 = nil;

                for _, v2 in ipairs(p44) do
                    local math_floor_ret = math.floor(v53 / 585 * v2.Width);
                    local v55 = (math.floor(v52 / 559 * v2.Height) * v2.Width + math_floor_ret) * 4;

                    if buffer.readu8(v2.Data, v55 + 3) > 127 then
                        local buffer_readu8_ret = buffer.readu8(v2.Data, v55);
                        local buffer_readu8_ret2 = buffer.readu8(v2.Data, v55 + 1);
                        local buffer_readu8_ret3 = buffer.readu8(v2.Data, v55 + 2);
                        v54 = Vector3.new(buffer_readu8_ret, buffer_readu8_ret2, buffer_readu8_ret3);
                        break;
                    end;
                end;

                if v54 and (v54 - v46).Magnitude >= 40 then
                    local v56 = v54 // 32;
                    local v57 = v50[v56];

                    if not v57 then
                        v57 = {
                            Count = 0,
                            Sum = Vector3.new(0, 0, 0)
                        };
                        v50[v56] = v57;
                    end;

                    v57.Count = v57.Count + 1;
                    v57.Sum = v57.Sum + v54;

                    if not v48 or v57.Count > v48.Count then
                        v48 = v57;
                    end;
                else
                    v49 = v49 + 1;
                end;
            end;
        end;
    end;

    if not v48 or v49 / v47 >= 0.45 then
        return p45;
    end;

    local v58 = v48.Sum / v48.Count;

    return Color3.fromRGB(v58.X, v58.Y, v58.Z);
end;

function v1.getLimbColors(p59) -- Line: 265
    -- upvalues: u40 (copy), readTemplate (copy), wornColor (copy), u38 (copy), u39 (copy)
    local v60 = p59:FindFirstChildOfClass("Shirt");
    local v61 = p59:FindFirstChildOfClass("Pants");
    local v62 = { v60 and string.match(v60.ShirtTemplate, "%d+") or false, v61 and string.match(v61.PantsTemplate, "%d+") or false };
    local Color = p59.Head.Color;
    local Color2 = p59.Torso.Color;
    local Color4 = p59["Left Leg"].Color;
    local table_concat_ret = table.concat({
        tostring(v62[1]),
        tostring(v62[2]),
        Color:ToHex(),
        Color2:ToHex(),
        Color4:ToHex()
    }, "_");

    if u40[table_concat_ret] then
        return u40[table_concat_ret];
    end;

    local u63 = 0;
    local u64 = {};

    for i, v in ipairs(v62) do
        if v then
            u63 = u63 + 1;
            task.spawn(function() -- Line: 281
                -- upvalues: u64 (copy), i (copy), readTemplate (ref), v (copy), u63 (ref)
                u64[i] = readTemplate(v);
                u63 = u63 - 1;
            end);
        end;
    end;

    while u63 > 0 do
        task.wait();
    end;

    local v65 = {};

    if u64[1] then
        table.insert(v65, u64[1]);
    end;

    if u64[2] then
        table.insert(v65, u64[2]);
    end;

    local v66 = {
        Head = Color,
        Body = wornColor(u38, v65, Color2),
        Leg = wornColor(u39, { u64[2] }, Color4)
    };

    if (u64[1] or not v62[1]) and (u64[2] or not v62[2]) then
        u40[table_concat_ret] = v66;
    end;

    return v66;
end;

return v1;