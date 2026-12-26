-- ModuleScript: Specials
-- Path: ReplicatedStorage/Resources/Shinji/Helpers/Vermillion/Particles/Specials

-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
local ParticleUtils = require(script.Parent:WaitForChild("ParticleUtils"));
local v1 = {};
local u2 = {};

function v1.CancelTween(p3: userdata) -- Line: 9
    -- upvalues: u2 (copy)
    local v4 = u2[p3];

    if v4 ~= nil then
        v4:Cancel();
        u2[p3] = nil;
    end;
end;

local function CreateTween(u5: userdata, p6: number, p7: table) -- Line: 24
    -- upvalues: u2 (copy), TweenService (copy)
    local v8 = u2[u5];

    if v8 ~= nil then
        v8:Cancel();
        u2[u5] = nil;
    end;

    local u9 = TweenService:Create(u5, TweenInfo.new(p6, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), p7);
    u2[u5] = u9;
    u9.Completed:Once(function() -- Line: 32
        -- upvalues: u2 (ref), u5 (copy), u9 (copy)
        if u2[u5] == u9 then
            u2[u5] = nil;
        end;
    end);

    return u9;
end;

local function MakeHandle(u10: table, u11: table) -- Line: 40
    -- upvalues: u2 (copy)
    local u12 = false;

    return {
        Destroy = function(p13) -- Line: 43, Name: Destroy
            -- upvalues: u12 (ref), u11 (copy), u10 (copy), u2 (ref)
            if u12 then
                return;
            end;

            u12 = true;

            for _, v in u11 do
                pcall(task.cancel, v);
            end;

            table.clear(u11);

            for _, v in u10 do
                local v14 = u2[v];

                if v14 ~= nil then
                    v14:Cancel();
                    u2[v] = nil;
                end;
            end;

            table.clear(u10);
        end,

        IsAlive = function(p15) -- Line: 55, Name: IsAlive
            -- upvalues: u12 (ref)
            return not u12;
        end
    };
end;

function v1.Freeze(p16: any, p17: number?, p18: number?, p19: number?) -- Line: 61
    -- upvalues: ParticleUtils (copy), CreateTween (copy), MakeHandle (copy)
    local v20 = ParticleUtils.ClampNonNeg(p17);
    local v21 = ParticleUtils.ClampNonNeg(p19);
    local u22 = ParticleUtils.ClampNonNeg(p18);
    local u23 = v20 <= 0 and 1 or v20;
    local u24 = v21 <= 0 and 0.5 or v21;
    local u25 = {};
    local u26 = {};

    for _, v in ParticleUtils.FlattenInstances(p16) do
        local function Handle(u27: userdata) -- Line: 72
            -- upvalues: u25 (copy), CreateTween (ref), u23 (ref), u22 (copy), u26 (copy), u24 (ref)
            if u27:IsA("ParticleEmitter") then
                table.insert(u25, u27);
                CreateTween(u27, u23, {
                    TimeScale = 0
                }):Play();

                if u22 > 0 then
                    table.insert(u26, task.delay(u22, function() -- Line: 77
                        -- upvalues: u27 (copy), CreateTween (ref), u24 (ref)
                        if u27.Parent ~= nil then
                            CreateTween(u27, u24, {
                                TimeScale = 1
                            }):Play();
                        end;
                    end));
                end;
            elseif u27:IsA("Beam") then
                local TextureSpeed = u27.TextureSpeed;
                table.insert(u25, u27);
                CreateTween(u27, u23, {
                    TextureSpeed = 0
                }):Play();

                if u22 > 0 then
                    table.insert(u26, task.delay(u22, function() -- Line: 89
                        -- upvalues: u27 (copy), CreateTween (ref), u24 (ref), TextureSpeed (copy)
                        if u27.Parent ~= nil then
                            CreateTween(u27, u24, {
                                TextureSpeed = TextureSpeed
                            }):Play();
                        end;
                    end));
                end;
            end;
        end;

        Handle(v);

        for _, descendant in v:GetDescendants() do
            Handle(descendant);
        end;
    end;

    return MakeHandle(u25, u26);
end;

function v1.Slow(p28: any, p29: number?, p30: number?, p31: number?, p32: number?) -- Line: 104
    -- upvalues: ParticleUtils (copy), CreateTween (copy), MakeHandle (copy)
    local v33 = ParticleUtils.ClampNonNeg(p29);
    local v34 = ParticleUtils.ClampNonNeg(p32);
    local u35 = ParticleUtils.ClampNonNeg(p31);
    local u36 = ParticleUtils.ClampPositive(p30, 0, 10);
    local u37 = v33 <= 0 and 1 or v33;
    local u38 = v34 <= 0 and 0.5 or v34;
    local u39 = {};
    local u40 = {};

    for _, v in ParticleUtils.FlattenInstances(p28) do
        local function v42(u41: userdata) -- Line: 116
            -- upvalues: u39 (copy), CreateTween (ref), u37 (ref), u36 (copy), u35 (copy), u40 (copy), u38 (ref)
            if u41:IsA("ParticleEmitter") then
                table.insert(u39, u41);
                CreateTween(u41, u37, {
                    TimeScale = u36
                }):Play();

                if u35 > 0 then
                    table.insert(u40, task.delay(u35, function() -- Line: 121
                        -- upvalues: u41 (copy), CreateTween (ref), u38 (ref)
                        if u41.Parent ~= nil then
                            CreateTween(u41, u38, {
                                TimeScale = 1
                            }):Play();
                        end;
                    end));
                end;
            elseif u41:IsA("Beam") then
                local TextureSpeed = u41.TextureSpeed;
                table.insert(u39, u41);
                CreateTween(u41, u37, {
                    TextureSpeed = TextureSpeed * u36
                }):Play();

                if u35 > 0 then
                    table.insert(u40, task.delay(u35, function() -- Line: 133
                        -- upvalues: u41 (copy), CreateTween (ref), u38 (ref), TextureSpeed (copy)
                        if u41.Parent ~= nil then
                            CreateTween(u41, u38, {
                                TextureSpeed = TextureSpeed
                            }):Play();
                        end;
                    end));
                end;
            end;
        end;

        v42(v);

        for _, descendant in v:GetDescendants() do
            v42(descendant);
        end;
    end;

    return MakeHandle(u39, u40);
end;

function v1.Cleanup(p43) -- Line: 148
    -- upvalues: ParticleUtils (copy), u2 (copy)
    for _, v in ParticleUtils.FlattenInstances(p43) do
        local function _(p44: userdata) -- Line: 150
            -- upvalues: u2 (ref)
            if p44:IsA("ParticleEmitter") or (p44:IsA("Beam") or p44:IsA("Trail")) then
                local v45 = u2[p44];

                if v45 ~= nil then
                    v45:Cancel();
                    u2[p44] = nil;
                end;
            end;
        end;

        if v:IsA("ParticleEmitter") or (v:IsA("Beam") or v:IsA("Trail")) then
            local v46 = u2[v];

            if v46 ~= nil then
                v46:Cancel();
                u2[v] = nil;
            end;
        end;

        for _, descendant in v:GetDescendants() do
            if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
                local v47 = u2[descendant];

                if v47 ~= nil then
                    v47:Cancel();
                    u2[descendant] = nil;
                end;
            end;
        end;
    end;
end;

return v1;