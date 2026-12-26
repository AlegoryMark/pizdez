-- ModuleScript: MonsterWallReal
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/MonsterWallReal

-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local TweenService = game:GetService("TweenService");
local FrameMarker = require(ReplicatedStorage.Resources.FrameMarker);
local libraryNew = require(game.ReplicatedStorage.Emotes.VFX.VfxMods.libraryNew);
local PlayAttachment = libraryNew.PlayAttachment;
local Able = libraryNew.Able;
local EFP = libraryNew.EFP;

return function(p1) -- Line: 14, Name: WallCombo
    -- upvalues: EFP (copy), FrameMarker (copy), PlayAttachment (copy), TweenService (copy), Able (copy)
    local Char = p1.Char;
    local Victim = p1.Victim;
    local u2 = script.Fx:Clone();
    game.Debris:AddItem(u2, 10);
    task.spawn(function() -- Line: 20
        -- upvalues: u2 (ref), Char (copy)
        local v3 = tick();

        while tick() - v3 < 1 do
            if u2.Parent then
                u2:PivotTo(Char:GetPivot() * u2:GetAttribute("Offset"):Inverse());
            end;

            task.wait(0.01);
        end;
    end);
    u2.Parent = EFP;
    u2 = u2.Fx;
    local u4 = {};
    local u5 = nil;

    for _, child in pairs(script.Beams:GetChildren()) do
        if child.Name == "Beam" then
            local LeftGripAttachment = Char:FindFirstChild("Left Arm"):FindFirstChild("LeftGripAttachment");
            local RightGripAttachment = Victim:FindFirstChild("Right Arm"):FindFirstChild("RightGripAttachment");

            if LeftGripAttachment and RightGripAttachment then
                local v6 = child:Clone();
                game.Debris:AddItem(v6, 6);
                table.insert(u4, v6);
                v6.Attachment0 = LeftGripAttachment;
                v6.Attachment1 = RightGripAttachment;
                v6.Parent = Char;
            end;
        else
            local RightGripAttachment = Char:FindFirstChild("Right Arm"):FindFirstChild("RightGripAttachment");
            local LeftGripAttachment = Victim:FindFirstChild("Left Arm"):FindFirstChild("LeftGripAttachment");

            if LeftGripAttachment and RightGripAttachment then
                local v7 = child:Clone();
                game.Debris:AddItem(v7, 6);
                table.insert(u4, v7);
                v7.Attachment0 = RightGripAttachment;
                v7.Attachment1 = LeftGripAttachment;
                v7.Parent = Char;
            end;
        end;
    end;

    local function setBeamEnable(p8) -- Line: 63
        -- upvalues: u4 (copy)
        for _, v in u4 do
            if v:IsA("Beam") then
                v.Enabled = p8;
            end;
        end;
    end;

    setBeamEnable(false);
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
    RaycastParams_new_ret.FilterDescendantsInstances = { game.Workspace.Map, game.Workspace.Built };

    return FrameMarker.new({
        Framerate = 60
    }):Chain({
        [9] = function() -- Line: 82
            -- upvalues: u2 (ref), Char (copy), RaycastParams_new_ret (copy), PlayAttachment (ref), TweenService (ref)
            local v9 = u2["9F"];
            local v10 = game.Workspace:Raycast(Char:GetPivot().Position, Char:GetPivot().lookVector * 10, RaycastParams_new_ret);

            if v10 then
                for _, descendant in pairs(v9:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") and descendant.Name == "Smoke" then
                        descendant.Color = ColorSequence.new(v10.Instance.Color);
                    end;
                end;
            end;

            PlayAttachment(v9);
            local SwirlMesh = v9.SwirlMesh;
            SwirlMesh.Transparency = 0.25;
            TweenService:Create(SwirlMesh, TweenInfo.new(1, Enum.EasingStyle.Quart), {
                Transparency = 1,
                Size = Vector3.new(25, 15, 25),
                CFrame = SwirlMesh.CFrame * CFrame.new(0, -5, 0) * CFrame.Angles(0, 3.141592653589793, 0)
            }):Play();
            local LingerMesh = v9.LingerMesh;
            LingerMesh.Decal.Transparency = 0.5;
            TweenService:Create(LingerMesh, TweenInfo.new(1, Enum.EasingStyle.Quint), {
                CFrame = LingerMesh.CFrame * CFrame.new(-7, 0, 0) * CFrame.Angles(-1.5707963267948966, 0, 0)
            }):Play();
            TweenService:Create(LingerMesh.Mesh, TweenInfo.new(1, Enum.EasingStyle.Quint), {
                Scale = Vector3.new(0.5, 0.25, 0.25)
            }):Play();
            TweenService:Create(LingerMesh.Decal, TweenInfo.new(1), {
                Transparency = 1
            }):Play();
        end,

        [41] = function() -- Line: 117
            -- upvalues: setBeamEnable (copy), PlayAttachment (ref), u2 (ref)
            setBeamEnable(true);
            PlayAttachment(u2["41F"]);
        end,

        [64] = function() -- Line: 123
            -- upvalues: u2 (ref), PlayAttachment (ref), TweenService (ref), setBeamEnable (copy)
            local v11 = u2["64F"];
            PlayAttachment(v11);
            local SwirlMesh = v11.SwirlMesh;
            SwirlMesh.Transparency = 0.5;
            TweenService:Create(SwirlMesh, TweenInfo.new(1, Enum.EasingStyle.Quart), {
                Size = Vector3.new(25, 15, 25),
                Transparency = 1,
                Position = SwirlMesh.Position - Vector3.new(0, 4, 0),
                Orientation = SwirlMesh.Orientation - Vector3.new(0, 180, 0)
            }):Play();
            local LingerMesh = v11.LingerMesh;
            LingerMesh.Decal.Transparency = 0;
            TweenService:Create(LingerMesh, TweenInfo.new(1.2, Enum.EasingStyle.Quart), {
                CFrame = LingerMesh.CFrame * CFrame.new(0, -5.5, 0) * CFrame.Angles(0, 2.356194490192345, 0)
            }):Play();
            TweenService:Create(LingerMesh.Mesh, TweenInfo.new(1.2, Enum.EasingStyle.Quart), {
                Scale = Vector3.new(8, 8, 8)
            }):Play();
            TweenService:Create(LingerMesh.Decal, TweenInfo.new(1.2), {
                Transparency = 1
            }):Play();
            local SlamMesh = v11.SlamMesh;
            SlamMesh.Decal.Transparency = 0;
            TweenService:Create(SlamMesh.Mesh, TweenInfo.new(2.5, Enum.EasingStyle.Quart), {
                Offset = Vector3.new(0, 0, 0),
                Scale = Vector3.new(0.2, 0.65, 0.65)
            }):Play();
            TweenService:Create(SlamMesh.Decal, TweenInfo.new(2.5, Enum.EasingStyle.Quart), {
                Transparency = 1
            }):Play();
            local SpikyMesh = v11.SpikyMesh;
            SpikyMesh.Transparency = 0;
            TweenService:Create(SpikyMesh, TweenInfo.new(1, Enum.EasingStyle.Quart), {
                Size = Vector3.new(15, 30, 30),
                Transparency = 1,
                CFrame = SpikyMesh.CFrame * CFrame.new(-15, 0, 0) * CFrame.Angles(-3.141592653589793, 0, 0)
            }):Play();
            setBeamEnable(false);
        end,

        [94] = function() -- Line: 169
            -- upvalues: u2 (ref), PlayAttachment (ref), setBeamEnable (copy)
            PlayAttachment(u2["94F"]);
            setBeamEnable(true);
        end,

        [119] = function() -- Line: 176
            -- upvalues: u2 (ref), PlayAttachment (ref), u5 (ref), Able (ref)
            local v12 = u2["119F"];
            PlayAttachment(v12);
            u5 = v12.Drag;
            task.delay(0.4, function() -- Line: 182
                -- upvalues: Able (ref), u5 (ref)
                Able({
                    On = true,
                    FX = u5
                });
            end);
        end,

        [164] = function() -- Line: 187
            -- upvalues: u2 (ref), Char (copy), RaycastParams_new_ret (copy), PlayAttachment (ref), TweenService (ref), Able (ref), u5 (ref), setBeamEnable (copy)
            u2:PivotTo(Char:GetPivot() * CFrame.new(0, 0, 2) * u2:GetAttribute("Offset"):Inverse());
            local v13 = u2["164F"];
            local v14 = game.Workspace:Raycast(Char:GetPivot().Position, Char:GetPivot().lookVector * 10, RaycastParams_new_ret);

            if v14 then
                for _, descendant in pairs(v13:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") and descendant.Name == "Smoke" then
                        descendant.Color = ColorSequence.new(v14.Instance.Color);
                    end;
                end;
            end;

            PlayAttachment(v13);
            local SwirlMesh = v13.SwirlMesh;
            SwirlMesh.Transparency = 0.25;
            TweenService:Create(SwirlMesh, TweenInfo.new(1, Enum.EasingStyle.Quart), {
                Transparency = 1,
                Size = Vector3.new(25, 15, 25),
                CFrame = SwirlMesh.CFrame * CFrame.new(0, -5, 0) * CFrame.Angles(0, 3.141592653589793, 0)
            }):Play();
            local LingerMesh = v13.LingerMesh;
            LingerMesh.Decal.Transparency = 0.5;
            TweenService:Create(LingerMesh, TweenInfo.new(1, Enum.EasingStyle.Quint), {
                CFrame = LingerMesh.CFrame * CFrame.new(-7, 0, 0) * CFrame.Angles(-1.5707963267948966, 0, 0)
            }):Play();
            TweenService:Create(LingerMesh.Mesh, TweenInfo.new(1, Enum.EasingStyle.Quint), {
                Scale = Vector3.new(0.5, 0.25, 0.25)
            }):Play();
            TweenService:Create(LingerMesh.Decal, TweenInfo.new(1), {
                Transparency = 1
            }):Play();
            local SlamMesh = v13.SlamMesh;
            SlamMesh.Decal.Transparency = 0;
            TweenService:Create(SlamMesh.Mesh, TweenInfo.new(1.5, Enum.EasingStyle.Quart), {
                Offset = Vector3.new(0, 0, 0),
                Scale = Vector3.new(0.1, 0.3, 0.3)
            }):Play();
            TweenService:Create(SlamMesh.Decal, TweenInfo.new(1.5, Enum.EasingStyle.Quart), {
                Transparency = 1
            }):Play();
            task.delay(0.4, function() -- Line: 231
                -- upvalues: Able (ref), u5 (ref)
                Able({
                    On = false,
                    FX = u5
                });
            end);
            setBeamEnable(false);
        end,

        [655] = function(p15) -- Line: 239
            -- upvalues: u2 (ref)
            u2:Destroy();
            p15:Destroy();
        end
    });
end;