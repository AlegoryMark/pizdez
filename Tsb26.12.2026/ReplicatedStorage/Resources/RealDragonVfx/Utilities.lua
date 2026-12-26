-- ModuleScript: Utilities
-- Path: ReplicatedStorage/Resources/RealDragonVfx/Utilities

-- Decompiled with Potassium's decompiler.

local UserGameSettings = UserSettings():GetService("UserGameSettings");
game:GetService("ReplicatedStorage");
game:GetService("TweenService");
game:GetService("RunService");
local workspace_Thrown = workspace.Thrown;
local Map = workspace:FindFirstChild("Map");
local RaycastParams_new_ret = RaycastParams.new();
RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
RaycastParams_new_ret.FilterDescendantsInstances = { Map };

local function u3(p1) -- Line: 16
    local v2 = 0;

    while v2 < p1 do
        v2 = v2 + game:GetService("RunService").Heartbeat:Wait();
    end;

    return v2;
end;

local u4 = {
    Emit = {
        Fast = { 0.1, 0.15, 0.225, 0.275, 0.3, 0.325, 0.35, 0.45, 0.6, 0.7 },
        Default = { 0.2, 0.3, 0.45, 0.55, 0.65, 0.75, 0.85, 1, 1, 1 }
    }
};
local u5 = {
    Beam = true,
    Trail = true,
    ParticleEmitter = true,
    Decal = true
};

local function ValidateInstance(p6, p7) -- Line: 63
    -- upvalues: u5 (copy)
    if typeof(p7) == "table" then
        local v8 = p7.Instances or {};
        local v9 = p7.Classes or {};
        local _ = p7.Callback;

        if v8[p6] then
            return false;
        end;

        if v9[p6.ClassName] then
            return false;
        end;
    elseif typeof(p7) == "function" then
        return p7(p6);
    end;

    return u5[p6.ClassName] ~= nil;
end;

local function GetEmitCount(p10: userdata, p11: number) -- Line: 81
    -- upvalues: u4 (copy)
    local Attribute = p10:GetAttribute("EmitCount");
    local v12 = `{p10.Name} does not have a EmitCount attribute!`;
    assert(Attribute, v12);

    return math.ceil(Attribute * u4.Emit.Default[p11]);
end;

local function u16(p13: userdata, p14: userdata?) -- Line: 89
    -- upvalues: ValidateInstance (copy)
    if p13 == nil then
        return {
            Group = nil,
            Items = {}
        };
    end;

    local v15 = {};

    for _, descendant in p13:GetDescendants() do
        if ValidateInstance(descendant, p14) then
            table.insert(v15, descendant);
        end;
    end;

    return {
        Group = p13,
        Items = v15
    };
end;

local u20 = {
    Ran = Random.new(),
    FullCircle = 6.283185307179586,

    Lerp = function(p17: number, p18: number, p19: number) -- Line: 114
        return p17 + (p18 - p17) * p19;
    end
};

