-- ModuleScript: ShotgunAdditions
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/ShotgunAdditions

-- Decompiled with Potassium's decompiler.

game:GetService("ReplicatedStorage");
game:GetService("TweenService");
local Debris = game:GetService("Debris");
game:GetService("RunService");
require(game.ReplicatedStorage.library);
local FrameMarker = require(game.ReplicatedStorage.Resources.FrameMarker);
local Libraryyyy2 = require(game.ReplicatedStorage.Resources.Libraryyyy2);

return function(u1, u2) -- Line: 13, Name: ShotGun
    -- upvalues: Debris (copy), Libraryyyy2 (copy), FrameMarker (copy)
    local PrimaryPart = u1.PrimaryPart;
    local u3 = nil;
    local u4;

    if u2 then
        u4 = nil;
    else
        for _, v in pairs(u1.Humanoid:GetPlayingAnimationTracks()) do
            if v.Animation.AnimationId == "rbxassetid://113371045983638" then
                u3 = v;
                break;
            end;
        end;

        local u5 = false;

        u4 = function() -- Line: 29
            -- upvalues: u5 (ref), u3 (ref)
            if not u5 and (u3 and (not u3 or u3.IsPlaying)) then
                return false;
            end;

            u5 = true;

            return true;
        end;

        if u4() then
            return;
        end;
    end;

    local u6 = script.ShotGunFX:Clone();
    u6.Parent = workspace.Thrown;
    u6:PivotTo(PrimaryPart.CFrame * CFrame.new(0, 0, 0) * CFrame.Angles(0, 0, 0));
    Debris:AddItem(u6, 10);
    local Shotgun = PrimaryPart.Parent.Shotgun;
    local v7 = script.Smoke:Clone();
    v7.Parent = Shotgun.Handle;
    game.Debris:AddItem(v7, 10);
    local u8 = nil;
    u8 = u1.ChildAdded:Connect(function(p9) -- Line: 55
        -- upvalues: u8 (ref), Shotgun (ref)
        if p9.Name == "RecentDropShotgun" then
            u8:Disconnect();
            u8 = nil;
            Shotgun = p9.Value;

            for _, child in pairs(Shotgun.Handle:GetChildren()) do
                if child.Name == "Enabled" then
                    child:Destroy();
                end;
            end;

            local Destruction = require(game.ReplicatedStorage.Destruction);

            if Destruction.RideOf and Destruction.RideOf(Shotgun.Handle) then
                for _, descendant in Shotgun:GetDescendants() do
                    if descendant:IsA("ParticleEmitter") then
                        descendant.LockedToPart = true;
                    end;
                end;
            end;
        end;
    end);
    task.delay(3, function() -- Line: 76
        -- upvalues: u8 (ref)
        if u8 then
            u8:Disconnect();
            u8 = nil;
        end;
    end);

    local function fx() -- Line: 83
        -- upvalues: u2 (copy), Libraryyyy2 (ref), PrimaryPart (copy), u1 (copy), u4 (ref), Shotgun (ref), u6 (copy)
        if not u2 then
            Libraryyyy2.MeshEmit:GroupEmit(script.Meshes.Dash, PrimaryPart);
        end;

        local u10 = nil;
        u10 = u1.ChildAdded:Connect(function(p11) -- Line: 90
            -- upvalues: u10 (ref), u2 (ref), u4 (ref), Libraryyyy2 (ref), Shotgun (ref), u6 (ref), PrimaryPart (ref)
            if p11.Name == "ShotgunFire" then
                u10:Disconnect();
                u10 = nil;

                if not u2 and u4() then
                    return;
                end;

                Libraryyyy2.Particles:Disable(Shotgun);
                u6.Shoot:PivotTo(PrimaryPart.CFrame * CFrame.new(0, 0, 16));
                Libraryyyy2.Particles:Emit(u6.Shoot);
                Libraryyyy2.MeshEmit:GroupEmit(script.Meshes.Shoot, PrimaryPart);
                Libraryyyy2.Lighting.PointLight({
                    Duration = 0.1,
                    EndRange = 18,
                    InitialRange = 15,
                    InitialBrightness = 5,
                    Parent = u6.Shoot.Shoot.Impact,
                    Color = Color3.fromRGB(255, 119, 41)
                });
                Libraryyyy2.Particles:Enable(Shotgun.Handle.Smoke);
                task.delay(0.2, function() -- Line: 120
                    -- upvalues: u6 (ref), PrimaryPart (ref), Libraryyyy2 (ref), Shotgun (ref)
                    u6.Land:PivotTo(PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 5));
                    Libraryyyy2.Particles:Emit(u6.Land);
                    Libraryyyy2.Particles:Emit(Shotgun);
                    Libraryyyy2.MeshEmit:GroupEmit(script.Meshes.Land, PrimaryPart);
                end);
                task.wait(1);

                for _, descendant in pairs(Shotgun:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        descendant.Enabled = false;
                    end;
                end;
            end;
        end);
    end;

    if not u2 then
        return FrameMarker.new({
            Framerate = 60
        }):Chain({
            [14] = function() -- Line: 146
                -- upvalues: u4 (ref), u2 (copy), Libraryyyy2 (ref), PrimaryPart (copy), u1 (copy), Shotgun (ref), u6 (copy), u8 (ref)
                if u4() then
                    return;
                end;

                if not u2 then
                    Libraryyyy2.MeshEmit:GroupEmit(script.Meshes.Dash, PrimaryPart);
                end;

                local u12 = nil;
                u12 = u1.ChildAdded:Connect(function(p13) -- Line: 90
                    -- upvalues: u12 (ref), u2 (ref), u4 (ref), Libraryyyy2 (ref), Shotgun (ref), u6 (ref), PrimaryPart (ref)
                    if p13.Name == "ShotgunFire" then
                        u12:Disconnect();
                        u12 = nil;

                        if not u2 and u4() then
                            return;
                        end;

                        Libraryyyy2.Particles:Disable(Shotgun);
                        u6.Shoot:PivotTo(PrimaryPart.CFrame * CFrame.new(0, 0, 16));
                        Libraryyyy2.Particles:Emit(u6.Shoot);
                        Libraryyyy2.MeshEmit:GroupEmit(script.Meshes.Shoot, PrimaryPart);
                        Libraryyyy2.Lighting.PointLight({
                            Duration = 0.1,
                            EndRange = 18,
                            InitialRange = 15,
                            InitialBrightness = 5,
                            Parent = u6.Shoot.Shoot.Impact,
                            Color = Color3.fromRGB(255, 119, 41)
                        });
                        Libraryyyy2.Particles:Enable(Shotgun.Handle.Smoke);
                        task.delay(0.2, function() -- Line: 120
                            -- upvalues: u6 (ref), PrimaryPart (ref), Libraryyyy2 (ref), Shotgun (ref)
                            u6.Land:PivotTo(PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 5));
                            Libraryyyy2.Particles:Emit(u6.Land);
                            Libraryyyy2.Particles:Emit(Shotgun);
                            Libraryyyy2.MeshEmit:GroupEmit(script.Meshes.Land, PrimaryPart);
                        end);
                        task.wait(1);

                        for _, descendant in pairs(Shotgun:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                descendant.Enabled = false;
                            end;
                        end;
                    end;
                end);
                task.delay(3, function() -- Line: 154
                    -- upvalues: u8 (ref)
                    if u8 then
                        u8:Disconnect();
                        u8 = nil;
                    end;
                end);
            end,

            [52] = function() -- Line: 162
            end
        });
    end;

    if not u2 then
        Libraryyyy2.MeshEmit:GroupEmit(script.Meshes.Dash, PrimaryPart);
    end;

    local u14 = nil;
    u14 = u1.ChildAdded:Connect(function(p15) -- Line: 90
        -- upvalues: u14 (ref), u2 (copy), u4 (ref), Libraryyyy2 (ref), Shotgun (ref), u6 (copy), PrimaryPart (copy)
        if p15.Name == "ShotgunFire" then
            u14:Disconnect();
            u14 = nil;

            if not u2 and u4() then
                return;
            end;

            Libraryyyy2.Particles:Disable(Shotgun);
            u6.Shoot:PivotTo(PrimaryPart.CFrame * CFrame.new(0, 0, 16));
            Libraryyyy2.Particles:Emit(u6.Shoot);
            Libraryyyy2.MeshEmit:GroupEmit(script.Meshes.Shoot, PrimaryPart);
            Libraryyyy2.Lighting.PointLight({
                Duration = 0.1,
                EndRange = 18,
                InitialRange = 15,
                InitialBrightness = 5,
                Parent = u6.Shoot.Shoot.Impact,
                Color = Color3.fromRGB(255, 119, 41)
            });
            Libraryyyy2.Particles:Enable(Shotgun.Handle.Smoke);
            task.delay(0.2, function() -- Line: 120
                -- upvalues: u6 (ref), PrimaryPart (ref), Libraryyyy2 (ref), Shotgun (ref)
                u6.Land:PivotTo(PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 5));
                Libraryyyy2.Particles:Emit(u6.Land);
                Libraryyyy2.Particles:Emit(Shotgun);
                Libraryyyy2.MeshEmit:GroupEmit(script.Meshes.Land, PrimaryPart);
            end);
            task.wait(1);

            for _, descendant in pairs(Shotgun:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    descendant.Enabled = false;
                end;
            end;
        end;
    end);
end;