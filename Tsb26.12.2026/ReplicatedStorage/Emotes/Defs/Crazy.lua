-- ModuleScript: Crazy
-- Path: ReplicatedStorage/Emotes/Defs/Crazy

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local script = p1.script;
    local ts = p1.ts;

    return {
        Animation = 14494902453,
        Looped = false,
        Stun = "Slowed",
        Sounds = { {
                SoundId = "rbxassetid://14492925439",
                Volume = 2.75,
                Looped = false
            } },
        Keyframes = {
            start = function(p8, p9) -- Line: 15
                -- upvalues: script (copy), u2 (copy)
                local v10 = script.Confused:Clone();
                local Weld = Instance.new("Weld");
                p8.crazy = v10;
                p8.particle = v10.Attachment.Swirl;

                for _, v in pairs({ v10, Weld }) do
                    v:SetAttribute("EmoteProperty", true);
                    table.insert(p9, v);
                end;

                Weld.Parent = v10;
                Weld.Part0 = u2.PrimaryPart;
                Weld.Part1 = v10;
                Weld.C0 = CFrame.new(0, 2.75, 0);
                v10.Transparency = 1;
                v10.Parent = workspace.Thrown;
                game.ReplicatedStorage.Replication:FireAllClients({
                    Effect = "Rotate",
                    Weld = Weld,
                    Crazy = v10
                });
            end,

            ["end"] = function(p11, p12) -- Line: 40
                -- upvalues: ts (copy)
                local crazy = p11.crazy;
                local particle = p11.particle;
                crazy.Transparency = 0;
                ts:Create(crazy, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Transparency = 1
                }):Play();
                task.spawn(function() -- Line: 49
                    -- upvalues: particle (copy)
                    for i = 1, 25 do
                        if not particle.Parent then
                            break;
                        end;

                        local _ = i;
                        local v13 = {};

                        for _, v in pairs(particle.Transparency.Keypoints) do
                            table.insert(v13, NumberSequenceKeypoint.new(v.Time, v.Value * 1.1, v.Envelope));
                        end;

                        particle.Transparency = NumberSequence.new(v13);
                        task.wait();
                    end;
                end);
            end
        }
    };
end;