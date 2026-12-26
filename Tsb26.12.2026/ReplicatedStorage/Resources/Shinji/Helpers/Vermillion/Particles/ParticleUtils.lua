-- ModuleScript: ParticleUtils
-- Path: ReplicatedStorage/Resources/Shinji/Helpers/Vermillion/Particles/ParticleUtils

-- Decompiled with Potassium's decompiler.

local v1 = {};
local FlattenInstances = require(script.Parent.Parent:WaitForChild("Shared"):WaitForChild("InstanceUtils")).FlattenInstances;
v1.FlattenInstances = FlattenInstances;

local function CollectByClass(p2: any, p3: string) -- Line: 9
    -- upvalues: FlattenInstances (copy)
    local v4 = {};

    for _, v in FlattenInstances(p2) do
        if v:IsA(p3) then
            v4[#v4 + 1] = v;
        else
            for _, descendant in v:GetDescendants() do
                if descendant:IsA(p3) then
                    v4[#v4 + 1] = descendant;
                end;
            end;
        end;
    end;

    return v4;
end;

function v1.GetEmitters(p5) -- Line: 25
    -- upvalues: CollectByClass (copy)
    return CollectByClass(p5, "ParticleEmitter");
end;

function v1.GetBeams(p6) -- Line: 29
    -- upvalues: CollectByClass (copy)
    return CollectByClass(p6, "Beam");
end;

function v1.GetTrails(p7) -- Line: 33
    -- upvalues: CollectByClass (copy)
    return CollectByClass(p7, "Trail");
end;

function v1.GetStreams(p8) -- Line: 37
    -- upvalues: FlattenInstances (copy)
    local u9 = {};

    for _, v in FlattenInstances(p8) do
        local function Check(p10: userdata) -- Line: 40
            -- upvalues: u9 (copy)
            if p10:IsA("ParticleEmitter") or (p10:IsA("Beam") or p10:IsA("Trail")) then
                u9[#u9 + 1] = p10;
            end;
        end;

        if v:IsA("ParticleEmitter") or (v:IsA("Beam") or v:IsA("Trail")) then
            u9[#u9 + 1] = v;
        end;

        for _, descendant in v:GetDescendants() do
            if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
                u9[#u9 + 1] = descendant;
            end;
        end;
    end;

    return u9;
end;

function v1.ClampNonNeg(p11) -- Line: 51
    return type(p11) ~= "number" and 0 or (p11 ~= p11 and 0 or (p11 < 0 and 0 or (p11 > 1000000000 and 1000000000 or p11)));
end;

function v1.ClampPositive(p12: any, p13: number, p14: number) -- Line: 59
    if type(p12) ~= "number" then
        return p13;
    end;

    if p12 ~= p12 then
        return p13;
    end;

    if p12 < p13 then
        return p13;
    end;

    if p14 < p12 then
        return p14;
    end;

    return p12;
end;

function v1.RoundNonNegInt(p15) -- Line: 70
    local v16 = type(p15) ~= "number" and 0 or (p15 ~= p15 and 0 or (p15 < 0 and 0 or (p15 > 1000000000 and 1000000000 or p15)));

    return math.floor(v16 + 0.5);
end;

return v1;