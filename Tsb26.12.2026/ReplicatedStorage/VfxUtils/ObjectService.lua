-- ModuleScript: ObjectService
-- Path: ReplicatedStorage/VfxUtils/ObjectService

-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;
game:GetService("ReplicatedStorage");

local function ChangeDescendantsProperties(p2, p3, p4, p5) -- Line: 7
    for _, descendant in pairs(p2:GetDescendants()) do
        if descendant:IsA(p3) then
            descendant[p4] = p5;
        end;
    end;
end;

local function SetTrailEnabled(p6, p7) -- Line: 15
    for _, descendant in pairs(p6:GetDescendants()) do
        if descendant:IsA("Trail") then
            descendant.Enabled = p7;
        end;
    end;
end;

local function SetParticleEnabled(p8, p9) -- Line: 23
    for _, descendant in pairs(p8:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            descendant.Enabled = p9;
        end;
    end;
end;

local function AddOriginals(p10) -- Line: 31
    local Vector3Value = Instance.new("Vector3Value");
    Vector3Value.Name = "OriginalSize";
    Vector3Value.Parent = p10;
    Vector3Value.Value = p10.Size;
    local NumberValue = Instance.new("NumberValue");
    NumberValue.Name = "OriginalTransparency";
    NumberValue.Parent = p10;
    NumberValue.Value = p10.Transparency;
end;

local function AddOriginalsV2(p11) -- Line: 43
    local Vector3Value = Instance.new("Vector3Value");
    Vector3Value.Name = "OriginalScale";
    Vector3Value.Parent = p11;
    Vector3Value.Value = p11.scale;
end;

function u1.SetCollision(p12: table, p13: boolean) -- Line: 50
    -- upvalues: ChangeDescendantsProperties (copy)
    if not p12.Object or p12.Type == "Attachment" then
        return;
    end;

    if p12.Type == "FullMesh" or p12.Type == "ParticlePart" then
        p12.Object.CanCollide = p13;

        return;
    end;

    ChangeDescendantsProperties(p12.Object, "BasePart", "CanCollide", p13);
end;

function u1.SetSize(p14: table, p15: vector) -- Line: 60
    if not p14.Object or p14.Type == "Attachment" then
        return;
    end;

    p14.Object.Size = p15;
end;

function u1.SetTransparency(p16: table, p17: number) -- Line: 65
    -- upvalues: ChangeDescendantsProperties (copy)
    if not p16.Object or p16.Type == "Attachment" then
        return;
    end;

    if p16.Type == "FullMesh" or p16.Type == "ParticlePart" then
        p16.Object.Transparency = p17;

        return;
    end;

    ChangeDescendantsProperties(p16.Object, "BasePart", "Transparency", p17);
end;

function u1.SetCFrame(p18: table, p19) -- Line: 75
    if not p18.Object or p18.Type == "Attachment" then
        return;
    end;

    if p18.Type == "FullMesh" or p18.Type == "ParticlePart" then
        p18.Object.CFrame = p19;

        return;
    end;

    p18.Object:PivotTo(p19);
end;

function u1.SetOrientation(p20: table, p21: vector) -- Line: 85
    if not (p20.Object and (p20.Type ~= "Attachment" and p20.Type ~= "Model")) then
        return;
    end;

    p20.Object.Orientation = p21;
end;

function u1.SetAttachmentCFrame(p22: table, p23: boolean, p24) -- Line: 91
    if not p22.Object or p22.Type ~= "Attachment" then
        return;
    end;

    if p23 then
        p22.Object.WorldCFrame = p24;

        return;
    end;

    p22.Object.CFrame = p24;
end;

function u1.SetAttachmentPosition(p25: table, p26: boolean, p27: vector) -- Line: 101
    if not p25.Object or p25.Type ~= "Attachment" then
        return;
    end;

    if p26 then
        p25.Object.WorldPosition = p27;

        return;
    end;

    p25.Object.Position = p27;
end;

function u1.ParentTo(p28, p29) -- Line: 111
    if not p28.Object then
        return;
    end;

    p28.Object.Parent = p29;
end;

function u1.SetOriginals(p30) -- Line: 117
    if not p30.Object or p30.Type == "Attachment" then
        return;
    end;

    if p30.Type == "Model" then
        for _, descendant in pairs(p30.Object:GetDescendants()) do
            if descendant:IsA("BasePart") then
                local Vector3Value = Instance.new("Vector3Value");
                Vector3Value.Name = "OriginalSize";
                Vector3Value.Parent = descendant;
                Vector3Value.Value = descendant.Size;
                local NumberValue = Instance.new("NumberValue");
                NumberValue.Name = "OriginalTransparency";
                NumberValue.Parent = descendant;
                NumberValue.Value = descendant.Transparency;
            end;

            if descendant:IsA("SpecialMesh") then
                local Vector3Value = Instance.new("Vector3Value");
                Vector3Value.Name = "OriginalScale";
                Vector3Value.Parent = descendant;
                Vector3Value.Value = descendant.scale;
            end;
        end;

        return;
    end;

    if p30.Type ~= "MeshPart" then
        local Object = p30.Object;
        local Vector3Value = Instance.new("Vector3Value");
        Vector3Value.Name = "OriginalSize";
        Vector3Value.Parent = Object;
        Vector3Value.Value = Object.Size;
        local NumberValue = Instance.new("NumberValue");
        NumberValue.Name = "OriginalTransparency";
        NumberValue.Parent = Object;
        NumberValue.Value = Object.Transparency;

        return;
    end;

    for _, descendant in pairs(p30.Object:GetDescendants()) do
        if descendant:IsA("SpecialMesh") then
            local Vector3Value = Instance.new("Vector3Value");
            Vector3Value.Name = "OriginalScale";
            Vector3Value.Parent = descendant;
            Vector3Value.Value = descendant.scale;
        end;
    end;

    local Object = p30.Object;
    local Vector3Value = Instance.new("Vector3Value");
    Vector3Value.Name = "OriginalSize";
    Vector3Value.Parent = Object;
    Vector3Value.Value = Object.Size;
    local NumberValue = Instance.new("NumberValue");
    NumberValue.Name = "OriginalTransparency";
    NumberValue.Parent = Object;
    NumberValue.Value = Object.Transparency;
end;

function u1.Destroy(u31: table, p32: number) -- Line: 141
    if not u31.Object then
        return;
    end;

    if p32 == nil or p32 <= 0 then
        u31.Object:Destroy();
    else
        task.delay(p32, function() -- Line: 148
            -- upvalues: u31 (ref)
            u31.Object:Destroy();
            u31 = nil;
        end);
    end;
end;

function u1.Emit(p33) -- Line: 155
    if not p33.Object then
        return;
    end;

    for _, descendant in pairs(p33.Object:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            task.delay(descendant:GetAttribute("EmitDelay"), function() -- Line: 160
                -- upvalues: descendant (copy)
                descendant:Emit(descendant:GetAttribute("EmitCount"));
            end);
        end;

        if descendant:IsA("Sound") then
            descendant:Play();
        end;
    end;
end;

function u1.EmitV2(p34) -- Line: 170
    if not p34.Object then
        return;
    end;

    for _, descendant in pairs(p34.Object:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") and descendant:GetAttribute("EmitDuration") then
            task.delay(descendant:GetAttribute("EmitDelay"), function() -- Line: 176
                -- upvalues: descendant (copy)
                if descendant:GetAttribute("EmitDuration") > 0 then
                    descendant.Enabled = true;
                    task.delay(descendant:GetAttribute("EmitDuration"), function() -- Line: 179
                        -- upvalues: descendant (ref)
                        descendant.Enabled = false;
                    end);
                end;
            end);
        end;
    end;
end;

function u1.SelectiveEmit(p35: table, p36: string) -- Line: 189
    if not p35.Object then
        return;
    end;

    for _, descendant in pairs(p35.Object:GetDescendants()) do
        if descendant.Name == p36 then
            if descendant:IsA("ParticleEmitter") then
                task.delay(descendant:GetAttribute("EmitDelay"), function() -- Line: 195
                    -- upvalues: descendant (copy)
                    descendant:Emit(descendant:GetAttribute("EmitCount"));
                end);
            else
                p35:Emit();
            end;
        end;
    end;
end;

function u1.Enable(p37) -- Line: 205
    -- upvalues: SetParticleEnabled (copy)
    if not p37.Object then
        return;
    end;

    SetParticleEnabled(p37.Object, true);
end;

function u1.Disable(p38) -- Line: 211
    -- upvalues: SetParticleEnabled (copy)
    if not p38.Object then
        return;
    end;

    SetParticleEnabled(p38.Object, false);
end;

function u1.EnableBeams(p39, p40, p41) -- Line: 217
    if not p39.Object then
        return;
    end;

    for _, descendant in pairs(p39.Object:GetDescendants()) do
        if descendant:IsA("Beam") then
            descendant.Enabled = true;
            local Brightness = descendant.Brightness;
            local LightEmission = descendant.LightEmission;
            descendant.Brightness = 0;
            descendant.LightEmission = 1;
            local TweenInfo_new_ret = TweenInfo.new(p41);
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

local u49 = {
    Linear = function(p42) -- Line: 242, Name: Linear
        return p42;
    end,

    Quad = function(p43) -- Line: 243, Name: Quad
        return p43 * p43;
    end,

    Cubic = function(p44) -- Line: 244, Name: Cubic
        return p44 * p44 * p44;
    end,

    Quart = function(p45) -- Line: 245, Name: Quart
        return p45 * p45 * p45 * p45;
    end,

    Quint = function(p46) -- Line: 246, Name: Quint
        return p46 * p46 * p46 * p46 * p46;
    end,

    Sine = function(p47) -- Line: 247, Name: Sine
        return 1 - math.cos(p47 * 3.141592653589793 / 2);
    end,

    Exp = function(p48) -- Line: 248, Name: Exp
        return p48 == 0 and 0 or math.pow(2, 10 * (p48 - 1));
    end
};

local function ApplyEasing(p50, p51, p52) -- Line: 252
    if p52 == "In" then
        return p51(p50);
    end;

    if p52 == "Out" then
        return 1 - p51(1 - p50);
    end;

    if p52 ~= "InOut" then
        return p50;
    end;

    if p50 < 0.5 then
        return p51(p50 * 2) / 2;
    end;

    return 1 - p51((1 - p50) * 2) / 2;
end;

function u1.DisableBeams(p53, u54, p55, p56) -- Line: 269
    -- upvalues: u49 (copy), ApplyEasing (copy)
    if not p53.Object then
        return;
    end;

    local u57 = u49[p55 or "Linear"] or u49.Linear;
    local u58 = p56 or "Out";

    for _, descendant in pairs(p53.Object:GetDescendants()) do
        if descendant:IsA("Beam") then
            task.spawn(function() -- Line: 278
                -- upvalues: descendant (copy), u54 (copy), ApplyEasing (ref), u57 (copy), u58 (ref)
                local v59 = descendant;
                local Keypoints = v59.Transparency.Keypoints;
                local v60 = {};

                for i, v in ipairs(Keypoints) do
                    v60[i] = v.Value;
                end;

                local v61 = tick();

                while true do
                    local v62 = (tick() - v61) / u54;
                    local math_clamp_ret = math.clamp(v62, 0, 1);
                    local v63 = ApplyEasing(math_clamp_ret, u57, u58);
                    local v64 = {};

                    for i, v in ipairs(Keypoints) do
                        v64[i] = NumberSequenceKeypoint.new(v.Time, v60[i] + (1 - v60[i]) * v63);
                    end;

                    v59.Enabled = false;
                    v59.Transparency = NumberSequence.new(v64);
                    v59.Enabled = true;
                    task.wait();

                    if math_clamp_ret >= 1 then
                        return;
                    end;
                end;
            end);
        end;
    end;
end;

function u1.EnableTrails(p65, p66) -- Line: 313
    -- upvalues: SetTrailEnabled (copy)
    if not p65.Object then
        return;
    end;

    SetTrailEnabled(p66, true);
end;

function u1.DisableTrails(p67, p68) -- Line: 319
    -- upvalues: SetTrailEnabled (copy)
    if not p67.Object then
        return;
    end;

    SetTrailEnabled(p68, false);
end;

function u1.CreateEffect(p69, p70, p71, p72) -- Line: 325
    -- upvalues: u1 (copy)
    local v73 = {
        Type = p69,
        Object = p70:Clone()
    };
    local v74 = setmetatable(v73, u1);
    v74:SetCFrame(p71);
    v74:ParentTo(p72);
    v74:SetOriginals();

    return v74;
end;

return u1;