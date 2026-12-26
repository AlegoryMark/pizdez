-- ModuleScript: Particles
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/KingOfCurses/Kit/Utils/ZLib/Particles

-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
local v1 = {};
local u2 = {
    Rock = {
        [Enum.Material.Slate] = true,
        [Enum.Material.Concrete] = true,
        [Enum.Material.Rock] = true
    },
    Grass = {
        [Enum.Material.Grass] = true
    },
    Smoke = {
        [Enum.Material.Grass] = true,
        [Enum.Material.Slate] = true,
        [Enum.Material.Concrete] = true,
        [Enum.Material.Rock] = true
    }
};
local RaycastParams_new_ret = RaycastParams.new();
RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
(function() -- Line: 34, Name: updateRaycastFilter
    -- upvalues: RaycastParams_new_ret (copy)
    local v3 = {};
    local Ignore = workspace:FindFirstChild("Ignore");
    local Live = workspace:FindFirstChild("Live");
    local Thrown = workspace:FindFirstChild("Thrown");

    if Ignore then
        table.insert(v3, Ignore);
    end;

    if Live then
        table.insert(v3, Live);
    end;

    if Thrown then
        table.insert(v3, Thrown);
    end;

    RaycastParams_new_ret.FilterDescendantsInstances = v3;
end)();