function u20.TweenNumberSequence(p21, p22, p23, p24, p25, p26, p27, p28) -- Line: 118
    -- upvalues: u20 (copy), u3 (copy)
    local v29;

    if p21 then
        v29 = typeof(p21) == "NumberSequence";
    else
        v29 = p21;
    end;

    assert(v29, "Invalid numberSequence");
    local v30;

    if p22 then
        v30 = typeof(p22) == "NumberSequence";
    else
        v30 = p22;
    end;

    assert(v30, "Invalid targetSequence");
    local v31;

    if p23 then
        if type(p23) == "number" then
            v31 = p23 > 0;
        else
            v31 = false;
        end;
    else
        v31 = p23;
    end;

    assert(v31, "Invalid smoothness");
    local v32;

    if p24 then
        if type(p24) == "number" then
            v32 = p24 > 0;
        else
            v32 = false;
        end;
    else
        v32 = p24;
    end;

    assert(v32, "Invalid timeTaken");
    local v33 = type(p25[p26]) == "userdata";
    assert(v33, "Invalid objectToUpdate");
    local v34;

    if p26 then
        v34 = type(p26) == "string";
    else
        v34 = p26;
    end;

    assert(v34, "Invalid propertyName");
    local Keypoints = p22.Keypoints;
    local u35 = {};
    local u36 = {};
    local u37 = {};

    for _, v in ipairs(p21.Keypoints) do
        table.insert(u35, v.Time);
        table.insert(u36, v.Value);
        table.insert(u37, v.Envelope);
    end;

    local function updateNumberSequence(p38) -- Line: 138
        -- upvalues: u35 (copy), Keypoints (copy), u20 (ref), u36 (copy), u37 (copy)
        local v39 = {};

        for i, v in ipairs(u35) do
            local math_abs_ret = math.abs(v - Keypoints[1].Time);
            local v40 = i;
            local v41 = v;
            local v42 = 1;

            for i2, v2 in ipairs(Keypoints) do
                local math_abs_ret2 = math.abs(v41 - v2.Time);

                if math_abs_ret2 < math_abs_ret then
                    v42 = i2;
                    math_abs_ret = math_abs_ret2;
                end;
            end;

            local Envelope = Keypoints[v42].Envelope;
            local v43 = u20.Lerp(u36[v40], Keypoints[v42].Value, p38);
            local v44 = u20.Lerp(u37[v40], Envelope, p38);
            table.insert(v39, NumberSequenceKeypoint.new(v41, v43, v44));
        end;

        return NumberSequence.new(v39);
    end;

    for i = 0, 1, 1 / (p23 * p24) do
        p25[p26] = updateNumberSequence((game.TweenService:GetValue(i, p27, p28)));
        u3(1 / p23);
        local _ = i;
    end;

    local v45 = {};

    for _, v in ipairs(u35) do
        local math_abs_ret = math.abs(v - Keypoints[1].Time);
        local v46 = v;
        local v47 = 1;

        for i, v2 in ipairs(Keypoints) do
            local math_abs_ret2 = math.abs(v46 - v2.Time);

            if math_abs_ret2 < math_abs_ret then
                v47 = i;
                math_abs_ret = math_abs_ret2;
            end;
        end;

        local Value = Keypoints[v47].Value;
        local _ = Keypoints[v47].Envelope;
        table.insert(v45, NumberSequenceKeypoint.new(v46, Value, Value));
    end;

    p25[p26] = NumberSequence.new(v45);
end;

function u20.GetRaySurface(p48) -- Line: 188
    return CFrame.new(p48.Position, p48.Position + p48.Normal) * CFrame.Angles(-1.5707963267948966, 0, 0);
end;

function u20.SpawnGroup(p49: userdata, p50, p51: number?) -- Line: 192
    -- upvalues: workspace_Thrown (copy)
    local v52 = p49:Clone();

    if p50 then
        v52:PivotTo(p50);
    end;

    v52.Parent = workspace_Thrown;

    if p51 then
        game.Debris:AddItem(v52, p51);

        return v52;
    end;

    game.Debris:AddItem(v52, 7);

    return v52;
end;

function u20.PlayFlipbook(p53: userdata, p54: userdata) -- Line: 208
    -- upvalues: u3 (copy)
    if p53 then
        for _, v in ipairs(require(p54)) do
            if p53.Decal then
                p53.Decal.Texture = v;
                u3(0.01);
            end;
        end;
    end;
end;

function u20.loopAndStopFlipbook(u55: userdata, u56: userdata, p57: number) -- Line: 219
    -- upvalues: u3 (copy)
    local u58 = true;
    coroutine.wrap(function() -- Line: 221
        -- upvalues: u58 (ref), u55 (copy), u56 (copy), u3 (ref)
        while true do
            repeat
                if not u58 then
                    return;
                end;
            until u55;

            for _, v in ipairs(require(u56)) do
                if not (u55.Parent and u55.Decal) then
                    break;
                end;

                u55.Decal.Texture = v;
                u3(0.01);
            end;

            u3(0.01);
        end;
    end)();
    task.delay(p57, function() -- Line: 236
        -- upvalues: u58 (ref)
        u58 = false;
    end);
