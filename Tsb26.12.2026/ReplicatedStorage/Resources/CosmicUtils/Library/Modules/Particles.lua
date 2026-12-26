-- ModuleScript: Particles
-- Path: ReplicatedStorage/Resources/CosmicUtils/Library/Modules/Particles

-- Decompiled with Potassium's decompiler.

local Workspace = game:GetService("Workspace");
local Players = game:GetService("Players");
local Color3_fromRGB_ret = Color3.fromRGB(128, 128, 128);

local function getReferencePart(p1: userdata) -- Line: 8
    if p1:IsA("BasePart") then
        return p1;
    end;

    if p1:IsA("Model") then
        if p1.PrimaryPart then
            return p1.PrimaryPart;
        end;

        for _, descendant in ipairs(p1:GetDescendants()) do
            if descendant:IsA("BasePart") then
                return descendant;
            end;
        end;
    end;

    return nil;
end;

local function buildExcludeList(p2: userdata) -- Line: 24
    -- upvalues: Players (copy), Workspace (copy)
    local v3 = { p2 };

    for _, v in ipairs(Players:GetPlayers()) do
        if v.Character then
            table.insert(v3, v.Character);
        end;
    end;

    local v4 = Workspace:FindFirstChild("World") and Workspace.World:FindFirstChild("Effects");

    if v4 then
        table.insert(v3, v4);
    end;

    return v3;
end;

local function getGroundInfo(p5: userdata?, p6: number, p7: userdata) -- Line: 36
    -- upvalues: Color3_fromRGB_ret (copy), buildExcludeList (copy), Workspace (copy)
    if not p5 then
        return {
            Hit = false,
            Color = Color3_fromRGB_ret,
            Material = Enum.Material.Air
        };
    end;

    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = buildExcludeList(p7);
    local v8 = p5.Position + Vector3.new(0, -0.25, 0);
    local v9 = -math.max(p6, 1);
    local v10 = Workspace:Raycast(v8, Vector3.new(0, v9, 0), RaycastParams_new_ret);

    if v10 and v10.Instance then
        return {
            Hit = true,
            Color = v10.Instance.Color,
            Material = v10.Material
        };
    end;

    local v11 = Color3_fromRGB_ret;
    local v12;

    if typeof(p7.GetAttribute) == "function" then
        v12 = p7:GetAttribute("GroundFallbackColor");

        if typeof(v12) ~= "Color3" then
            v12 = v11;
        end;
    else
        v12 = v11;
    end;

    return {
        Hit = false,
        Color = v12,
        Material = Enum.Material.Air
    };
end;

local u13 = {
    Rock = { Enum.Material.Slate, Enum.Material.Concrete, Enum.Material.Rock },
    Grass = { Enum.Material.Grass }
};

local function canPlayParticle(p14: string, p15: any) -- Line: 82
    -- upvalues: u13 (copy)
    local v16 = u13[p14];

    if not v16 then
        return true;
    end;

    for _, v in ipairs(v16) do
        if v == p15 then
            return true;
        end;
    end;

    return false;
end;

local function recolorIfSmoke(p17: userdata, p18) -- Line: 93
    if p17.Name ~= "Smoke" then
        return;
    end;

    p17.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, p18), ColorSequenceKeypoint.new(1, p18) });
end;

return {
    emitParticles = function(p19: userdata) -- Line: 101, Name: emitParticles
        -- upvalues: getReferencePart (copy), getGroundInfo (copy), u13 (copy), recolorIfSmoke (copy)
        local v20 = getGroundInfo(getReferencePart(p19), 20, p19);

        for _, descendant in p19:GetDescendants() do
            if descendant:IsA("ParticleEmitter") then
                local Material = v20.Material;
                local v21 = u13[descendant.Name];
                local u22, v23;

                if v21 then
                    u22 = descendant;
                    v23 = false;

                    for _, v in ipairs(v21) do
                        if v == Material then
                            v23 = true;
                            break;
                        end;
                    end;
                else
                    u22 = descendant;
                    v23 = true;
                end;

                if v23 then
                    recolorIfSmoke(u22, v20.Color);
                    local Attribute = u22:GetAttribute("EmitDelay");
                    local u24 = u22:GetAttribute("EmitCount") or 0;
                    local Attribute2 = u22:GetAttribute("EmitDuration");

                    if u24 > 0 then
                        if Attribute then
                            task.delay(Attribute, function() -- Line: 121
                                -- upvalues: u22 (copy), u24 (copy)
                                if u22.Parent then
                                    u22:Emit(u24);
                                end;
                            end);
                        elseif u22.Parent then
                            u22:Emit(u24);
                        end;
                    end;

                    if Attribute2 then
                        if Attribute then
                            task.delay(Attribute, function() -- Line: 131
                                -- upvalues: u22 (copy), Attribute2 (copy)
                                if not u22.Parent then
                                    return;
                                end;

                                u22.Enabled = true;
                                task.wait(Attribute2);

                                if u22.Parent then
                                    u22.Enabled = false;
                                end;
                            end);
                        else
                            u22.Enabled = true;
                            task.delay(Attribute2, function() -- Line: 139
                                -- upvalues: u22 (copy)
                                if u22.Parent then
                                    u22.Enabled = false;
                                end;
                            end);
                        end;
                    end;
                else
                    u22.Enabled = false;
                end;
            end;
        end;
    end,

    enableParticles = function(p25: userdata) -- Line: 147, Name: enableParticles
        -- upvalues: getReferencePart (copy), getGroundInfo (copy), u13 (copy), recolorIfSmoke (copy)
        local u26 = getGroundInfo(getReferencePart(p25), 20, p25);

        local function enableOne(p27: userdata) -- Line: 151
            -- upvalues: u26 (copy), u13 (ref), recolorIfSmoke (ref)
            if not p27:IsA("ParticleEmitter") then
                if p27:IsA("Trail") or p27:IsA("Beam") then
                    p27.Enabled = true;
                end;

                return;
            end;

            local Material = u26.Material;
            local v28 = u13[p27.Name];
            local v29;

            if v28 then
                v29 = false;

                for _, v in ipairs(v28) do
                    if v == Material then
                        v29 = true;
                        break;
                    end;
                end;
            else
                v29 = true;
            end;

            if not v29 then
                p27.Enabled = false;

                return;
            end;

            recolorIfSmoke(p27, u26.Color);
            p27.Enabled = true;
        end;

        enableOne(p25);

        for _, descendant in p25:GetDescendants() do
            enableOne(descendant);
        end;
    end,

    disableParticles = function(p30: userdata) -- Line: 170, Name: disableParticles
        local function disableOne(p31: userdata) -- Line: 171
            if p31:IsA("ParticleEmitter") or (p31:IsA("Trail") or p31:IsA("Beam")) then
                p31.Enabled = false;
            end;
        end;

        if p30:IsA("ParticleEmitter") or (p30:IsA("Trail") or p30:IsA("Beam")) then
            p30.Enabled = false;
        end;

        for _, descendant in p30:GetDescendants() do
            if descendant:IsA("ParticleEmitter") or (descendant:IsA("Trail") or descendant:IsA("Beam")) then
                descendant.Enabled = false;
            end;
        end;
    end
};