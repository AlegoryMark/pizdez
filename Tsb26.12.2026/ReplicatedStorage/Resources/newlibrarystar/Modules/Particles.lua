-- ModuleScript: Particles
-- Path: ReplicatedStorage/Resources/newlibrarystar/Modules/Particles

-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
local RunService = game:GetService("RunService");
local Debris = game:GetService("Debris");
local v9 = {
    enable = function(p1: userdata, p2: number) -- Line: 8, Name: enable
        if p1:IsA("ParticleEmitter") or (p1:IsA("Trail") or p1:IsA("Beam")) then
            p1.Enabled = true;
        end;

        for _, descendant in p1:GetDescendants() do
            if descendant:IsA("ParticleEmitter") or (descendant:IsA("Trail") or descendant:IsA("Beam")) then
                descendant.Enabled = true;
            end;
        end;
    end,

    disable = function(p3: userdata) -- Line: 15, Name: disable
        if p3:IsA("ParticleEmitter") or (p3:IsA("Trail") or p3:IsA("Beam")) then
            p3.Enabled = false;
        end;

        for _, descendant in p3:GetDescendants() do
            if descendant:IsA("ParticleEmitter") or (descendant:IsA("Trail") or descendant:IsA("Beam")) then
                descendant.Enabled = false;
            end;
        end;
    end,

    emit = function(p4: userdata) -- Line: 22, Name: emit
        for _, descendant in p4:GetDescendants() do
            if descendant:IsA("ParticleEmitter") then
                local Attribute = descendant:GetAttribute("EmitDelay");

                local function doEmit() -- Line: 26
                    -- upvalues: descendant (copy)
                    local Attribute2 = descendant:GetAttribute("EmitCount");

                    if typeof(Attribute2) == "number" then
                        descendant:Emit(Attribute2);
                    end;
                end;

                if typeof(Attribute) == "number" and Attribute > 0 then
                    task.delay(Attribute, doEmit);
                else
                    local Attribute2 = descendant:GetAttribute("EmitCount");

                    if typeof(Attribute2) == "number" then
                        descendant:Emit(Attribute2);
                    end;
                end;
            end;
        end;
    end,

    slowmo = function(p5: userdata, p6: userdata, p7: number) -- Line: 34, Name: slowmo
        -- upvalues: TweenService (copy)
        for _, descendant in p5:GetDescendants() do
            if descendant:IsA("ParticleEmitter") then
                descendant:SetAttribute("TimeScale", descendant.TimeScale);
                TweenService:Create(descendant, p6, {
                    TimeScale = p7
                }):Play();
            end;
        end;
    end,

    resetTimeScale = function(p8: userdata) -- Line: 43, Name: resetTimeScale
        for _, descendant in p8:GetDescendants() do
            if descendant:IsA("ParticleEmitter") then
                descendant.TimeScale = descendant:GetAttribute("TimeScale") or 1;
            end;
        end;
    end,

    bezierCharge = {}
};

local function getBezierCFrame(p10: number, p11, p12, p13, p14) -- Line: 51
    local v15 = 1 - p10;
    local v16 = v15 * v15;
    local v17 = p10 * p10;
    local v18 = p11.Position * (v16 * v15) + p12.Position * (v16 * 3 * p10) + p13.Position * (v15 * 3 * v17) + p14.Position * (v17 * p10);
    local v19 = (p12.Position - p11.Position) * (v16 * 3) + (p13.Position - p12.Position) * (v15 * 6 * p10) + (p14.Position - p13.Position) * (v17 * 3);

    if v19.Magnitude < 0.001 then
        local v20 = p14.Position - p11.Position;
        v19 = v20.Magnitude < 0.001 and Vector3.new(0, 0, -1) or v20;
    end;

    return CFrame.lookAt(v18, v18 + v19);
end;

