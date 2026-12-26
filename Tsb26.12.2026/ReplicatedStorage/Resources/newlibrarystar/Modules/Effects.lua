-- ModuleScript: Effects
-- Path: ReplicatedStorage/Resources/newlibrarystar/Modules/Effects

-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
local RunService = game:GetService("RunService");
local Debris = game:GetService("Debris");

return {
    distortion = function(p1: table) -- Line: 8, Name: distortion
        -- upvalues: TweenService (copy), Debris (copy)
        local MeshInstance = p1.MeshInstance;

        if not MeshInstance then
            MeshInstance = script:FindFirstChild("DistortionMesh");

            if not (MeshInstance and MeshInstance:IsA("BasePart")) then
                warn("effects.distortion: provide MeshInstance or add \'DistortionMesh\' under Modules/Effects");

                return;
            end;
        end;

        local v2 = MeshInstance:Clone();
        v2.CFrame = p1.Position;
        v2.Parent = workspace:FindFirstChild("Thrown") or workspace;
        v2.Transparency = p1.StartDistortion;
        v2.Size = Vector3.new(p1.StartRadius, p1.StartRadius, p1.StartRadius);
        TweenService:Create(v2, TweenInfo.new(p1.Duration, p1.EasingStyle, p1.EasingDirection), {
            Size = Vector3.new(p1.EndRadius, p1.EndRadius, p1.EndRadius),
            Transparency = p1.EndDistortion
        }):Play();
        Debris:AddItem(v2, p1.Duration);
    end,

    tweenBeamRig = function(p3: userdata, u4: table, p5) -- Line: 37, Name: tweenBeamRig
        -- upvalues: TweenService (copy), RunService (copy), Debris (copy)
        local u6 = p3:Clone();
        u6.Parent = workspace:FindFirstChild("Thrown") or workspace;
        local v7 = p5 or (u6.CFrame or CFrame.new());

        for _, descendant in u6:GetDescendants() do
            if descendant:IsA("Beam") then
                descendant.Enabled = true;
                local u8 = {
                    Width0 = descendant.Width0,
                    Width1 = descendant.Width1,
                    TextureSpeed = descendant.TextureSpeed,
                    Brightness = descendant.Brightness,
                    LightEmission = descendant.LightEmission
                };
                local v9 = TweenService:Create(descendant, TweenInfo.new(u4.Duration, Enum.EasingStyle[u4.Easing], Enum.EasingDirection[u4.EasingDirection]), u4.Properties or {});
                v9:Play();
                v9.Completed:Once(function() -- Line: 57
                    -- upvalues: descendant (copy), u8 (copy)
                    descendant.Enabled = false;

                    for i, v in u8 do
                        descendant[i] = v;
                    end;
                end);
            end;
        end;

        TweenService:Create(u6, TweenInfo.new(u4.Duration, Enum.EasingStyle[u4.Easing], Enum.EasingDirection[u4.EasingDirection]), {
            Position = (v7 * (u4.Offset or CFrame.new())).Position
        }):Play();
        local u10 = 0;
        local u11 = nil;
        u11 = RunService.Heartbeat:Connect(function(p12) -- Line: 74
            -- upvalues: u6 (copy), u4 (copy), u10 (ref), u11 (ref)
            if u6.CFrame then
                local v13 = u6;
                v13.CFrame = v13.CFrame * CFrame.Angles(0, 0, (math.rad(u4.RotationSpeed or 0)));
            end;

            u10 = u10 + p12;

            if u10 > (u4.CleanAfter or 5) and u11 then
                u11:Disconnect();
            end;
        end);
        Debris:AddItem(u6, u4.CleanAfter or 5);

        return u6;
    end,

    tweenBeams = function(p14: userdata, p15: userdata, p16: table) -- Line: 87, Name: tweenBeams
        -- upvalues: TweenService (copy)
        for _, descendant in p14:GetDescendants() do
            if descendant:IsA("Beam") then
                descendant.Enabled = true;
                TweenService:Create(descendant, p15, p16):Play();
            end;
        end;
    end
};