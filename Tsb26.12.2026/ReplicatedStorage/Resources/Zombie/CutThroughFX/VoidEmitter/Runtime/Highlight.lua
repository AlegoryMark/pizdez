-- ModuleScript: Highlight
-- Path: ReplicatedStorage/Resources/Zombie/CutThroughFX/VoidEmitter/Runtime/Highlight

-- Decompiled with Potassium's decompiler.

local Get = require(script.Parent.Attributes).Get;
local u1 = {
    Defaults = {
        HighlightEnabled = false,
        HighlightFillTransparency = 0,
        HighlightOutlineTransparency = 1,
        HighlightDepthMode = "Occluded",
        HighlightFillColor = Color3.fromRGB(89, 141, 176),
        HighlightOutlineColor = Color3.new(1, 1, 1)
    },
    DepthModes = { "Occluded", "AlwaysOnTop" }
};

local function color(p2, p3) -- Line: 16
    -- upvalues: Get (copy), u1 (copy)
    local v4 = Get(p2, p3);

    if typeof(v4) == "Color3" then
        return v4;
    end;

    return u1.Defaults[p3];
end;

local function transparency(p5, p6) -- Line: 23
    -- upvalues: Get (copy), u1 (copy)
    local v7 = Get(p5, p6);

    if typeof(v7) == "number" and v7 == v7 then
        return math.clamp(v7, 0, 1);
    end;

    return u1.Defaults[p6];
end;

local function depthMode(p8) -- Line: 30
    -- upvalues: Get (copy)
    if Get(p8, "HighlightDepthMode") == "AlwaysOnTop" then
        return Enum.HighlightDepthMode.AlwaysOnTop;
    end;

    return Enum.HighlightDepthMode.Occluded;
end;

function u1.Read(p9) -- Line: 36
    -- upvalues: Get (copy), u1 (copy)
    if Get(p9, "HighlightEnabled") ~= true then
        return nil;
    end;

    local v10 = {};
    local v11 = Get(p9, "HighlightFillColor");

    if typeof(v11) ~= "Color3" then
        v11 = u1.Defaults.HighlightFillColor;
    end;

    v10.FillColor = v11;
    local v12 = Get(p9, "HighlightFillTransparency");
    local v13;

    if typeof(v12) == "number" and v12 == v12 then
        v13 = math.clamp(v12, 0, 1);
    else
        v13 = u1.Defaults.HighlightFillTransparency;
    end;

    v10.FillTransparency = v13;
    local v14 = Get(p9, "HighlightOutlineColor");

    if typeof(v14) ~= "Color3" then
        v14 = u1.Defaults.HighlightOutlineColor;
    end;

    v10.OutlineColor = v14;
    local v15 = Get(p9, "HighlightOutlineTransparency");
    local v16;

    if typeof(v15) == "number" and v15 == v15 then
        v16 = math.clamp(v15, 0, 1);
    else
        v16 = u1.Defaults.HighlightOutlineTransparency;
    end;

    v10.OutlineTransparency = v16;
    local v17;

    if Get(p9, "HighlightDepthMode") == "AlwaysOnTop" then
        v17 = Enum.HighlightDepthMode.AlwaysOnTop;
    else
        v17 = Enum.HighlightDepthMode.Occluded;
    end;

    v10.DepthMode = v17;

    return v10;
end;

local function made(p18) -- Line: 50
    local Highlight = Instance.new("Highlight");

    for i, v in p18 do
        Highlight[i] = v;
    end;

    Highlight.Name = "Highlight";

    return Highlight;
end;

local function copied(p19) -- Line: 58
    if p19 then
        p19 = p19:FindFirstChildWhichIsA("Highlight");
    end;

    if not p19 then
        return nil;
    end;

    local v20 = p19:Clone();

    if v20 then
        v20.Adornee = nil;
    end;

    return v20;
end;

function u1.Add(p21, p22, p23) -- Line: 69
    local v24;

    if p22 then
        v24 = Instance.new("Highlight");

        for i, v in p22 do
            v24[i] = v;
        end;

        v24.Name = "Highlight";
    else
        if p23 then
            p23 = p23:FindFirstChildWhichIsA("Highlight");
        end;

        if p23 then
            v24 = p23:Clone();

            if v24 then
                v24.Adornee = nil;
            end;
        else
            v24 = nil;
        end;
    end;

    if v24 then
        v24.Archivable = false;
        v24.Parent = p21;
    end;

    return v24;
end;

return u1;