function v9.bezierCharge.emit(u21, p22: table) -- Line: 62
    -- upvalues: TweenService (copy), RunService (copy), getBezierCFrame (copy), Debris (copy)
    local v23 = p22 or {};

    if typeof(u21) ~= "CFrame" then
        warn("bezierCharge.emit: targetCFrame must be a CFrame");

        return;
    end;

    local ParticleTemplate = v23.ParticleTemplate;

    if not (ParticleTemplate and ParticleTemplate:IsA("BasePart")) then
        warn("bezierCharge.emit: ParticleTemplate BasePart is required");

        return;
    end;

    local v24 = v23.Count or 30;
    local u25 = v23.Parent or (workspace:FindFirstChild("Thrown") or workspace);
    local u26 = v23.SpawnRadius or 20;
    local u27 = v23.MinDuration or 0.8;
    local u28 = v23.MaxDuration or 1.5;
    local u29 = v23.Lifetime or 2;
    local u30 = v23.ControlPointHeight or 15;
    local math_abs_ret = math.abs(v23.RandomControlOffset or 8);
    local u31 = v23.EasingStyle or Enum.EasingStyle.Quart;
    local u32 = v23.EasingDirection or Enum.EasingDirection.Out;
    local u33 = v23.SpawnDelay or 0.05;
    local ColorSequence = v23.ColorSequence;
    local TransparencySequence = v23.TransparencySequence;
    local u34 = v23.SwirlStrength or 0;

    for i = 1, v24 do
        task.spawn(function() -- Line: 81
            -- upvalues: u33 (copy), i (copy), ParticleTemplate (copy), u25 (copy), u26 (copy), u21 (copy), math_abs_ret (copy), u30 (copy), u34 (copy), TweenService (ref), u27 (copy), u28 (copy), u31 (copy), u32 (copy), RunService (ref), getBezierCFrame (ref), ColorSequence (copy), TransparencySequence (copy), Debris (ref), u29 (copy)
            if u33 > 0 then
                task.wait(i * u33);
            end;

            local u35 = ParticleTemplate:Clone();
            u35.Anchored = false;
            u35.CanCollide = false;
            u35.CanTouch = false;
            u35.Massless = true;
            u35.Parent = u25;
            local v36 = math.random() * 2 - 1;
            local v37 = math.random() * 2 - 1;
            local v38 = math.random() * 2 - 1;
            local v39 = Vector3.new(v36, v37, v38).Unit * math.random(0, u26);
            local CFrame_new_ret = CFrame.new(u21.Position + v39);
            u35.CFrame = CFrame_new_ret;
            local u40 = u21;
            local v41 = CFrame_new_ret:Lerp(u40, 0.5);
            local v42 = math.random() * 2 - 1;
            local v43 = math.random() * 2 - 1;
            local v44 = math.random() * 2 - 1;
            local v45 = Vector3.new(v42, v43, v44).Unit * (math.random() * math_abs_ret);
            local v46 = math.random() * 2 - 1;
            local v47 = math.random() * 2 - 1;
            local v48 = math.random() * 2 - 1;
            local v49 = Vector3.new(v46, v47, v48).Unit * (math.random() * math_abs_ret);
            local Unit = (u40.Position - CFrame_new_ret.Position).Unit;
            local v50 = Unit:Cross(Vector3.new(0, 1, 0));

            if v50.Magnitude < 0.001 then
                v50 = Unit:Cross(Vector3.new(0, 0, -1));
            end;

            local Unit2 = v50.Unit;
            local CFrame_new_ret2 = CFrame.new(CFrame_new_ret.Position:Lerp(v41.Position, 0.3) + Vector3.new(0, u30, 0) + v45 + Unit2 * ((math.random() * 2 - 1) * u34));
            local CFrame_new_ret3 = CFrame.new(v41.Position:Lerp(u40.Position, 0.7) + Vector3.new(0, u30, 0) + v49 + Unit2 * ((math.random() * 2 - 1) * u34));
            local NumberValue = Instance.new("NumberValue");
            NumberValue.Value = 0;
            local u51 = TweenService:Create(NumberValue, TweenInfo.new(math.random(u27 * 100, u28 * 100) / 100, u31, u32), {
                Value = 1
            });
            local u52 = nil;
            u52 = RunService.Heartbeat:Connect(function() -- Line: 98
                -- upvalues: u35 (copy), u51 (copy), getBezierCFrame (ref), NumberValue (copy), CFrame_new_ret (copy), CFrame_new_ret2 (copy), CFrame_new_ret3 (copy), u40 (copy), u52 (ref)
                if u35.Parent and u51.PlaybackState == Enum.PlaybackState.Playing then
                    u35.CFrame = getBezierCFrame(NumberValue.Value, CFrame_new_ret, CFrame_new_ret2, CFrame_new_ret3, u40);

                    return;
                end;

                if u52 then
                    u52:Disconnect();
                    u52 = nil;
                end;
            end);
            local v53 = ColorSequence and u35:FindFirstChildOfClass("Trail");

            if v53 then
                v53.Color = ColorSequence;
            end;

            local v54 = TransparencySequence and u35:FindFirstChildOfClass("Trail");

            if v54 then
                v54.Transparency = TransparencySequence;
            end;

            u51:Play();
            u51.Completed:Connect(function() -- Line: 105
                -- upvalues: u52 (ref), NumberValue (copy)
                if u52 then
                    u52:Disconnect();
                end;

                NumberValue:Destroy();
            end);
            Debris:AddItem(u35, u29);
        end);
        local _ = i;
    end;
end;

return v9;