-- ModuleScript: ObjectService
-- Path: ReplicatedStorage/Resources/CosmicMods/ObjectService

-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local Welding = require(script.Parent.Welding);
local mesh_emit = require(ReplicatedStorage.Resources.mesh_emit);

local function ChangeDescendantsProperties(p2, p3, p4, p5) -- Line: 11
    for _, descendant in pairs(p2:GetDescendants()) do
        if descendant:IsA(p3) then
            descendant[p4] = p5;
        end;
    end;
end;

local function SetTrailEnabled(p6, p7) -- Line: 19
    for _, descendant in pairs(p6:GetDescendants()) do
        if descendant:IsA("Trail") then
            descendant.Enabled = p7;
        end;
    end;
end;

local function EmitMeshes(p8) -- Line: 27
    -- upvalues: mesh_emit (copy)
    for _, descendant in pairs(p8:GetDescendants()) do
        if descendant:IsA("Model") and descendant:GetAttribute("AttributesAdded") == true then
            mesh_emit.new(descendant):Emit(descendant:GetPivot());
        end;
    end;
end;

local function SetParticleEnabled(p9, p10) -- Line: 36
    for _, descendant in pairs(p9:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            descendant.Enabled = p10;
        end;
    end;
end;

function u1.SetCollision(p11: table, p12: boolean) -- Line: 44
    -- upvalues: ChangeDescendantsProperties (copy)
    if not p11.Object or p11.Type == "Attachment" then
        return;
    end;

    if p11.Type == "FullMesh" or p11.Type == "ParticlePart" then
        p11.Object.CanCollide = p12;

        return;
    end;

    ChangeDescendantsProperties(p11.Object, "BasePart", "CanCollide", p12);
end;

function u1.SetSize(p13: table, p14: vector) -- Line: 54
    if not p13.Object or p13.Type == "Attachment" then
        return;
    end;

    p13.Object.Size = p14;
end;

function u1.SetTransparency(p15: table, p16: number) -- Line: 59
    -- upvalues: ChangeDescendantsProperties (copy)
    if not p15.Object or p15.Type == "Attachment" then
        return;
    end;

    if p15.Type == "FullMesh" or p15.Type == "ParticlePart" then
        p15.Object.Transparency = p16;

        return;
    end;

    ChangeDescendantsProperties(p15.Object, "BasePart", "Transparency", p16);
end;

function u1.SetCFrame(p17: table, p18) -- Line: 69
    if not p17.Object or p17.Type == "Attachment" then
        return;
    end;

    if p17.Type == "FullMesh" or p17.Type == "ParticlePart" then
        p17.Object.CFrame = p18;

        return;
    end;

    p17.Object:PivotTo(p18);
end;

function u1.SetOrientation(p19: table, p20: vector) -- Line: 79
    if not (p19.Object and (p19.Type ~= "Attachment" and p19.Type ~= "Model")) then
        return;
    end;

    p19.Object.Orientation = p20;
end;

function u1.SetAttachmentCFrame(p21: table, p22: boolean, p23) -- Line: 85
    if not p21.Object or p21.Type ~= "Attachment" then
        return;
    end;

    if p22 then
        p21.Object.WorldCFrame = p23;

        return;
    end;

    p21.Object.CFrame = p23;
end;

function u1.SetAttachmentPosition(p24: table, p25: boolean, p26: vector) -- Line: 95
    if not p24.Object or p24.Type ~= "Attachment" then
        return;
    end;

    if p25 then
        p24.Object.WorldPosition = p26;

        return;
    end;

    p24.Object.Position = p26;
end;

function u1.ParentTo(p27, p28) -- Line: 105
    if not p27.Object then
        return;
    end;

    p27.Object.Parent = p28;
end;

function u1.Destroy(u29: table, p30: number) -- Line: 111
    if not u29.Object then
        return;
    end;

    if p30 == nil or p30 <= 0 then
        u29.Object:Destroy();
    else
        task.delay(p30, function() -- Line: 117
            -- upvalues: u29 (ref)
            u29.Object:Destroy();
        end);
    end;
end;

function u1.Emit(p31) -- Line: 123
    -- upvalues: EmitMeshes (copy)
    if not p31.Object then
        return;
    end;

    EmitMeshes(p31.Object);

    for _, descendant in pairs(p31.Object:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            task.delay(descendant:GetAttribute("EmitDelay"), function() -- Line: 130
                -- upvalues: descendant (copy)
                descendant:Emit(descendant:GetAttribute("EmitCount"));
            end);
        end;

        if descendant:IsA("Sound") then
            descendant:Play();
        end;
    end;
end;

function u1.EmitV2(p32) -- Line: 140
    if not p32.Object then
        return;
    end;

    for _, descendant in pairs(p32.Object:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") and descendant:GetAttribute("EmitDuration") then
            task.delay(descendant:GetAttribute("EmitDelay"), function() -- Line: 146
                -- upvalues: descendant (copy)
                if descendant:GetAttribute("EmitDuration") > 0 then
                    descendant.Enabled = true;
                    task.delay(descendant:GetAttribute("EmitDuration"), function() -- Line: 149
                        -- upvalues: descendant (ref)
                        descendant.Enabled = false;
                    end);
                end;
            end);
        end;
    end;
end;

function u1.SelectiveEmit(p33: table, p34: string) -- Line: 159
    if not p33.Object then
        return;
    end;

    for _, descendant in pairs(p33.Object:GetDescendants()) do
        if descendant.Name == p34 then
            if descendant:IsA("ParticleEmitter") then
                task.delay(descendant:GetAttribute("EmitDelay"), function() -- Line: 165
                    -- upvalues: descendant (copy)
                    descendant:Emit(descendant:GetAttribute("EmitCount"));
                end);
            else
                p33:Emit();
            end;
        end;
    end;
end;

function u1.Enable(p35) -- Line: 175
    -- upvalues: SetParticleEnabled (copy)
    if not p35.Object then
        return;
    end;

    SetParticleEnabled(p35.Object, true);
end;

function u1.Disable(p36) -- Line: 181
    -- upvalues: SetParticleEnabled (copy)
    if not p36.Object then
        return;
    end;

    SetParticleEnabled(p36.Object, false);
end;

function u1.EnableBeams(p37, p38, p39) -- Line: 187
    if not p37.Object then
        return;
    end;

    for _, descendant in pairs(p37.Object:GetDescendants()) do
        if descendant:IsA("Beam") then
            descendant.Enabled = true;
            local Brightness = descendant.Brightness;
            local LightEmission = descendant.LightEmission;
            descendant.Brightness = 0;
            descendant.LightEmission = 1;
            local TweenInfo_new_ret = TweenInfo.new(p39);
            game:GetService("TweenService"):Create(descendant, TweenInfo_new_ret, {
                LightEmission = LightEmission,
                Brightness = Brightness
            }):Play();
        end;

        if descendant:IsA("Trail") then
            descendant.Enabled = true;
        end;
    end;
end;

local u47 = {
    Linear = function(p40) -- Line: 212, Name: Linear
        return p40;
    end,

    Quad = function(p41) -- Line: 213, Name: Quad
        return p41 * p41;
    end,

    Cubic = function(p42) -- Line: 214, Name: Cubic
        return p42 * p42 * p42;
    end,

    Quart = function(p43) -- Line: 215, Name: Quart
        return p43 * p43 * p43 * p43;
    end,

    Quint = function(p44) -- Line: 216, Name: Quint
        return p44 * p44 * p44 * p44 * p44;
    end,

    Sine = function(p45) -- Line: 217, Name: Sine
        return 1 - math.cos(p45 * 3.141592653589793 / 2);
    end,

    Exp = function(p46) -- Line: 218, Name: Exp
        return p46 == 0 and 0 or math.pow(2, 10 * (p46 - 1));
    end
};

local function ApplyEasing(p48, p49, p50) -- Line: 222
    if p50 == "In" then
        return p49(p48);
    end;

    if p50 == "Out" then
        return 1 - p49(1 - p48);
    end;

    if p50 ~= "InOut" then
        return p48;
    end;

    if p48 < 0.5 then
        return p49(p48 * 2) / 2;
    end;

    return 1 - p49((1 - p48) * 2) / 2;
end;

function u1.EnableBeamsV2(p51, u52, p53, p54, u55) -- Line: 239
    -- upvalues: u47 (copy), ApplyEasing (copy)
    if not p51.Object then
        return;
    end;

    local u56 = u47[p53 or "Linear"] or u47.Linear;
    local u57 = p54 or "Out";

    for _, descendant in pairs(p51.Object:GetDescendants()) do
        if descendant:IsA("Beam") then
            task.spawn(function() -- Line: 248
                -- upvalues: descendant (copy), u55 (copy), u52 (copy), ApplyEasing (ref), u56 (copy), u57 (ref)
                local v58 = descendant;
                local Keypoints = v58.Transparency.Keypoints;
                local v59 = typeof(u55) == "NumberSequence";
                local v60 = v59 and u55.Keypoints or nil;
                local v61 = {};
                local v62 = {};

                for i, v in ipairs(Keypoints) do
                    v61[i] = NumberSequenceKeypoint.new(v.Time, 1);
                    local v63;

                    if typeof(u55) == "number" then
                        v63 = u55;
                    elseif v59 and v60[i] then
                        v63 = v60[i].Value;
                    else
                        v63 = v.Value;
                    end;

                    v62[i] = NumberSequenceKeypoint.new(v.Time, v63);
                end;

                v58.Transparency = NumberSequence.new(v61);
                v58.Enabled = true;
                local v64 = tick();

                while true do
                    local v65 = (tick() - v64) / u52;
                    local math_clamp_ret = math.clamp(v65, 0, 1);
                    local v66 = ApplyEasing(math_clamp_ret, u56, u57);
                    local v67 = {};

                    for i = 1, #v61 do
                        local Value = v61[i].Value;
                        v67[i] = NumberSequenceKeypoint.new(v61[i].Time, Value + (v62[i].Value - Value) * v66);
                        local _ = i;
                    end;

                    v58.Transparency = NumberSequence.new(v67);
                    task.wait();

                    if math_clamp_ret >= 1 then
                        v58.Transparency = NumberSequence.new(v62);

                        return;
                    end;
                end;
            end);
        end;
    end;
end;

function u1.EnableTrails(p68, p69) -- Line: 304
    -- upvalues: SetTrailEnabled (copy)
    if not p68.Object then
        return;
    end;

    SetTrailEnabled(p69, true);
end;

function u1.DisableTrails(p70, p71) -- Line: 310
    -- upvalues: SetTrailEnabled (copy)
    if not p70.Object then
        return;
    end;

    SetTrailEnabled(p71, false);
end;

function u1.WeldTo(p72, p73, p74, p75) -- Line: 316
    -- upvalues: Welding (copy)
    if p72.Object and p72.Type ~= "Attachment" then
        local v76 = nil;

        if p74 == "Normal" then
            return Welding.NormalWeld(p73, p72.Object, p75, p73.Name);
        end;

        if p74 == "Constraint" then
            return Welding.WeldConstraint(p73, p72.Object, p73.Name);
        end;

        if p74 == "Motor6D" then
            v76 = Welding.Motor6D(p73, p72.Object, p75, p73.Name);
        end;

        return v76;
    end;
end;

function u1.CreateEffect(p77, p78, p79, p80) -- Line: 332
    -- upvalues: u1 (copy)
    local v81 = {
        Type = p77,
        Object = p78:Clone()
    };
    local v82 = setmetatable(v81, u1);
    v82:SetCFrame(p79);
    v82:ParentTo(p80);

    return v82;
end;

return u1;