local function flattenInstances(p4) -- Line: 49
    local u5 = {};

    local function push(p6) -- Line: 52
        -- upvalues: u5 (copy), push (copy)
        if typeof(p6) == "Instance" then
            u5[#u5 + 1] = p6;

            return;
        end;

        if typeof(p6) == "table" then
            for _, v in ipairs(p6) do
                push(v);
            end;
        end;
    end;

    push(p4);

    return u5;
end;

local function getCFrame(p7: userdata) -- Line: 66
    if p7:IsA("Model") then
        local PrimaryPart = p7.PrimaryPart;

        return PrimaryPart and PrimaryPart.CFrame or CFrame.new();
    end;

    if p7:IsA("BasePart") then
        return p7.CFrame;
    end;

    if p7:IsA("Attachment") then
        return p7.WorldCFrame;
    end;

    return CFrame.new();
end;

local function groundCast(p8: userdata) -- Line: 78
    -- upvalues: getCFrame (copy), RaycastParams_new_ret (copy)
    local v9 = getCFrame(p8);
    local v10 = workspace:Raycast(v9.Position, Vector3.new(0, -5, 0), RaycastParams_new_ret);

    return v10 and v10.Instance and {
        Color = v10.Instance.Color,
        Material = v10.Material
    } or nil;
end;

function v1.Emit(p11, p12) -- Line: 91
    -- upvalues: groundCast (copy), u2 (copy)
    local l_ipairs = ipairs;
    local u13 = {};

    local function u15(p14) -- Line: 52
        -- upvalues: u13 (copy), u15 (copy)
        if typeof(p14) == "Instance" then
            u13[#u13 + 1] = p14;

            return;
        end;

        if typeof(p14) == "table" then
            for _, v in ipairs(p14) do
                u15(v);
            end;
        end;
    end;

    u15(p12);

    for _, v in l_ipairs(u13) do
        local u16 = groundCast(v);

        for _, descendant in ipairs(v:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                local v17 = descendant:GetAttribute("EmitDelay") or 0;
                local Attribute = descendant:GetAttribute("EmitDuration");
                local u18 = descendant:GetAttribute("EmitCount") or 1;
                task.delay(v17, function() -- Line: 104
                    -- upvalues: descendant (copy), u16 (copy), u2 (ref), u18 (copy), Attribute (copy)
                    if not descendant.Parent then
                        return;
                    end;

                    if u16 and u2[descendant.Name] then
                        descendant.Color = ColorSequence.new(u16.Color);
                    end;

                    descendant:Emit((math.max(u18, 1)));

                    if Attribute and Attribute > 0 then
                        descendant.Enabled = true;
                        task.delay(Attribute, function() -- Line: 116
                            -- upvalues: descendant (ref)
                            if descendant.Parent then
                                descendant.Enabled = false;
                            end;
                        end);
                    end;
                end);
            end;
        end;
    end;
end;

local u19 = {};

function v1.Enable(p20: table, p21: any, p22: number?) -- Line: 129
    -- upvalues: u2 (copy), u19 (copy), groundCast (copy)
    local l_ipairs = ipairs;
    local u23 = {};

    local function u25(p24) -- Line: 52
        -- upvalues: u23 (copy), u25 (copy)
        if typeof(p24) == "Instance" then
            u23[#u23 + 1] = p24;

            return;
        end;

        if typeof(p24) == "table" then
            for _, v in ipairs(p24) do
                u25(v);
            end;
        end;
    end;

    u25(p21);

    for _, v in l_ipairs(u23) do
        for _, descendant in ipairs(v:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                local Name = descendant.Name;

                if u2[Name] then
                    if u19[descendant] then
                        task.cancel(u19[descendant]);
                    end;

                    u19[descendant] = task.spawn(function() -- Line: 140
                        -- upvalues: descendant (copy), groundCast (ref), u2 (ref), Name (copy), u19 (ref)
                        while descendant.Parent do
                            local v26 = groundCast(descendant.Parent);

                            if v26 and u2[Name][v26.Material] then
                                descendant.Enabled = true;
                                descendant.Color = ColorSequence.new(v26.Color);
                            else
                                descendant.Enabled = false;
                            end;

                            task.wait(0.25);
                        end;

                        u19[descendant] = nil;
                    end);

                    if p22 and p22 > 0 then
                        task.delay(p22, function() -- Line: 157
                            -- upvalues: descendant (copy), u19 (ref)
                            if descendant.Parent then
                                descendant.Enabled = false;
                            end;

                            if u19[descendant] then
                                task.cancel(u19[descendant]);
                                u19[descendant] = nil;
                            end;
                        end);
                    end;
                else
                    descendant.Enabled = true;

                    if p22 and p22 > 0 then
                        task.delay(p22, function() -- Line: 179
                            -- upvalues: descendant (copy)
                            if descendant.Parent then
                                descendant.Enabled = false;
                            end;
                        end);
                    end;
                end;
            elseif descendant:IsA("Beam") or descendant:IsA("Trail") then
                descendant.Enabled = true;

                if p22 and p22 > 0 then
                    task.delay(p22, function() -- Line: 179
                        -- upvalues: descendant (copy)
                        if descendant.Parent then
                            descendant.Enabled = false;
                        end;
                    end);
                end;
            end;
        end;
    end;
end;

function v1.Disable(p27, p28) -- Line: 189
    -- upvalues: u19 (copy)
    local l_ipairs = ipairs;
    local u29 = {};

    local function u31(p30) -- Line: 52
        -- upvalues: u29 (copy), u31 (copy)
        if typeof(p30) == "Instance" then
            u29[#u29 + 1] = p30;

            return;
        end;

        if typeof(p30) == "table" then
            for _, v in ipairs(p30) do
                u31(v);
            end;
        end;
    end;

    u31(p28);

    for _, v in l_ipairs(u29) do
        for _, descendant in ipairs(v:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
                descendant.Enabled = false;

                if u19[descendant] then
                    task.cancel(u19[descendant]);
                    u19[descendant] = nil;
                end;
            end;
        end;
    end;
end;

local u32 = {};

local function createTween(u33: userdata, p34: number, p35: table) -- Line: 206
    -- upvalues: u32 (copy), TweenService (copy)
    if u32[u33] then
        u32[u33]:Cancel();
    end;

    local v36 = TweenService:Create(u33, TweenInfo.new(p34, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), p35);
    u32[u33] = v36;
    v36.Completed:Once(function() -- Line: 218
        -- upvalues: u32 (ref), u33 (copy)
        u32[u33] = nil;
    end);

    return v36;
end;

function v1.Freeze(p37: table, p38: any, p39: number?, p40: number?, p41: number?) -- Line: 225
    -- upvalues: createTween (copy)
    local l_ipairs = ipairs;
    local u42 = {};

    local function u44(p43) -- Line: 52
        -- upvalues: u42 (copy), u44 (copy)
        if typeof(p43) == "Instance" then
            u42[#u42 + 1] = p43;

            return;
        end;

        if typeof(p43) == "table" then
            for _, v in ipairs(p43) do
                u44(v);
            end;
        end;
    end;

    u44(p38);
    local v45 = p39 or 1;
    local u46 = p41 or 0.5;

    for _, v in l_ipairs(u42) do
        for _, descendant in ipairs(v:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                createTween(descendant, v45, {
                    TimeScale = 0
                }):Play();

                if p40 and p40 > 0 then
                    task.delay(p40, function() -- Line: 235
                        -- upvalues: descendant (copy), createTween (ref), u46 (copy)
                        if descendant.Parent then
                            createTween(descendant, u46, {
                                TimeScale = 1
                            }):Play();
                        end;
                    end);
                end;
            elseif descendant:IsA("Beam") then
                local TextureSpeed = descendant.TextureSpeed;
                createTween(descendant, v45, {
                    TextureSpeed = 0
                }):Play();

                if p40 and p40 > 0 then
                    task.delay(p40, function() -- Line: 246
                        -- upvalues: descendant (copy), createTween (ref), u46 (copy), TextureSpeed (copy)
                        if descendant.Parent then
                            createTween(descendant, u46, {
                                TextureSpeed = TextureSpeed
                            }):Play();
                        end;
                    end);
                end;
            end;
        end;
    end;
end;

function v1.Slow(p47: table, p48: any, p49: number?, p50: number?, p51: number?, p52: number?) -- Line: 257
    -- upvalues: createTween (copy)
    local l_ipairs = ipairs;
    local u53 = {};

    local function u55(p54) -- Line: 52
        -- upvalues: u53 (copy), u55 (copy)
        if typeof(p54) == "Instance" then
            u53[#u53 + 1] = p54;

            return;
        end;

        if typeof(p54) == "table" then
            for _, v in ipairs(p54) do
                u55(v);
            end;
        end;
    end;

    u55(p48);
    local v56 = p49 or 1;
    local v57 = p50 or 0.5;
    local u58 = p52 or 0.5;

    for _, v in l_ipairs(u53) do
        for _, descendant in ipairs(v:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                createTween(descendant, v56, {
                    TimeScale = v57
                }):Play();

                if p51 and p51 > 0 then
                    task.delay(p51, function() -- Line: 268
                        -- upvalues: descendant (copy), createTween (ref), u58 (copy)
                        if descendant.Parent then
                            createTween(descendant, u58, {
                                TimeScale = 1
                            }):Play();
                        end;
                    end);
                end;
            elseif descendant:IsA("Beam") then
                local TextureSpeed = descendant.TextureSpeed;
                createTween(descendant, v56, {
                    TextureSpeed = TextureSpeed * v57
                }):Play();

                if p51 and p51 > 0 then
                    task.delay(p51, function() -- Line: 279
                        -- upvalues: descendant (copy), createTween (ref), u58 (copy), TextureSpeed (copy)
                        if descendant.Parent then
                            createTween(descendant, u58, {
                                TextureSpeed = TextureSpeed
                            }):Play();
                        end;
                    end);
                end;
            end;
        end;
    end;
end;

function v1.Cleanup(p59, p60) -- Line: 290
    -- upvalues: u19 (copy), u32 (copy)
    local l_ipairs = ipairs;
    local u61 = {};

    local function u63(p62) -- Line: 52
        -- upvalues: u61 (copy), u63 (copy)
        if typeof(p62) == "Instance" then
            u61[#u61 + 1] = p62;

            return;
        end;

        if typeof(p62) == "table" then
            for _, v in ipairs(p62) do
                u63(v);
            end;
        end;
    end;

    u63(p60);

    for _, v in l_ipairs(u61) do
        for _, descendant in ipairs(v:GetDescendants()) do
            if u19[descendant] then
                task.cancel(u19[descendant]);
                u19[descendant] = nil;
            end;

            if u32[descendant] then
                u32[descendant]:Cancel();
                u32[descendant] = nil;
            end;
        end;
    end;
end;

return v1;