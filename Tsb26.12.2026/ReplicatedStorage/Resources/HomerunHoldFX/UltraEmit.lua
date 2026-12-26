-- ModuleScript: UltraEmit
-- Path: ReplicatedStorage/Resources/HomerunHoldFX/UltraEmit

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local Debris = game:GetService("Debris");
local u1 = {};
local u2 = {
    DefaultBeamDuration = 0.15,
    CloneSounds = true,
    MinLoopInterval = 0.03333333333333333,
    DefaultLoopInterval = 1,
    ValidClasses = { "ParticleEmitter", "Beam", "Trail", "Sound" },
    ContainerClasses = { "MeshPart", "Attachment", "Model", "Folder", "Part", "UnionOperation", "BasePart" }
};
u1.Config = u2;

local function isValidClass(p3: userdata) -- Line: 91
    -- upvalues: u2 (copy)
    for _, v in u2.ValidClasses do
        if p3:IsA(v) then
            return true;
        end;
    end;

    return false;
end;

local function isContainer(p4: userdata) -- Line: 100
    -- upvalues: u2 (copy)
    for _, v in u2.ContainerClasses do
        if p4:IsA(v) then
            return true;
        end;
    end;

    return false;
end;

local function readNumber(p5: userdata, p6: string, p7: number) -- Line: 109
    local Attribute = p5:GetAttribute(p6);
    local v8 = tonumber(Attribute);

    if v8 then
        return math.max(v8, 0);
    end;

    return p7;
end;

local function resolveTiming(p9: userdata, p10: table?) -- Line: 119
    -- upvalues: u2 (copy)
    local v11 = p10 or {};
    local v12 = p9:IsA("Sound") and "Delay" or "EmitDelay";
    local EmitDelay = v11.EmitDelay;

    if not EmitDelay then
        local Attribute = p9:GetAttribute(v12);
        local v13 = tonumber(Attribute);
        EmitDelay = not v13 and 0 or math.max(v13, 0);
    end;

    local EmitCount = v11.EmitCount;

    if not EmitCount then
        local Attribute = p9:GetAttribute("EmitCount");
        local v14 = tonumber(Attribute);
        EmitCount = not v14 and 0 or math.max(v14, 0);
    end;

    local EmitDuration = v11.EmitDuration;

    if not EmitDuration then
        local Attribute = p9:GetAttribute("EmitDuration");
        local v15 = tonumber(Attribute);
        EmitDuration = not v15 and 0 or math.max(v15, 0);
    end;

    local v16 = EmitCount <= 0 and p9:IsA("ParticleEmitter") and (tonumber(p9.Name) or 0) or EmitCount;

    if EmitDuration <= 0 and (p9:IsA("Beam") or p9:IsA("Trail")) then
        EmitDuration = u2.DefaultBeamDuration;
    end;

    return EmitDelay, v16, EmitDuration;
end;

function u1.Collect(p17: any, u18: boolean?) -- Line: 148
    -- upvalues: u2 (copy)
    local u19 = {};
    local u20 = {};

    local function add(p21: userdata) -- Line: 152
        -- upvalues: u20 (copy), u2 (ref), u19 (copy)
        if not u20[p21] then
            local v22 = false;

            for _, v in u2.ValidClasses do
                if p21:IsA(v) then
                    v22 = true;
                    break;
                end;
            end;

            if v22 then
                u20[p21] = true;
                table.insert(u19, p21);
            end;
        end;
    end;

    local function scan(p23: userdata) -- Line: 160
        -- upvalues: u20 (copy), u2 (ref), u19 (copy), u18 (copy)
        if not u20[p23] then
            local v24 = false;

            for _, v in u2.ValidClasses do
                if p23:IsA(v) then
                    v24 = true;
                    break;
                end;
            end;

            if v24 then
                u20[p23] = true;
                table.insert(u19, p23);
            end;
        end;

        if u18 ~= false then
            local v25 = false;

            for _, v in u2.ContainerClasses do
                if p23:IsA(v) then
                    v25 = true;
                    break;
                end;
            end;

            local v26, v27;

            if v25 then
                for i, descendant in p23:GetDescendants() do
                    if not u20[descendant] then
                        v26 = descendant;
                        v27 = false;

                        for _, v in u2.ValidClasses do
                            if v26:IsA(v) then
                                v27 = true;
                                break;
                            end;
                        end;

                        if v27 then
                            u20[v26] = true;
                            table.insert(u19, v26);
                        end;
                    end;
                end;
            else
                local v28 = false;

                for _, v in u2.ValidClasses do
                    if p23:IsA(v) then
                        v28 = true;
                        break;
                    end;
                end;

                if not v28 then
                    for i, descendant in p23:GetDescendants() do
                        if not u20[descendant] then
                            v26 = descendant;
                            v27 = false;

                            for _, v in u2.ValidClasses do
                                if v26:IsA(v) then
                                    v27 = true;
                                    break;
                                end;
                            end;

                            if v27 then
                                u20[v26] = true;
                                table.insert(u19, v26);
                            end;
                        end;
                    end;
                end;
            end;
        end;
    end;

    if typeof(p17) == "Instance" then
        scan(p17);

        return u19;
    end;

    for _, v in p17 do
        if typeof(v) == "Instance" then
            scan(v);
        end;
    end;

    return u19;
