-- ModuleScript: Countdown
-- Path: ReplicatedStorage/Emotes/Defs/Countdown

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, p4, p5, p6, p7) -- Line: 1
    local script = p1.script;
    local ogsfx = p1.ogsfx;
    local ts = p1.ts;

    return {
        Animation = 15284324734,
        Looped = false,
        Stun = "Slowed",
        Sounds = {
            [0] = {
                SoundId = "rbxassetid://15283152008",
                Volume = 1.85,
                Looped = false
            },
            [4.033] = {
                SoundId = "rbxassetid://15283155687",
                Volume = 5,
                Looped = false
            }
        },

        Startup = function(p8, p9, p10) -- Line: 20, Name: Startup
            -- upvalues: ogsfx (copy), u2 (copy), script (copy)
            local v11 = ogsfx({
                SoundId = "rbxassetid://1842188426",
                Volume = 0.4,
                Parent = u2.PrimaryPart
            });
            v11:Play();
            p10.ok = v11;

            for _, child in pairs(script.Revolvers:GetChildren()) do
                if child.Name == "Handle" then
                    local v12 = child:Clone();
                    v12:SetAttribute("EmoteProperty", true);
                    table.insert(p8, v12);
                    p10[v12.Name] = v12;
                    local Handle = v12.Handle;
                    Handle:SetAttribute("EmoteProperty", true);
                    table.insert(p8, Handle);
                    p10.md = Handle;
                    v12.Name = "Handle";
                    Handle.Part0 = u2["Left Arm"];
                    Handle.Part1 = v12;
                    Handle.Parent = u2["Left Arm"];
                    v12.Parent = u2;
                end;
            end;
        end,

        Keyframes = {
            shoot = function(p13) -- Line: 44
                -- upvalues: u3 (copy), ts (copy)
                if u3 then
                    game.ReplicatedStorage.Replication:FireClient(u3, {
                        Effect = "Camshake",
                        Intensity = 8
                    });
                end;

                ts:Create(p13.ok, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Volume = 0
                }):Play();
                p13.Handle.Gun.Attachment.ParticleEmitter:Emit(2);
            end,

            ["end"] = function(p14) -- Line: 59
                p14.Handle:Destroy();
            end
        }
    };
end;