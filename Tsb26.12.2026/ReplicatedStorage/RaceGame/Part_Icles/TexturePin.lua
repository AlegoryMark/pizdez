-- ModuleScript: TexturePin
-- Path: ReplicatedStorage/RaceGame/Part_Icles/TexturePin

-- Decompiled with Potassium's decompiler.

local ContentProvider = game:GetService("ContentProvider");
local GuiHost = require(script.Parent.GuiHost);
local TextureProps = require(script.Parent.TextureProps);
local u1 = {};
local u2 = nil;
local u3 = {};
local u4 = {};
local u5 = {};
local u6 = newproxy();

local function ensureGui() -- Line: 24
    -- upvalues: u2 (ref), GuiHost (copy)
    if u2 and u2.Parent then
        return u2;
    end;

    local v7 = GuiHost.resolveContainer();

    if not v7 then
        return nil;
    end;

    u2 = Instance.new("ScreenGui");
    u2.Name = "PartIclesTexturePin";
    u2.Archivable = false;
    u2.DisplayOrder = -999;
    u2.IgnoreGuiInset = true;
    u2.ResetOnSpawn = false;
    u2.Parent = v7;

    return u2;
end;

local function _resolveAssetId(p8) -- Line: 38
    -- upvalues: TextureProps (copy)
    if typeof(p8) == "string" then
        if p8 == "" or not p8 then
            p8 = nil;
        end;

        return p8;
    end;

    if typeof(p8) ~= "Instance" or p8:IsA("SurfaceAppearance") then
        return nil;
    end;

    local v9 = TextureProps.of(p8);

    return v9[1] and v9[1].content or nil;
end;

local function _appendAssetIds(p10, p11) -- Line: 45
    -- upvalues: TextureProps (copy)
    for _, v in ipairs(TextureProps.of(p10)) do
        table.insert(p11, v.content);
    end;
end;

function u1.pin(p12, p13) -- Line: 51
    -- upvalues: u6 (copy), TextureProps (copy), u3 (ref), u2 (ref), GuiHost (copy), u4 (ref), u5 (ref), ContentProvider (copy)
    if not p12 then
        return;
    end;

    local v14 = p13 or u6;
    local v15 = type(p12) == "table" and p12 and p12 or { p12 };
    local u16 = {};

    for _, v in ipairs(v15) do
        local v17;

        if typeof(v) == "string" then
            if v == "" or not v then
                v17 = nil;
            else
                v17 = v;
            end;
        elseif typeof(v) == "Instance" and not v:IsA("SurfaceAppearance") then
            local v18 = TextureProps.of(v);
            v17 = v18[1] and v18[1].content or nil;
        else
            v17 = nil;
        end;

        if v17 then
            if not u3[v17] then
                local v19;

                if u2 and u2.Parent then
                    v19 = u2;
                else
                    local v20 = GuiHost.resolveContainer();

                    if v20 then
                        u2 = Instance.new("ScreenGui");
                        u2.Name = "PartIclesTexturePin";
                        u2.Archivable = false;
                        u2.DisplayOrder = -999;
                        u2.IgnoreGuiInset = true;
                        u2.ResetOnSpawn = false;
                        u2.Parent = v20;
                        v19 = u2;
                    else
                        v19 = nil;
                    end;
                end;

                if not v19 then
                    break;
                end;

                local ImageLabel = Instance.new("ImageLabel");
                ImageLabel.Name = "Pin";
                ImageLabel.Image = v17;
                ImageLabel.Size = UDim2.fromOffset(1, 1);
                ImageLabel.Position = UDim2.fromOffset(0, 0);
                ImageLabel.BackgroundTransparency = 1;
                ImageLabel.ImageTransparency = 0.99;
                ImageLabel.BorderSizePixel = 0;
                ImageLabel.ZIndex = 1;
                ImageLabel.Parent = v19;
                u3[v17] = ImageLabel;
                table.insert(u16, ImageLabel);
            end;

            local v21 = u4[v17];

            if not v21 then
                v21 = {};
                u4[v17] = v21;
            end;

            v21[v14] = true;
            local v22 = u5[v14];

            if not v22 then
                v22 = {};
                u5[v14] = v22;
            end;

            v22[v17] = true;
        end;
    end;

    if #u16 > 0 then
        task.spawn(function() -- Line: 77
            -- upvalues: ContentProvider (ref), u16 (copy)
            pcall(ContentProvider.PreloadAsync, ContentProvider, u16);
        end);
    end;
