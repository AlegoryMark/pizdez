-- ModuleScript: Duration
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/OverHeaven/Part_Icles/Duration

-- Decompiled with Potassium's decompiler.

local Graph = require(script.Parent.Graph);
local u1 = {};

local function resolveDuration(p2) -- Line: 15
    if p2 == nil then
        return 0;
    end;

    if typeof(p2) == "number" then
        return p2;
    end;

    local v3 = {};

    for i in tostring(p2):gmatch("[^,]+") do
        local v4 = tonumber(i:match("^%s*(.-)%s*$"));

        if v4 then
            table.insert(v3, v4);
        end;
    end;

    if #v3 == 0 then
        return 0;
    end;

    if #v3 == 1 then
        return v3[1];
    end;

    return math.max(v3[1], v3[2]);
end;

function u1.computeTrueLifetime(p5, p6, p7) -- Line: 32
    -- upvalues: Graph (copy)
    if not p5 or p5 <= 0 then
        return 0;
    end;

    if not p6 then
        return p5;
    end;

    if Graph.IsStatic(p6) then
        local StaticValue = Graph.GetStaticValue(p6, 1);

        if StaticValue == 1 then
            return p5;
        end;

        if StaticValue == 0 then
            return nil;
        end;

        if StaticValue > 0 then
            return p5 / StaticValue;
        end;

        return p5 / -StaticValue;
    end;

    local v8 = p7 or {};
    local v9 = Graph.QueryPointsWithTime(0, p6, v8) < 0;
    local v10 = p5 / 200;
    local v11 = v9 and p5 and p5 or 0;
    local v12 = 0;

    for i = 1, 200 do
        local v13 = v11 + Graph.QueryPointsWithTime(i / 200, p6, v8) * v10;

        if not v9 and p5 <= v13 then
            return v12 + (p5 - v11) / (v13 - v11) * v10;
        end;

        if v9 and v13 <= 0 then
            return v12 + v11 / (v11 - v13) * v10;
        end;

        v12 = v12 + v10;
        v11 = v13;
        local _ = i;
    end;

    local v14 = Graph.QueryPointsWithTime(1, p6, v8);

    if v9 then
        if v14 >= 0 then
            return nil;
        end;

        return v12 + v11 / -v14;
    end;

    if v14 <= 0 then
        return nil;
    end;

    return v12 + (p5 - v11) / v14;
end;

function u1.computeItemLifecycle(p15, p16) -- Line: 86
    -- upvalues: resolveDuration (copy), u1 (copy)
    if not p15:GetAttribute("Transformed") then
        if not p15:IsA("ParticleEmitter") then
            if p15:IsA("Trail") then
                local v17 = p15:GetAttribute("EmitDelay") or 0;
                local v18 = resolveDuration(p15:GetAttribute("EmitDuration"));

                return v18 > 0 and {
                    infinite = false,
                    emitDelay = v17,
                    emitDur = v18,
                    lifecycle = p15.Lifetime or 0
                } or nil;
            end;

            if not p15:IsA("Beam") then
                return nil;
            end;

            local v19 = tonumber(p15:GetAttribute("EmitDelay")) or 0;
            local v20 = tonumber(p15:GetAttribute("EmitDuration")) or 0;

            return v20 > 0 and {
                lifecycle = 0,
                infinite = false,
                emitDelay = v19,
                emitDur = v20
            } or nil;
        end;

        local Attribute = p15:GetAttribute("EmitCount");
        local v21 = tonumber(p15:GetAttribute("EmitDelay")) or 0;
        local v22 = tonumber(p15:GetAttribute("EmitDuration")) or 0;

        if (Attribute == nil and 1 or Attribute) <= 0 and v22 <= 0 then
            return nil;
        end;

        local Lifetime = p15.Lifetime;

        return {
            infinite = false,
            emitDelay = v21,
            emitDur = v22,
            lifecycle = typeof(Lifetime) == "NumberRange" and (Lifetime.Max or 0) or 0
        };
    end;

    local PartIcleProperties = p15:FindFirstChild("PartIcleProperties");
    local v23 = p15:GetAttribute("EmitDelay") or 0;
    local v24 = resolveDuration(p15:GetAttribute("EmitDuration"));
    local Attribute = p15:GetAttribute("EmitCount");
    local v25 = Attribute == nil and 1 or Attribute;

    if p16 then
        if p16.Delay ~= nil then
            v23 = p16.Delay;
        end;

        if p16.Duration ~= nil then
            v24 = resolveDuration(p16.Duration);
        end;

        if p16.Count ~= nil then
            v25 = p16.Count;
        end;
    end;

    local v26 = p15:GetAttribute("EmissionMode") or "Emit";
    local v27 = p15:GetAttribute("AnimateLoop") == true;

    if v26 == "Animate" and (v27 and v24 <= 0) then
        return {
            emitDur = 0,
            lifecycle = 0,
            infinite = true,
            emitDelay = v23
        };
    end;

    if v25 <= 0 and v24 <= 0 and v26 ~= "Animate" then
        return nil;
    end;

    local v28;

    if PartIcleProperties then
        v28 = PartIcleProperties:GetAttribute("Lifetime");
    else
        v28 = PartIcleProperties;
    end;

    local v29 = 0;

    if typeof(v28) == "NumberRange" then
        v28 = v28.Max;
    elseif type(v28) ~= "number" then
        v28 = v29;
    end;

    local v30;

    if PartIcleProperties then
        v30 = PartIcleProperties:GetAttribute("Timescale");
    else
        v30 = PartIcleProperties;
    end;

    local v31 = u1.computeTrueLifetime(v28, v30, nil);

    if v31 == nil then
        return {
            lifecycle = 0,
            infinite = true,
            emitDelay = v23,
            emitDur = v24
        };
    end;

    local v32 = PartIcleProperties and PartIcleProperties:GetAttribute("PartLife") or 0;

    if v26 == "Animate" then
        if v24 < v31 then
            v24 = v31;
        end;
    end;

    return {
        infinite = false,
        emitDelay = v23,
        emitDur = v24,
        lifecycle = v31 + v32
    };
end;

function u1.computeMaxDuration(p33, p34, p35) -- Line: 158
    -- upvalues: u1 (copy)
    if not p33 then
        return 0;
    end;

    local v36 = p34 or 0;
    local v37 = u1.computeItemLifecycle(p33, p35);
    local v38 = 0;
    local v39 = false;

    if v37 then
        if v37.infinite then
            return nil;
        end;

        v38 = v36 + v37.emitDelay + v37.emitDur + v37.lifecycle;
        v36 = v36 + v37.emitDelay;
        p33:GetAttribute("Transformed");
    elseif p33:GetAttribute("Transformed") then
        v39 = true;
    end;

    if not v39 then
        for _, child in ipairs(p33:GetChildren()) do
            if child.Name == "RenderTemplate" then
                for _, descendant in ipairs(child:GetDescendants()) do
                    if descendant:GetAttribute("Transformed") then
                        local v40 = u1.computeMaxDuration(descendant, v36);

                        if v40 == nil then
                            return nil;
                        end;

                        if v38 < v40 then
                            v38 = v40;
                        end;
                    end;
                end;
            else
                local v41 = u1.computeMaxDuration(child, v36, p35);

                if v41 == nil then
                    return nil;
                end;

                if v38 < v41 then
                    v38 = v41;
                end;
            end;
        end;
    end;

    return v38;
end;

return u1;