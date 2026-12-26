-- ModuleScript: Broccoli
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Broccoli

-- Decompiled with Potassium's decompiler.

local u1 = setmetatable({}, {
    __mode = "k"
});

return function(p2) -- Line: 3
    -- upvalues: u1 (copy)
    local script = p2.script;
    local RunService = game:GetService("RunService");
    local SoundService = game:GetService("SoundService");
    local Debris = game:GetService("Debris");
    local u3 = CFrame.new(-0.0205, -1.0441, 0.1015) * CFrame.Angles(3.141592653589793, 0, 0);

    local function landing(p4) -- Line: 22
        local _, v5 = p4.CFrame:ToOrientation();
        local v6 = CFrame.new(p4.Position) * CFrame.Angles(0, v5, 0) * CFrame.new(Vector3.new(9.541, 0, 21.256));
        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
        RaycastParams_new_ret.FilterDescendantsInstances = { workspace.Map, workspace.Built };
        RaycastParams_new_ret.RespectCanCollide = true;
        local v7 = workspace:Raycast(v6.Position + Vector3.new(0, 8, 0), Vector3.new(-0, -38, -0), RaycastParams_new_ret);

        return v6 + Vector3.new(0, (v7 and v7.Position.Y or p4.Position.Y - 3) - v6.Y, 0);
    end;

    local function prepare(p8) -- Line: 35
        -- upvalues: script (copy), u1 (ref), SoundService (copy)
        local v9 = script.RealAssets.Broccoli.Explosion:Clone();
        v9.Name = "BroccoliExplosion";

        if u1[p8] then
            u1[p8]:Destroy();
        end;

        u1[p8] = v9;

        for _, descendant in v9:GetDescendants() do
            if descendant:IsA("ParticleEmitter") then
                local Lifetime = descendant.Lifetime;

                if Lifetime.Max > 2.5 then
                    descendant.Lifetime = NumberRange.new(math.min(Lifetime.Min, 2.5), 2.5);
                end;

                local Attribute = descendant:GetAttribute("EmitCount");

                if type(Attribute) == "number" then
                    local math_round_ret = math.round(Attribute * 0.5);
                    descendant:SetAttribute("EmitCount", (math.max(1, math_round_ret)));
                end;
            end;
        end;

        local Sound = Instance.new("Sound");
        Sound.SoundId = "rbxassetid://" .. 115276345532477;
        Sound.Volume = 1;
        Sound.RollOffMode = Enum.RollOffMode.InverseTapered;
        Sound.RollOffMinDistance = 25;
        Sound.RollOffMaxDistance = 85;
        Sound.SoundGroup = SoundService:FindFirstChild("Sounds");
        Sound.Parent = v9.explosion;
        v9.Parent = workspace.Thrown;

        return v9, Sound;
    end;

    local function throw(p10, p11, u12, u13) -- Line: 65
        -- upvalues: landing (copy), Debris (copy), script (copy), u3 (copy), RunService (copy)
        local u14 = landing(p11);

        for _, descendant in u12:GetDescendants() do
            if descendant:IsA("BasePart") then
                descendant.CFrame = u14 * descendant.CFrame;
            end;
        end;

        Debris:AddItem(u12, 3.5);
        local Plate = p10:FindFirstChild("Plate");
        local u15 = script.RealAssets.Broccoli.Plate:Clone();
        local v16 = p10:FindFirstChild("Right Arm") or p11;
        local u17 = Plate and Plate:GetPivot() or v16.CFrame * u3;

        if Plate then
            for _, child in Plate:GetChildren() do
                if child:IsA("BasePart") then
                    child.Transparency = 1;
                end;
            end;
        end;

        u15.PrimaryPart.Anchored = true;
        u15:PivotTo(u17);
        u15.Parent = workspace.Thrown;
        Debris:AddItem(u15, 1.5);
        local os_clock_ret = os.clock();
        local u18 = false;
        local u19 = nil;
        u19 = RunService.PreRender:Connect(function() -- Line: 92
            -- upvalues: os_clock_ret (copy), u18 (ref), u13 (copy), u12 (copy), u19 (ref), u15 (copy), u17 (copy), u14 (copy)
            local v20 = os.clock() - os_clock_ret;
            local v21 = v20 / 0.5;
            local v22 = v20 - 0.21000000000000002;

            if not (u18 or (v22 < 0 or not u13.IsLoaded and v21 < 1)) then
                u18 = true;
                u13.TimePosition = v22;
                u13:Play();
            end;

            if not u12.Parent then
                u19:Disconnect();
                u15:Destroy();

                return;
            end;

            if v21 < 1 then
                local v23 = u17.Position:Lerp(u14.Position, v21) + Vector3.new(0, 24 * v21 * (1 - v21), 0);
                u15:PivotTo(CFrame.new(v23) * CFrame.fromAxisAngle(u14.RightVector, 9.42477796076938 * v21) * u17.Rotation);

                return;
            end;

            u19:Disconnect();
            u15:Destroy();

            if shared.vfx and shared.vfx.emit then
                pcall(shared.vfx.emit, u12);
            end;
        end);
    end;

    return {
        CanRotate = true,

        StartupFunction = function(p24) -- Line: 121, Name: StartupFunction
            -- upvalues: prepare (copy), throw (copy), RunService (copy)
            local Char = p24.Char;
            local Bind = p24.Bind;
            local RealAnim = p24.RealAnim;
            local u25;

            if Char then
                u25 = Char:FindFirstChild("HumanoidRootPart");
            else
                u25 = Char;
            end;

            if not (u25 and (Bind and (RealAnim and Bind:IsDescendantOf(game)))) then
                return;
            end;

            local u26, u27 = prepare(Char);
            local u28 = nil;
            local u29 = nil;
            local u30 = false;

            local function stop() -- Line: 130
                -- upvalues: u28 (ref), u29 (ref)
                u28:Disconnect();
                u29:Disconnect();
            end;

            local function release() -- Line: 134
                -- upvalues: u30 (ref), u29 (ref), u28 (ref), throw (ref), Char (copy), u25 (copy), u26 (copy), u27 (copy)
                if u30 or not u29.Connected then
                    return;
                end;

                u30 = true;
                u28:Disconnect();
                throw(Char, u25, u26, u27);
            end;

            u28 = RealAnim:GetMarkerReachedSignal("Thrown"):Connect(release);
            u29 = RunService.PreRender:Connect(function() -- Line: 143
                -- upvalues: u26 (copy), u28 (ref), u29 (ref), Bind (copy), u30 (ref), RealAnim (copy), throw (ref), Char (copy), u25 (copy), u27 (copy)
                if not u26.Parent then
                    u28:Disconnect();
                    u29:Disconnect();

                    return;
                end;

                if Bind:IsDescendantOf(game) and (u30 or RealAnim.IsPlaying) then
                    if not (u30 or (RealAnim.TimePosition < 0.4666666666666667 or u30)) then
                        if not u29.Connected then
                            return;
                        end;

                        u30 = true;
                        u28:Disconnect();
                        throw(Char, u25, u26, u27);
                    end;

                    return;
                end;

                u28:Disconnect();
                u29:Disconnect();
                u26:Destroy();
            end);
        end
    };
end;