-- ModuleScript: Driven
-- Path: ReplicatedStorage/Resources/Zombie/CutThroughFX/VoidEmitter/Runtime/Driven

-- Decompiled with Potassium's decompiler.

local u1 = {};
local u2 = setmetatable({}, {
    __mode = "k"
});
local u3 = setmetatable({}, {
    __mode = "k"
});

function u1.Begin(p4, p5) -- Line: 7
    -- upvalues: u2 (copy)
    local v6 = u2[p4];

    if not v6 then
        v6 = {};
        u2[p4] = v6;
    end;

    v6[p5] = (v6[p5] or 0) + 1;
end;

function u1.End(p7, p8) -- Line: 13
    -- upvalues: u2 (copy)
    local v9 = u2[p7];
    local v10;

    if v9 then
        v10 = v9[p8];
    else
        v10 = v9;
    end;

    if not v10 then
        return;
    end;

    if v10 > 1 then
        v9[p8] = v10 - 1;

        return;
    end;

    v9[p8] = nil;

    if next(v9) == nil then
        u2[p7] = nil;
    end;
end;

local u11 = {
    CFrame = true,
    Position = true,
    Orientation = true,
    Rotation = true,
    WorldCFrame = true,
    WorldPosition = true,
    WorldOrientation = true,
    Axis = true,
    SecondaryAxis = true,
    WorldAxis = true,
    WorldSecondaryAxis = true,
    WorldPivot = true
};

function u1.Is(p12, p13, p14) -- Line: 25
    -- upvalues: u2 (copy), u11 (copy)
    local v15 = u2[p12];

    if v15 == nil or type(p13) ~= "string" then
        return false;
    end;

    if v15[p13] ~= nil then
        return true;
    end;

    if not (p14 or (v15["*"] == nil or string.sub(p13, 1, 1) == "@")) then
        return true;
    end;

    if u11[p13] and (p12:IsA("PVInstance") or p12:IsA("Attachment")) then
        for i in u11 do
            if v15[i] ~= nil then
                return true;
            end;
        end;
    end;

    return false;
end;

function u1.Scaling(p16) -- Line: 36
    -- upvalues: u2 (copy)
    local v17 = u2[p16];
    local v18;

    if v17 == nil then
        v18 = false;
    else
        v18 = v17["*"] ~= nil;
    end;

    return v18;
end;

function u1.Mirror(p19, p20) -- Line: 41
    -- upvalues: u3 (copy)
    local v21 = u3[p19];

    if not v21 then
        v21 = setmetatable({}, {
            __mode = "k"
        });
        u3[p19] = v21;
    end;

    v21[p20] = true;
end;

function u1.Unmirror(p22, p23) -- Line: 47
    -- upvalues: u3 (copy)
    local v24 = u3[p22];

    if not v24 then
        return;
    end;

    v24[p23] = nil;

    if next(v24) == nil then
        u3[p22] = nil;
    end;
end;

function u1.MirrorMap(p25, p26) -- Line: 54
    -- upvalues: u1 (copy)
    for i, v in p25 do
        if p26 then
            u1.Mirror(i, v);
        else
            u1.Unmirror(i, v);
        end;
    end;
end;

function u1.Mirrors(p27) -- Line: 60
    -- upvalues: u3 (copy)
    return u3[p27];
end;

return u1;