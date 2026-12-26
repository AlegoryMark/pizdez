-- ModuleScript: BeamTween
-- Path: ReplicatedStorage/Resources/Shinji/Helpers/Vermillion/Beams/BeamTween

-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
local TimeUtils = require(script.Parent.Parent:WaitForChild("Shared")).TimeUtils;
local BeamUtils = require(script.Parent:WaitForChild("BeamUtils"));
local u1 = {};
local u2 = {
    Width0 = true,
    Width1 = true,
    TextureSpeed = true,
    TextureLength = true,
    Brightness = true,
    LightEmission = true,
    LightInfluence = true,
    CurveSize0 = true,
    CurveSize1 = true,
    ZOffset = true
};

local function ResolveStyle(p3) -- Line: 16
    if typeof(p3) == "EnumItem" then
        return p3;
    end;

    if type(p3) == "string" and Enum.EasingStyle[p3] then
        return Enum.EasingStyle[p3];
    end;

    return Enum.EasingStyle.Quad;
end;

local function ResolveDir(p4) -- Line: 22
    if typeof(p4) == "EnumItem" then
        return p4;
    end;

    if type(p4) == "string" and Enum.EasingDirection[p4] then
        return Enum.EasingDirection[p4];
    end;

    return Enum.EasingDirection.Out;
end;

function u1.Tween(p5: any, p6: table, p7: table?) -- Line: 39
    -- upvalues: BeamUtils (copy), TimeUtils (copy), u2 (copy), TweenService (copy)
    local v8 = p7 or {};
    local math_max_ret = math.max(0.01, v8.Duration or 0.3);
    local Style = v8.Style;

    if typeof(Style) ~= "EnumItem" then
        if type(Style) == "string" and Enum.EasingStyle[Style] then
            Style = Enum.EasingStyle[Style];
        else
            Style = Enum.EasingStyle.Quad;
        end;
    end;

    local Direction = v8.Direction;

    if typeof(Direction) ~= "EnumItem" then
        if type(Direction) == "string" and Enum.EasingDirection[Direction] then
            Direction = Enum.EasingDirection[Direction];
        else
            Direction = Enum.EasingDirection.Out;
        end;
    end;

    local v9 = BeamUtils.Get(p5);

    if #v9 == 0 then
        return TimeUtils.Schedule(function() -- Line: 47
            return false;
        end);
    end;

    local v10 = {};

    for i, v in p6 do
        if not (u2[i] or (i == "Width" or (i == "Color" or i == "Transparency"))) then
            v10[i] = v;
        end;
    end;

    if next(v10) then
        BeamUtils.Set(p5, v10);
    end;

    local Width = p6.Width;
    local u11 = {};

    for _, v in v9 do
        v.Enabled = true;
        local v12 = v;
        local v13 = {};

        for i, v2 in p6 do
            if u2[i] then
                v13[i] = { v12[i], v2 };
            end;
        end;

        if Width ~= nil then
            v13.Width0 = { v12.Width0, Width };
            v13.Width1 = { v12.Width1, Width };
        end;

        local v14, v15;

        if p6.Color == nil then
            v14 = nil;
            v15 = nil;
        else
            if typeof(p6.Color) == "Color3" then
                v14 = p6.Color;
            else
                v14 = p6.Color.Keypoints[1].Value;
            end;

            v15 = v12.Color.Keypoints[1].Value;
        end;

        local v16, v17;

        if p6.Transparency == nil then
            v16 = nil;
            v17 = nil;
        else
            v16 = v12.Transparency;
            v17 = BeamUtils.ResolveTransparency(v12, p6.Transparency);
        end;

        u11[#u11 + 1] = {
            Beam = v12,
            Nums = v13,
            ColStart = v15,
            ColGoal = v14,
            TrBase = v16,
            TrGoal = v17
        };
    end;

    return TimeUtils.Tween(math_max_ret, function(p18) -- Line: 89
        -- upvalues: TweenService (ref), Style (copy), Direction (copy), u11 (copy), BeamUtils (ref)
        local Value = TweenService:GetValue(p18, Style, Direction);

        for _, v in u11 do
            local Beam = v.Beam;

            if Beam.Parent then
                local v19 = v;

                for i, v2 in v.Nums do
                    Beam[i] = v2[1] + (v2[2] - v2[1]) * Value;
                end;

                if v19.ColStart and v19.ColGoal then
                    Beam.Color = ColorSequence.new(v19.ColStart:Lerp(v19.ColGoal, Value));
                end;

                if v19.TrBase and v19.TrGoal ~= nil then
                    Beam.Transparency = BeamUtils.LerpNumberSequence(v19.TrBase, v19.TrGoal, Value);
                end;
            end;
        end;
    end);
end;

