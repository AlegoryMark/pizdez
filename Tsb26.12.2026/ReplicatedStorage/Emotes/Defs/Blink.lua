-- ModuleScript: Blink
-- Path: ReplicatedStorage/Emotes/Defs/Blink

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, u7) -- Line: 1
    return {
        Animation = 0,
        Idle = 0,
        HideWeapon = true,
        Stun = "Slowed",
        Looped = true,
        StunAttribute = 0.65,
        Sounds = {
            [0] = {
                SoundId = "rbxassetid://118341941379862",
                Volume = 2
            },
            [0.5] = {
                SoundId = "rbxassetid://118100641167521",
                Volume = 2,
                Looped = true,
                ParentTorso = true
            }
        },

        Startup = function(u8, p9, p10, p11, u12, u13) -- Line: 26, Name: Startup
            -- upvalues: u2 (copy), u7 (copy)
            if game.Players:GetPlayerFromCharacter(u2) then
                local shared_cfolder_ret = shared.cfolder({
                    Name = "BlinkBind",
                    Parent = u2
                });
                table.insert(u8, shared_cfolder_ret);
                game.ReplicatedStorage.Replication:FireAllClients({
                    Effect = "Blink Emote",
                    bind = shared_cfolder_ret,
                    char = u2
                });
                task.spawn(function() -- Line: 40
                    -- upvalues: u7 (ref), u8 (copy), u2 (ref), u12 (copy), u13 (copy)
                    local v14 = u7(99643081415160);
                    table.insert(u8, v14);
                    local PrimaryPart = u2.PrimaryPart;
                    local Humanoid = u2.Humanoid;

                    while task.wait() do
                        if u12.interrupted then
                            v14:Stop();

                            return;
                        end;

                        local v15 = PrimaryPart.CFrame:Inverse() * (PrimaryPart.Position + PrimaryPart.Velocity);
                        local math_atan2_ret = math.atan2(v15.X, -v15.Z);
                        local v16 = math.deg(math_atan2_ret) - 0.5;
                        local math_ceil_ret = math.ceil(v16);
                        local v17 = Humanoid.MoveDirection ~= Vector3.new(0, 0, 0);
                        local v18;

                        if math.abs(math_ceil_ret) >= 130 and math.abs(math_ceil_ret) <= 181 then
                            v18 = true;
                            v17 = false;
                        else
                            v18 = false;
                        end;

                        local v19 = v18 and 1 or 0.65;
                        local Attribute = u13:GetAttribute("Div");
                        u13:SetAttribute("Div", v19);

                        if Attribute ~= v19 then
                            shared.cfolder({
                                Name = "a",
                                Parent = u2
                            }, 0.1);
                        end;

                        if v17 then
                            if not v14.IsPlaying then
                                v14:Play();
                            end;
                        else
                            v14:Stop();
                        end;
                    end;
                end);
            end;
        end
    };
end;