end;

local function fire(u29: userdata, p30: number, p31: number) -- Line: 187
    -- upvalues: u2 (copy), Debris (copy)
    if not u29.Parent then
        return nil;
    end;

    if u29:IsA("Sound") then
        if u2.CloneSounds then
            local v32 = u29:Clone();
            v32.Parent = u29.Parent;
            v32:Play();
            Debris:AddItem(v32, p31 > 0 and p31 and p31 or (v32.TimeLength > 0 and v32.TimeLength or 10));
        else
            u29:Play();

            if p31 > 0 then
                task.delay(p31, function() -- Line: 201
                    -- upvalues: u29 (copy)
                    if u29.Parent then
                        u29:Stop();
                    end;
                end);
            end;
        end;

        return nil;
    end;

    if u29:IsA("ParticleEmitter") and p30 > 0 then
        u29:Emit(p30);
    end;

    if p31 <= 0 then
        return nil;
    end;

    local Enabled = u29.Enabled;
    u29.Enabled = true;
    local u33 = false;

    local function restore() -- Line: 220
        -- upvalues: u33 (ref), u29 (copy), Enabled (copy)
        if u33 then
            return;
        end;

        u33 = true;

        if u29.Parent then
            u29.Enabled = Enabled;
        end;
    end;

    task.delay(p31, restore);

    return restore;
end;

function u1.Emit(p34: any, p35: table?) -- Line: 238
    -- upvalues: u1 (copy), resolveTiming (copy), fire (copy)
    local u36 = false;
    local u37 = {};
    local u38 = 0;
    local u39 = {};

    for _, v in u1.Collect(p34) do
        local v40, u41, u42 = resolveTiming(v, p35);

        local function run() -- Line: 249
            -- upvalues: u36 (ref), fire (ref), v (copy), u41 (copy), u42 (copy), u37 (copy), u38 (ref)
            if u36 then
                return;
            end;

            local v43 = fire(v, u41, u42);

            if v43 then
                table.insert(u37, v43);
            end;

            u38 = u38 - 1;
        end;

        u38 = u38 + 1;

        if v40 > 0 then
            table.insert(u39, task.delay(v40, run));
        elseif not u36 then
            local v44 = fire(v, u41, u42);

            if v44 then
                table.insert(u37, v44);
            end;

            u38 = u38 - 1;
        end;
    end;

    return {
        Cancel = function(p45) -- Line: 271, Name: Cancel
            -- upvalues: u36 (ref), u39 (copy), u37 (copy)
            if u36 then
                return;
            end;

            u36 = true;

            for _, v in u39 do
                task.cancel(v);
            end;

            table.clear(u39);

            for _, v in u37 do
                v();
            end;

            table.clear(u37);
        end,

        IsActive = function(p46) -- Line: 288, Name: IsActive
            -- upvalues: u36 (ref), u38 (ref)
            return not u36 and u38 > 0;
        end
    };
end;

function u1.GetCycleLength(p47) -- Line: 296
    -- upvalues: u1 (copy), resolveTiming (copy), u2 (copy)
    local v48 = 0;

    for _, v in u1.Collect(p47) do
        local v49, _, v50 = resolveTiming(v);

        if v:IsA("ParticleEmitter") then
            v50 = math.max(v50, v.Lifetime.Max);
        elseif v:IsA("Trail") then
            v50 = math.max(v50, v.Lifetime);
        elseif v:IsA("Sound") then
            v50 = math.max(v50, v.TimeLength);
        end;

        v48 = math.max(v48, v49 + v50);
    end;

    return v48 > 0 and v48 and v48 or u2.DefaultLoopInterval;
end;

function u1.Loop(u51: any, p52: number?, u53: table?) -- Line: 322
    -- upvalues: u1 (copy), u2 (copy), RunService (copy)
    local v54 = p52 or u1.GetCycleLength(u51);
    local math_max_ret = math.max(v54, u2.MinLoopInterval);
    local u55 = true;
    local u56 = (-1 / 0);
    local u57 = nil;
    local u58 = RunService.Heartbeat:Connect(function() -- Line: 329
        -- upvalues: u55 (ref), u56 (ref), math_max_ret (ref), u57 (ref), u1 (ref), u51 (copy), u53 (copy)
        if not u55 then
            return;
        end;

        local os_clock_ret = os.clock();

        if os_clock_ret - u56 < math_max_ret then
            return;
        end;

        u56 = os_clock_ret;
        u57 = u1.Emit(u51, u53);
    end);

    return {
        Stop = function(p59) -- Line: 345, Name: Stop
            -- upvalues: u55 (ref), u58 (ref), u57 (ref)
            u55 = false;

            if u58 then
                u58:Disconnect();
                u58 = nil;
            end;

            if u57 then
                u57:Cancel();
                u57 = nil;
            end;
        end,

        SetInterval = function(p60: table, p61: number?) -- Line: 357, Name: SetInterval
            -- upvalues: math_max_ret (ref), u1 (ref), u51 (copy), u2 (ref)
            local v62 = p61 or u1.GetCycleLength(u51);
            math_max_ret = math.max(v62, u2.MinLoopInterval);
        end,

        IsRunning = function(p63) -- Line: 361, Name: IsRunning
            -- upvalues: u55 (ref)
            return u55;
        end
    };
end;

return u1;