function u1.FadeOut(p20: any, p21: number?, p22: table?) -- Line: 108
    -- upvalues: u1 (copy)
    return u1.Tween(p20, {
        Transparency = 1
    }, {
        Duration = p21 or 0.3,
        Style = p22 and (p22.Style or "Quad") or "Quad",
        Direction = p22 and p22.Direction or "In"
    });
end;

function u1.FadeIn(p23: any, p24: number?, p25: number?, p26: table?) -- Line: 116
    -- upvalues: BeamUtils (copy), u1 (copy)
    BeamUtils.Set(p23, {
        Transparency = 1
    });

    return u1.Tween(p23, {
        Transparency = p25 or 0
    }, {
        Duration = p24 or 0.3,
        Style = p26 and (p26.Style or "Quad") or "Quad",
        Direction = p26 and p26.Direction or "Out"
    });
end;

function u1.TweenTextureSpeed(p27: any, p28: number, p29: number?, p30: table?) -- Line: 125
    -- upvalues: u1 (copy)
    return u1.Tween(p27, {
        TextureSpeed = p28
    }, {
        Duration = p29 or 0.5,
        Style = p30 and (p30.Style or "Sine") or "Sine",
        Direction = p30 and p30.Direction or "InOut"
    });
end;

function u1.PulseWidth(p31: any, p32: table?) -- Line: 133
    -- upvalues: BeamUtils (copy), TimeUtils (copy)
    local v33 = p32 or {};
    local u34 = v33.Amplitude or 1;
    local u35 = v33.Speed or 6;
    local u36 = BeamUtils.Get(p31);
    local u37 = {};

    for i, v in u36 do
        u37[i] = v33.Base or v.Width0;
    end;

    return TimeUtils.Schedule(function(p38, p39) -- Line: 140
        -- upvalues: u35 (copy), u34 (copy), u36 (copy), u37 (copy)
        local v40 = math.sin(p39 * u35) * u34;
        local v41 = false;

        for i, v in u36 do
            if v.Parent then
                local math_max_ret = math.max(0, u37[i] + v40);
                v.Width0 = math_max_ret;
                v.Width1 = math_max_ret;
                v41 = true;
            end;
        end;

        if v41 then
            return nil;
        end;

        return false;
    end);
end;

function u1.Sequence(u42: any, p43: table, p44: table?) -- Line: 156
    -- upvalues: BeamUtils (copy), u1 (copy)
    local u45 = p44 or {};
    local table_clone_ret = table.clone(p43);
    table.sort(table_clone_ret, function(p46, p47) -- Line: 159
        return (p46.Time or 0) < (p47.Time or 0);
    end);

    if #table_clone_ret == 0 then
        return {
            Destroy = function() -- Line: 161, Name: Destroy
            end,

            IsAlive = function() -- Line: 161, Name: IsAlive
                return false;
            end,

            Cancel = function() -- Line: 161, Name: Cancel
            end
        };
    end;

    local math_floor_ret = math.floor(u45.RepeatCount or 1);
    local u48 = false;
    local u49 = nil;

    local function GoalsOf(p50: table) -- Line: 168
        local v51 = {};

        for i, v in p50 do
            if i ~= "Time" and (i ~= "Style" and i ~= "Direction") then
                v51[i] = v;
            end;
        end;

        return v51;
    end;

    task.spawn(function() -- Line: 176
        -- upvalues: u48 (ref), math_floor_ret (copy), BeamUtils (ref), u42 (copy), GoalsOf (copy), table_clone_ret (copy), u49 (ref), u1 (ref), u45 (copy)
        local v52 = 0;

        while not (u48 or math_floor_ret ~= 0 and v52 >= math_floor_ret) do
            BeamUtils.Set(u42, (GoalsOf(table_clone_ret[1])));

            for i = 2, #table_clone_ret do
                if u48 then
                    return;
                end;

                local v53 = table_clone_ret[i];
                local math_max_ret = math.max(0, (v53.Time or 0) - (table_clone_ret[i - 1].Time or 0));
                local v54 = GoalsOf(v53);
                local v55;

                if math_max_ret <= 0 then
                    BeamUtils.Set(u42, v54);
                    v55 = i;
                else
                    u49 = u1.Tween(u42, v54, {
                        Duration = math_max_ret,
                        Style = v53.Style or u45.Style,
                        Direction = v53.Direction or u45.Direction
                    });
                    task.wait(math_max_ret);
                    v55 = i;
                end;
            end;

            v52 = v52 + 1;
        end;

        u48 = true;
    end);
    local v57 = {
        Destroy = function(p56) -- Line: 203, Name: Destroy
            -- upvalues: u48 (ref), u49 (ref)
            u48 = true;

            if u49 then
                pcall(function() -- Line: 205
                    -- upvalues: u49 (ref)
                    u49:Cancel();
                end);
            end;
        end
    };
    v57.Cancel = v57.Destroy;

    function v57.IsAlive(p58) -- Line: 208
        -- upvalues: u48 (ref)
        return not u48;
    end;

    return v57;
end;

return u1;