end;

function u20.ScaleObject(p59: userdata, p60, p61: number, p62: number, p63: number, p64: boolean) -- Line: 239
    -- upvalues: u3 (copy)
    for i = 1, p62 do
        local v65;

        if p64 then
            v65 = p61 + i / p63;
        else
            v65 = math.max(p61 * (1 - i / p62), 0.001);
        end;

        p59:ScaleTo(v65);
        p59:PivotTo(p60);
        u3(0.01);
        local _ = i;
    end;
end;

local function EmitItem(u66: userdata, p67: number) -- Line: 255
    -- upvalues: u3 (copy), u4 (copy)
    local Attribute = u66:GetAttribute("EmitDuration");
    local Attribute2 = u66:GetAttribute("EmitDelay");
    local Attribute3 = u66:GetAttribute("EmitCount");

    if Attribute2 then
        u3(Attribute2);
    end;

    if Attribute then
        u66.Enabled = true;
        task.delay(Attribute, function() -- Line: 266
            -- upvalues: u66 (copy)
            u66.Enabled = false;
        end);
    end;

    if Attribute3 then
        local Attribute4 = u66:GetAttribute("EmitCount");
        local v68 = `{u66.Name} does not have a EmitCount attribute!`;
        assert(Attribute4, v68);
        u66:Emit((math.ceil(Attribute4 * u4.Emit.Default[p67])));
    end;
end;

function u20.GetUserSetting(p69: string) -- Line: 276
    -- upvalues: UserGameSettings (copy)
    if p69 == "Quality" then
        local v70 = tonumber(UserGameSettings.SavedQualityLevel.Value);

        return v70 == 0 and 10 or v70;
    end;
end;

function u20.Emit(...) -- Line: 283
    -- upvalues: u16 (copy), u20 (copy), EmitItem (copy)
    local u71 = { ... };
    task.spawn(function() -- Line: 285
        -- upvalues: u16 (ref), u71 (copy), u20 (ref), EmitItem (ref)
        local v72 = u16(table.unpack(u71));

        if v72.Group:GetAttribute("_Hidden") then
            return;
        end;

        local Items = v72.Items;
        local UserSetting = u20.GetUserSetting("Quality");
        assert(UserSetting, debug.traceback("Could not fetch quality level!"));

        for _, v in Items do
            if v:IsA("ParticleEmitter") then
                task.spawn(EmitItem, v, UserSetting);
            end;
        end;
    end);
end;

function u20.BindMesh(u73: userdata, u74: function, p75: boolean?) -- Line: 302
    local u76 = p75 == nil and true or p75;
    task.spawn(function() -- Line: 304
        -- upvalues: u74 (copy), u73 (copy), u76 (copy)
        u74(u73);

        if not u76 then
            return;
        end;

        u73:Destroy();
    end);
end;

function u20.SpawnImpactFrame(u77: userdata) -- Line: 311
    -- upvalues: u3 (copy)
    local script_Assets = script.Assets;
    task.spawn(function() -- Line: 313
        -- upvalues: u77 (copy), script_Assets (copy), u3 (ref)
        local v78 = {};

        for _, v in u77.Highlighting or {} do
            local v79 = script_Assets.ImpactFrameHighlight:Clone();
            v79.FillColor = u77.Highlight1 or Color3.new(0, 0, 0);
            v79.Parent = v;
            table.insert(v78, v79);
        end;

        local v80 = script_Assets.ImpactFrameCorrection:Clone();
        v80.TintColor = u77.Color1 or Color3.new(1, 1, 1);
        v80.Parent = game:GetService("Lighting");
        u3(u77.GeneralDuration or (u77.Duration1 or 0.02));
        v80.TintColor = u77.Color2 or Color3.new(0, 0, 0);

        for _, v in v78 do
            v.FillColor = u77.Highlight2 or Color3.new(1, 1, 1);
        end;

        u3(u77.GeneralDuration or (u77.Duration2 or 0.02));

        for _, v in v78 do
            v:Destroy();
        end;

        v80:Destroy();
    end);
end;

return u20;