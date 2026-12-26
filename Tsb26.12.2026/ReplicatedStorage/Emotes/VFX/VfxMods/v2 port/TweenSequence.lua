-- ModuleScript: TweenSequence
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/v2 port/TweenSequence

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local u1 = {};
u1.__index = u1;

local function evalNumberSequence(p2: userdata, p3: number) -- Line: 26
    local Keypoints = p2.Keypoints;
    local v4 = #Keypoints;

    if v4 == 0 then
        return 1;
    end;

    if p3 <= Keypoints[1].Time then
        return Keypoints[1].Value;
    end;

    if Keypoints[v4].Time <= p3 then
        return Keypoints[v4].Value;
    end;

    for i = 1, v4 - 1 do
        local v5 = Keypoints[i];
        local v6 = Keypoints[i + 1];

        if v5.Time <= p3 and p3 <= v6.Time then
            return v5.Value + (v6.Value - v5.Value) * ((p3 - v5.Time) / (v6.Time - v5.Time));
        end;

        local _ = i;
    end;

    return Keypoints[v4].Value;
end;

function u1.new(p7: userdata, p8: userdata, p9: number?, p10: boolean?, p11: number?) -- Line: 57
    -- upvalues: u1 (copy)
    local v12;

    if p7 then
        v12 = p7:IsA("Model");
    else
        v12 = p7;
    end;

    assert(v12, "ModelSequenceScaler.new: \'model\' must be a Model");
    local v13 = typeof(p8) == "NumberSequence";
    assert(v13, "ModelSequenceScaler.new: \'sequence\' must be a NumberSequence");
    local v14 = setmetatable({}, u1);
    v14.Model = p7;
    v14.Sequence = p8;
    v14.Duration = p9 or 1;
    v14.Loop = p10 == nil and true or p10;
    v14.BaseScale = p11 or 1;
    v14._running = false;
    v14._t = 0;
    v14._conn = nil;

    return v14;
end;

function u1.fromAttribute(p15: userdata, p16: string, p17: number?, p18: boolean?, p19: number?) -- Line: 83
    -- upvalues: u1 (copy)
    local Attribute = p15:GetAttribute(p16);
    local v20 = typeof(Attribute) == "NumberSequence";
    assert(v20, ("ModelSequenceScaler.fromAttribute: Attribute \'%s\' must be a NumberSequence"):format(p16));

    return u1.new(p15, Attribute, p17, p18, p19);
end;

function u1.Start(u21) -- Line: 98
    -- upvalues: RunService (copy), evalNumberSequence (copy)
    if u21._running then
        return;
    end;

    u21._running = true;
    u21._t = 0;
    u21._conn = RunService.Heartbeat:Connect(function(p22: number) -- Line: 106
        -- upvalues: u21 (copy), evalNumberSequence (ref)
        if not u21._running then
            return;
        end;

        if not (u21.Model and u21.Model.Parent) then
            u21:Stop();

            return;
        end;

        if u21.Duration <= 0 then
            u21.Duration = 0.001;
        end;

        local v23 = u21;
        v23._t = v23._t + p22 / u21.Duration;
        local _t = u21._t;

        if _t >= 1 then
            if u21.Loop then
                _t = _t % 1;
                u21._t = _t;
            else
                u21._running = false;
                _t = 1;
            end;
        end;

        local v24 = evalNumberSequence(u21.Sequence, (math.clamp(_t, 0, 1)));
        local u25 = u21.BaseScale * v24;
        local success, result = pcall(function() -- Line: 137
            -- upvalues: u21 (ref), u25 (copy)
            u21.Model:ScaleTo((math.clamp(u25, 0.001, (1 / 0))));
        end);

        if not success then
            warn("[ModelSequenceScaler] ScaleTo failed: ", result);
            u21:Stop();
        end;

        if not u21._running and u21._conn then
            u21._conn:Disconnect();
            u21._conn = nil;
        end;
    end);
end;

function u1.Stop(p26) -- Line: 155
    p26._running = false;

    if p26._conn then
        p26._conn:Disconnect();
        p26._conn = nil;
    end;
end;

function u1.SetSequence(p27: table, p28: userdata) -- Line: 163
    local v29 = typeof(p28) == "NumberSequence";
    assert(v29, "SetSequence: seq must be a NumberSequence");
    p27.Sequence = p28;
end;

function u1.SetDuration(p30: table, p31: number) -- Line: 168
    p30.Duration = p31;
end;

return u1;