end;

function u1.pinSubtree(p23) -- Line: 80
    -- upvalues: TextureProps (copy), u1 (copy)
    if not p23 then
        return;
    end;

    local v24 = {};

    for _, v in ipairs(TextureProps.of(p23)) do
        table.insert(v24, v.content);
    end;

    local success, result = pcall(p23.GetDescendants, p23);

    if success then
        for _, v in ipairs(result) do
            for _, v2 in ipairs(TextureProps.of(v)) do
                table.insert(v24, v2.content);
            end;
        end;
    end;

    if #v24 > 0 then
        u1.pin(v24, p23);
    end;
end;

function u1.isPinned(p25) -- Line: 91
    -- upvalues: u3 (ref)
    return u3[p25] ~= nil;
end;

function u1.count() -- Line: 93
    -- upvalues: u3 (ref)
    local v26 = 0;

    for _ in pairs(u3) do
        v26 = v26 + 1;
    end;

    return v26;
end;

function u1.unpin(p27, p28) -- Line: 97
    -- upvalues: u6 (copy), TextureProps (copy), u3 (ref), u4 (ref), u5 (ref)
    if not p27 then
        return;
    end;

    local v29 = p28 or u6;
    local v30 = type(p27) == "table" and p27 and p27 or { p27 };

    for _, v in ipairs(v30) do
        local v31;

        if typeof(v) == "string" then
            if v == "" or not v then
                v31 = nil;
            else
                v31 = v;
            end;
        elseif typeof(v) == "Instance" and not v:IsA("SurfaceAppearance") then
            local v32 = TextureProps.of(v);
            v31 = v32[1] and v32[1].content or nil;
        else
            v31 = nil;
        end;

        if v31 and u3[v31] then
            local v33 = u4[v31];

            if v33 then
                v33[v29] = nil;
            end;

            local v34 = u5[v29];

            if v34 then
                v34[v31] = nil;
            end;

            local v35 = false;

            if v33 then
                for _ in pairs(v33) do
                    v35 = true;
                    break;
                end;
            end;

            if not v35 then
                pcall(u3[v31].Destroy, u3[v31]);
                u3[v31] = nil;
                u4[v31] = nil;
            end;
        end;
    end;
end;

function u1.releaseOwner(p36) -- Line: 117
    -- upvalues: u5 (ref), u4 (ref), u3 (ref)
    if not p36 then
        return;
    end;

    local v37 = u5[p36];

    if not v37 then
        return;
    end;

    for i in pairs(v37) do
        local v38 = u4[i];

        if v38 then
            v38[p36] = nil;
        end;

        local v39 = false;

        if v38 then
            for _ in pairs(v38) do
                v39 = true;
                break;
            end;
        end;

        if not v39 and u3[i] then
            pcall(u3[i].Destroy, u3[i]);
            u3[i] = nil;
            u4[i] = nil;
        end;
    end;

    u5[p36] = nil;
end;

function u1.unpinSubtree(p40) -- Line: 132
    -- upvalues: TextureProps (copy), u1 (copy)
    if not p40 then
        return;
    end;

    local v41 = {};

    for _, v in ipairs(TextureProps.of(p40)) do
        table.insert(v41, v.content);
    end;

    local success, result = pcall(p40.GetDescendants, p40);

    if success then
        for _, v in ipairs(result) do
            for _, v2 in ipairs(TextureProps.of(v)) do
                table.insert(v41, v2.content);
            end;
        end;
    end;

    if #v41 > 0 then
        u1.unpin(v41, p40);
    end;
end;

function u1.clear() -- Line: 143
    -- upvalues: u3 (ref), u4 (ref), u5 (ref), u2 (ref)
    u3 = {};
    u4 = {};
    u5 = {};

    if u2 then
        pcall(u2.Destroy, u2);
        u2 = nil;
    end;
end;

return u1;