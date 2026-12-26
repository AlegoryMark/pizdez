-- ModuleScript: New Sheriff
-- Path: ReplicatedStorage/Emotes/Defs/New Sheriff

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, p4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;
    local props = p1.props;

    return {
        HideWeapon = true,
        Animation = 15310973900,
        Looped = false,
        Stun = "Freeze",
        Sounds = {
            [0] = {
                SoundId = "rbxassetid://15311093430",
                Volume = 1.5,
                Looped = false
            },
            [0.1] = {
                SoundId = "rbxassetid://1842190166",
                Volume = 0.3,
                Looped = false
            },
            [4.2] = {
                SoundId = "rbxassetid://9114701864",
                Volume = 0.5,
                Looped = false
            },
            [2.49] = {
                SoundId = "rbxassetid://9113593647",
                Volume = 3.6
            }
        },

        Startup = function(p8, p9, p10) -- Line: 30, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v11 = props.Revolver:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10[v11.Name] = v11;
            local Handle = v11.Handle;
            Handle:SetAttribute("EmoteProperty", true);
            table.insert(p8, Handle);
            p10.md = Handle;
            v11.Name = "Handle";
            Handle.Part0 = u2["Right Arm"];
            Handle.Part1 = v11;
            Handle.Parent = u2["Right Arm"];
            v11.Parent = u2;
        end,

        Keyframes = {
            shoot = function(u12) -- Line: 42
                -- upvalues: u3 (copy), ogsfx (copy), u2 (copy)
                if u3 then
                    game.ReplicatedStorage.Replication:FireClient(u3, {
                        Effect = "Camshake",
                        Intensity = 8
                    });
                end;

                ogsfx({
                    SoundId = "rbxassetid://15310981185",
                    TimePosition = 0.11,
                    Volume = 2.5,
                    Parent = u2.PrimaryPart
                }):Resume();

                for _, child in pairs(u12.Revolver.Shoot:GetChildren()) do
                    child.Enabled = true;
                end;

                task.delay(0.05, function() -- Line: 60
                    -- upvalues: u12 (copy)
                    u12.Revolver.Shoot:Destroy();
                end);

                if not hitbox then
                    hitbox = require(game.ServerStorage.Hitbox);
                end;

                if not force then
                    force = require(game.ServerStorage.Force);
                end;

                local Hit = hitbox:GetHit(u3 or true, 7, {
                    side = 5
                }, false, -3);
                local v13 = 2000000000;
                local v14 = nil;

                for _, v in pairs(Hit) do
                    local magnitude = (v.PrimaryPart.Position - u2.PrimaryPart.Position).magnitude;

                    if magnitude < v13 and v.Humanoid.Health <= 0 then
                        v14 = v;
                        v13 = magnitude;
                    end;
                end;

                local u15 = { v14 };
                task.delay(0.045, function() -- Line: 83
                    -- upvalues: u15 (ref), u2 (ref)
                    for _, v in pairs(u15) do
                        force:CreateForce({
                            pushback = 0,
                            up = Vector3.new(0, 1.75, 0),
                            char = u2,
                            hit = v
                        });
                        shared.sfx({
                            SoundId = "rbxassetid://15311018533",
                            Volume = 3,
                            Parent = v.PrimaryPart
                        }):Play();
                    end;
                end);
            end,

            ["end"] = function(p16) -- Line: 101
                p16.Revolver:Destroy();
            end
        }
    };
end;