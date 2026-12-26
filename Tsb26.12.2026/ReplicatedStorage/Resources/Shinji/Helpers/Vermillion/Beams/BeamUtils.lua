-- ModuleScript: BeamUtils
-- Path: ReplicatedStorage/Resources/Shinji/Helpers/Vermillion/Beams/BeamUtils

-- Decompiled with Potassium's decompiler.

local InstanceUtils = require(script.Parent.Parent:WaitForChild("Shared"):WaitForChild("InstanceUtils"));
local u5 = {
    Get = function(p1) -- Line: 7, Name: Get
        -- upvalues: InstanceUtils (copy)
        local v2 = {};

        for _, v in InstanceUtils.FlattenInstances(p1) do
            if v:IsA("Beam") then
                v2[#v2 + 1] = v;
            else
                for _, descendant in v:GetDescendants() do
                    if descendant:IsA("Beam") then
                        v2[#v2 + 1] = descendant;
                    end;
                end;
            end;
        end;

        return v2;
    end,

    ToColorSequence = function(p3) -- Line: 22, Name: ToColorSequence
        if typeof(p3) == "ColorSequence" then
            return p3;
        end;

        if typeof(p3) == "Color3" then
            return ColorSequence.new(p3);
        end;

        return nil;
    end,

    ToNumberSequence = function(p4) -- Line: 28, Name: ToNumberSequence
        if typeof(p4) == "NumberSequence" then
            return p4;
        end;

        if type(p4) == "number" then
            return NumberSequence.new(p4);
        end;

        return nil;
    end
};

local function EvalNumberSequence(p6: userdata, p7: number) -- Line: 34
    local Keypoints = p6.Keypoints;

    if p7 <= Keypoints[1].Time then
        return Keypoints[1].Value, Keypoints[1].Envelope;
    end;

    if Keypoints[#Keypoints].Time <= p7 then
        return Keypoints[#Keypoints].Value, Keypoints[#Keypoints].Envelope;
    end;

    for i = 1, #Keypoints - 1 do
        local v8 = Keypoints[i];
        local v9 = Keypoints[i + 1];

        if p7 <= v9.Time then
            local v10 = v9.Time - v8.Time;
            local v11 = v10 <= 0 and 0 or (p7 - v8.Time) / v10;

            return v8.Value + (v9.Value - v8.Value) * v11, v8.Envelope + (v9.Envelope - v8.Envelope) * v11;
        end;

        local _ = i;
    end;

    return Keypoints[#Keypoints].Value, Keypoints[#Keypoints].Envelope;
end;

function u5.LerpNumberSequence(p12: userdata, p13: userdata, p14: number) -- Line: 49
    -- upvalues: EvalNumberSequence (copy)
    local v15 = {};
    local v16 = {};

    for _, v in p12.Keypoints do
        if not v15[v.Time] then
            v15[v.Time] = true;
            v16[#v16 + 1] = v.Time;
        end;
    end;

    for _, v in p13.Keypoints do
        if not v15[v.Time] then
            v15[v.Time] = true;
            v16[#v16 + 1] = v.Time;
        end;
    end;

    table.sort(v16);
    local table_create_ret = table.create(#v16);

    for i, v in v16 do
        local v17, v18 = EvalNumberSequence(p12, v);
        local v19, v20 = EvalNumberSequence(p13, v);
        table_create_ret[i] = NumberSequenceKeypoint.new(v, v17 + (v19 - v17) * p14, v18 + (v20 - v18) * p14);
    end;

    return NumberSequence.new(table_create_ret);
end;

local u21 = setmetatable({}, {
    __mode = "k"
});

function u5.GetBaseTransparency(p22: userdata) -- Line: 70
    -- upvalues: u21 (copy)
    local v23 = u21[p22];

    if not v23 then
        v23 = p22.Transparency;
        u21[p22] = v23;
    end;

    return v23;
end;

function u5.ResolveTransparency(p24: userdata, p25: any) -- Line: 79
    -- upvalues: u21 (copy), u5 (copy)
    if typeof(p25) == "NumberSequence" then
        u21[p24] = p25;

        return p25;
    end;

    if type(p25) == "number" then
        return u5.LerpNumberSequence(u5.GetBaseTransparency(p24), NumberSequence.new(1), p25);
    end;

    return nil;
end;

function u5.Set(p26: any, p27: table) -- Line: 90
    -- upvalues: u5 (copy)
    local v28 = u5.Get(p26);

    for _, v in v28 do
        local u29 = v;

        for i, v2 in p27 do
            if i == "Color" then
                local v30 = u5.ToColorSequence(v2);

                if v30 then
                    u29.Color = v30;
                end;
            elseif i == "Transparency" then
                local v31 = u5.ResolveTransparency(u29, v2);

                if v31 then
                    u29.Transparency = v31;
                end;
            elseif i == "Width" then
                u29.Width0 = v2;
                u29.Width1 = v2;
            else
                pcall(function() -- Line: 104
                    -- upvalues: u29 (copy), i (copy), v2 (copy)
                    u29[i] = v2;
                end);
            end;
        end;
    end;

    return v28;
end;

function u5.Enable(p32) -- Line: 111
    -- upvalues: u5 (copy)
    for _, v in u5.Get(p32) do
        v.Enabled = true;
    end;
end;

function u5.Disable(p33) -- Line: 115
    -- upvalues: u5 (copy)
    for _, v in u5.Get(p33) do
        v.Enabled = false;
    end;
end;

return u5;