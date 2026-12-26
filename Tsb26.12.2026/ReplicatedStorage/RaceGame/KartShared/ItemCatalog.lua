-- ModuleScript: ItemCatalog
-- Path: ReplicatedStorage/RaceGame/KartShared/ItemCatalog

-- Decompiled with Potassium's decompiler.

local KartConfig = require(script.Parent:WaitForChild("KartConfig"));
local u1 = {
    items = {
        {
            id = "InkPotion",
            tool = "Ink Potion",
            short = "INK",
            icon = "rbxassetid://88140522977559",
            weight = 1,
            lead = 5,
            trail = 1,
            onOthers = true,
            throw = true,
            iconCentre = Vector2.new(0.499, 0.56)
        },
        {
            id = "IcePotion",
            tool = "Ice Potion",
            short = "ICE",
            icon = "rbxassetid://90137466552046",
            weight = 1,
            lead = 3,
            trail = 2,
            onOthers = true,
            throw = true,
            iconCentre = Vector2.new(0.497, 0.5)
        },
        {
            id = "Lightning",
            tool = "Lightning in a Bottle",
            short = "LIGHTNING",
            icon = "rbxassetid://90454570466142",
            weight = 1,
            lead = 1.5,
            trail = 3,
            onOthers = true,
            iconCentre = Vector2.new(0.491, 0.46)
        },
        {
            id = "RainbowGem",
            tool = "Rainbow Gem",
            short = "GEM",
            icon = "rbxassetid://129241359639628",
            weight = 1,
            lead = 0.5,
            trail = 4,
            iconCentre = Vector2.new(0.5, 0.5)
        },
        {
            id = "MagicWand",
            tool = "Magic Wand",
            short = "WAND",
            icon = "rbxassetid://133850473664651",
            weight = 1,
            lead = 0,
            trail = 4,
            onOthers = true,
            iconCentre = Vector2.new(0.48, 0.494)
        },
        {
            id = "Bomb",
            tool = "Bomb",
            short = "BOMB",
            icon = "rbxassetid://127115340317533",
            weight = 1,
            lead = 0,
            trail = 3,
            onOthers = true,
            iconCentre = Vector2.new(0.501, 0.56)
        },
        {
            id = "Shield",
            tool = "Shield",
            short = "SHIELD",
            icon = "rbxassetid://70644228113798",
            weight = 1,
            lead = 4,
            trail = 1,
            iconCentre = Vector2.new(0.498, 0.485)
        },
        {
            id = "Cookie",
            tool = "Cookie",
            short = "COOKIE",
            icon = "rbxassetid://99276227549524",
            weight = 1,
            lead = 1,
            trail = 3,
            iconCentre = Vector2.new(0.48, 0.518)
        }
    },
    byId = {}
};

for i, v in u1.items do
    v.index = i;
    u1.byId[v.id] = v;
end;

function u1.weightFor(p2, p3) -- Line: 101
    -- upvalues: KartConfig (copy)
    if p3 == nil or not (KartConfig.ItemOddsByPlace and (p2.lead ~= nil and p2.trail ~= nil)) then
        return math.max(p2.weight, 0);
    end;

    local math_clamp_ret = math.clamp(p3, 0, 1);

    return math.max(p2.lead + (p2.trail - p2.lead) * math_clamp_ret, 0);
end;

function u1.odds(p4) -- Line: 109
    -- upvalues: u1 (copy)
    local v5 = 0;
    local v6 = {};

    for _, v in u1.items do
        local v7 = u1.weightFor(v, p4);
        v5 = v5 + v7;
        table.insert(v6, {
            item = v,
            share = v7
        });
    end;

    for _, v in v6 do
        v.share = v5 <= 0 and 0 or v.share / v5;
    end;

    return v6;
end;

function u1.pick(p8, u9, u10, u11) -- Line: 122
    -- upvalues: u1 (copy)
    local function weightOf(p12) -- Line: 123
        -- upvalues: u10 (copy), u11 (copy), u1 (ref), u9 (copy)
        return (p12.id == u10 or u11 and p12.onOthers) and 0 or u1.weightFor(p12, u9);
    end;

    local v13 = 0;

    for _, v in u1.items do
        v13 = v13 + ((v.id == u10 or u11 and v.onOthers) and 0 or u1.weightFor(v, u9));
    end;

    if v13 <= 0 then
        return nil;
    end;

    local v14;

    if p8 then
        v14 = p8:NextNumber();
    else
        v14 = math.random();
    end;

    local v15 = v14 * v13;

    for _, v in u1.items do
        local v16 = (v.id == u10 or u11 and v.onOthers) and 0 or u1.weightFor(v, u9);
        v15 = v15 - v16;

        if v15 < 0 and v16 > 0 then
            return v;
        end;
    end;

    return u1.items[1];
end;

return u1;