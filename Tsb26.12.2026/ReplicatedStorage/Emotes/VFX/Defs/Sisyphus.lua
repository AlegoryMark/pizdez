-- ModuleScript: Sisyphus
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Sisyphus

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local RunService = game:GetService("RunService");
    local SoundService = game:GetService("SoundService");
    local CFrame_new_ret = CFrame.new(0.0214, 0.1301, -6.1544, 0, 0, -1, 0, 1, 0, 1, 0, 0);

    return {
        CanRotate = true,

        StartupFunction = function(p2) -- Line: 15, Name: StartupFunction
            -- upvalues: CFrame_new_ret (copy), SoundService (copy), RunService (copy)
            local Char = p2.Char;
            local Bind = p2.Bind;

            if not (Char and (Bind and Bind:IsDescendantOf(game))) then
                return;
            end;

            task.spawn(function() -- Line: 20
                -- upvalues: Char (copy), CFrame_new_ret (ref), SoundService (ref), RunService (ref), Bind (copy)
                local HumanoidRootPart = Char:FindFirstChild("HumanoidRootPart");
                local SisyphusBoulder = Char:WaitForChild("SisyphusBoulder", 3);
                local u3;

                if SisyphusBoulder then
                    u3 = SisyphusBoulder:WaitForChild("Roll", 3);
                else
                    u3 = SisyphusBoulder;
                end;

                if not (HumanoidRootPart and u3) then
                    return;
                end;

                local u4 = SisyphusBoulder.Size.X / 2;
                local CFrame_new_ret2 = CFrame.new(CFrame_new_ret.Position);
                local Rotation = CFrame_new_ret.Rotation;
                local CFrame_identity = CFrame.identity;
                local Position = HumanoidRootPart.Position;

                local function loop(p5, p6) -- Line: 32
                    -- upvalues: SoundService (ref)
                    local Sound = Instance.new("Sound");
                    Sound.SoundId = "rbxassetid://" .. p6;
                    Sound.Looped = true;
                    Sound.Volume = 0;
                    Sound.RollOffMaxDistance = 100;
                    Sound.SoundGroup = SoundService:FindFirstChild("Sounds");
                    Sound.Parent = p5;
                    Sound:Play();

                    return Sound;
                end;

                local Sound = Instance.new("Sound");
                Sound.SoundId = "rbxassetid://" .. 77375760642756;
                Sound.Looped = true;
                Sound.Volume = 0;
                Sound.RollOffMaxDistance = 100;
                Sound.SoundGroup = SoundService:FindFirstChild("Sounds");
                Sound.Parent = HumanoidRootPart;
                Sound:Play();
                local Attachment = Instance.new("Attachment");
                Attachment.Name = "SisyphusRollSound";
                Attachment.Position = CFrame_new_ret.Position;
                Attachment.Parent = HumanoidRootPart;
                local Sound2 = Instance.new("Sound");
                Sound2.SoundId = "rbxassetid://" .. 72568357400557;
                Sound2.Looped = true;
                Sound2.Volume = 0;
                Sound2.RollOffMaxDistance = 100;
                Sound2.SoundGroup = SoundService:FindFirstChild("Sounds");
                Sound2.Parent = Attachment;
                Sound2:Play();
                local u7 = 0;
                local u8 = (-1 / 0);
                local u9 = nil;
                u9 = RunService.RenderStepped:Connect(function(p10) -- Line: 52
                    -- upvalues: u3 (copy), Bind (ref), HumanoidRootPart (copy), Position (ref), u8 (ref), CFrame_identity (ref), u4 (copy), CFrame_new_ret2 (copy), Rotation (copy), u7 (ref), Sound (copy), Sound2 (copy), u9 (ref), Attachment (copy)
                    local v11 = u3.Parent and Bind:IsDescendantOf(game);
                    local v12 = not v11;
                    local Position2 = HumanoidRootPart.Position;
                    local v13 = Position2 - Position;
                    Position = Position2;
                    local v14 = HumanoidRootPart.CFrame:VectorToObjectSpace((Vector3.new(v13.X, 0, v13.Z)));
                    local Magnitude = v14.Magnitude;

                    if p10 > 0 and (Magnitude / p10 >= 0.2 and Magnitude < 10) then
                        u8 = os.clock();

                        if not v12 then
                            CFrame_identity = (CFrame.fromAxisAngle((Vector3.new(0, 1, 0)):Cross(v14).Unit, Magnitude / u4) * CFrame_identity):Orthonormalize();
                        end;
                    end;

                    if not v12 then
                        u3.C0 = CFrame_new_ret2 * CFrame_identity * Rotation;
                    end;

                    local v15 = not v12 and os.clock() - u8 < 0.1;

                    if v15 and u7 <= 0 then
                        Sound.TimePosition = 0;
                    end;

                    u7 = math.clamp(u7 + (v15 and p10 / 0.15 or -p10 / 0.3), 0, 1);
                    Sound.Volume = u7 * 0.7;
                    Sound2.Volume = u7 * 0.7;

                    if v12 and u7 <= 0 then
                        u9:Disconnect();
                        Sound:Destroy();
                        Attachment:Destroy();
                    end;
                end);
            end);
        end
    };
end;