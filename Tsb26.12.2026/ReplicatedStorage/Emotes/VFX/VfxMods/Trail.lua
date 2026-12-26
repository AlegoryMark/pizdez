-- ModuleScript: Trail
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/Trail

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
game:GetService("Debris");
local v1 = {};
local u2 = {
    Speed = 60,
    Drag = 4,
    Spread = 15,
    LifeTime = 4,
    FadeTrail = true,
    StopThreshold = 0.5,
    TurbulenceStrength = 8,
    TurbulenceSpeed = 3,
    LinkTurbulenceToSpeed = true,
    SpinSpeed = 0,
    Gravity = Vector3.new(0, -8, 0)
};

local function ApplySpread(p3: vector, p4: number) -- Line: 29
    if p4 == 0 then
        return p3;
    end;

    local CFrame_lookAt_ret = CFrame.lookAt(Vector3.new(0, 0, 0), p3);
    local v5 = (math.random() - 0.5) * p4;
    local math_rad_ret = math.rad(v5);
    local v6 = (math.random() - 0.5) * p4;
    local math_rad_ret2 = math.rad(v6);

    return (CFrame_lookAt_ret * CFrame.Angles(math_rad_ret, math_rad_ret2, 0)).LookVector;
end;

function v1.Create(p7: vector, p8: vector?, p9: userdata?, p10: userdata?) -- Line: 37
    -- upvalues: u2 (copy), ApplySpread (copy), RunService (copy)
    local table_clone_ret = table.clone(u2);

    if p10 then
        for i, v in pairs(p10) do
            table_clone_ret[i] = v;
        end;
    end;

    local v11 = ApplySpread(p8 and p8.Unit or Vector3.new(0, 1, 0), table_clone_ret.Spread);
    local u12 = {};
    local u13;

    if p9 then
        u13 = p9:Clone();

        for _, descendant in pairs(u13:GetDescendants()) do
            if descendant:IsA("Trail") then
                table.insert(u12, descendant);
            end;
        end;
    else
        u13 = Instance.new("Part");
        u13.Size = Vector3.new(0.2, 0.2, 0.2);
        u13.Color = Color3.fromRGB(255, 150, 50);
        u13.Material = Enum.Material.Neon;
        u13.Shape = Enum.PartType.Ball;
        local Attachment = Instance.new("Attachment", u13);
        Attachment.Position = Vector3.new(0, u13.Size.Y / 2, 0);
        local Attachment2 = Instance.new("Attachment", u13);
        Attachment2.Position = Vector3.new(0, -u13.Size.Y / 2, 0);
        local Trail = Instance.new("Trail");
        Trail.Attachment0 = Attachment;
        Trail.Attachment1 = Attachment2;
        Trail.Lifetime = 0.4;
        Trail.LightEmission = 1;
        Trail.Color = ColorSequence.new(u13.Color);
        Trail.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1) });
        Trail.Parent = u13;
        table.insert(u12, Trail);
    end;

    u13.Anchored = true;
    u13.CanCollide = false;
    u13.CastShadow = false;
    game.Debris:AddItem(u13, table_clone_ret.LifeTime + 0.1);
    u13.CFrame = CFrame.new(p7);
    u13.Parent = workspace.Thrown;
    local u14 = p7;
    local u15 = v11 * table_clone_ret.Speed;
    local Speed = table_clone_ret.Speed;
    local u16 = math.random() * 10000;
    local u17 = math.random() * 10000;
    local u18 = math.random() * 10000;
    local u19 = math.random() * 10000;
    task.spawn(function() -- Line: 116
        -- upvalues: RunService (ref), table_clone_ret (copy), u13 (ref), u15 (ref), Speed (copy), u16 (copy), u17 (copy), u18 (copy), u14 (ref), u19 (copy), u12 (copy)
        local os_clock_ret = os.clock();
        local u20 = 0;
        local u21 = nil;
        u21 = RunService.Heartbeat:Connect(function(p22) -- Line: 121
            -- upvalues: u20 (ref), os_clock_ret (copy), table_clone_ret (ref), u21 (ref), u13 (ref), u15 (ref), Speed (ref), u16 (ref), u17 (ref), u18 (ref), u14 (ref), u19 (ref), u12 (ref)
            u20 = os.clock() - os_clock_ret;

            if u20 >= table_clone_ret.LifeTime then
                u21:Disconnect();
                u13:Destroy();

                return;
            end;

            u15 = u15 + table_clone_ret.Gravity * p22;
            u15 = u15 * math.clamp(1 - table_clone_ret.Drag * p22, 0, 1);

            if u15.Magnitude < table_clone_ret.StopThreshold then
                u15 = Vector3.new(0, 0, 0);
            end;

            local math_clamp_ret = math.clamp(u15.Magnitude / Speed, 0, 1);
            local TurbulenceStrength = table_clone_ret.TurbulenceStrength;

            if table_clone_ret.LinkTurbulenceToSpeed then
                TurbulenceStrength = TurbulenceStrength * math_clamp_ret;
            end;

            local v23 = u20 * table_clone_ret.TurbulenceSpeed;
            local math_noise_ret = math.noise(v23, u16);
            local math_noise_ret2 = math.noise(v23, u17);
            local v24 = Vector3.new(math_noise_ret, math_noise_ret2, math.noise(v23, u18)) * TurbulenceStrength * p22;
            u14 = u14 + u15 * p22 + v24;
            local SpinSpeed = table_clone_ret.SpinSpeed;

            if table_clone_ret.LinkTurbulenceToSpeed then
                SpinSpeed = SpinSpeed * math_clamp_ret;
            end;

            if SpinSpeed > 0.01 then
                local CFrame_Angles = CFrame.Angles;
                local v25 = math.noise(u20, u19) * SpinSpeed * 10;
                local math_rad_ret = math.rad(v25);
                local v26 = math.noise(u20, u19 + 10) * SpinSpeed * 10;
                local math_rad_ret2 = math.rad(v26);
                local v27 = math.noise(u20, u19 + 20) * SpinSpeed * 10;
                local v28 = CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v27)));
                u13.CFrame = CFrame.new(u14) * (u13.CFrame.Rotation * v28);
            else
                u13.CFrame = CFrame.new(u14) * u13.CFrame.Rotation;
            end;

            local v29 = table_clone_ret.LifeTime * 0.75;

            if v29 < u20 then
                local math_clamp_ret2 = math.clamp((u20 - v29) / (table_clone_ret.LifeTime - v29), 0, 1);

                if table_clone_ret.FadeTrail then
                    local NumberSequence_new_ret = NumberSequence.new({ NumberSequenceKeypoint.new(0, math_clamp_ret2), NumberSequenceKeypoint.new(1, 1) });

                    for _, v in ipairs(u12) do
                        v.Transparency = NumberSequence_new_ret;
                    end;
                end;
            end;
        end);
    end);
end;

return v1;