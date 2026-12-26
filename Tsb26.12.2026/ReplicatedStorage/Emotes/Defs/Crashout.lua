-- ModuleScript: Crashout
-- Path: ReplicatedStorage/Emotes/Defs/Crashout

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, u4, p5, p6, p7) -- Line: 1
    local script = p1.script;
    local cs = p1.cs;
    local ogsfx = p1.ogsfx;

    return {
        Animation = 106400765698758,
        Idle = 103362214977039,
        Stun = "Freeze",
        Sounds = {
            [0] = {
                SoundId = "rbxassetid://134407182653763",
                Volume = 1
            },
            [0.00001] = {
                SoundId = "rbxassetid://117722877981575",
                Volume = 1
            }
        },
        Keyframes = {
            vfx = function(u8, p9, p10, p11, p12) -- Line: 24
                -- upvalues: cs (copy), u4 (copy), u3 (copy), u2 (copy), script (copy), ogsfx (copy)
                local function _(p13) -- Line: 26
                    -- upvalues: u8 (copy), cs (ref), u4 (ref), u3 (ref), u2 (ref)
                    p13:SetAttribute("EmoteProperty", true);
                    table.insert(u8, p13);
                    cs:AddTag(p13, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
                end;

                local u14 = script.BackgroundCrashoutVfx:Clone();
                table.insert(u8, u14);
                u14.Parent = u2;
                u14.Anchored = true;
                u14:SetAttribute("EmoteProperty", true);
                table.insert(u8, u14);
                cs:AddTag(u14, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
                u14.CFrame = u2.PrimaryPart.CFrame * CFrame.new(0, -0.5, 0);
                task.delay(0.1, function() -- Line: 37
                    -- upvalues: u14 (copy), ogsfx (ref), u2 (ref), u8 (copy)
                    if u14 and u14.Parent then
                        local v15 = ogsfx({
                            SoundId = "rbxassetid://94069267034673",
                            Volume = 2,
                            Looped = true,
                            Parent = u2.PrimaryPart
                        });
                        local v16 = ogsfx({
                            SoundId = "rbxassetid://85346361575494",
                            Volume = 2,
                            Looped = true,
                            Parent = u2.PrimaryPart
                        });
                        v16:Play();
                        v15:Play();
                        table.insert(u8, v16);
                        table.insert(u8, v15);
                    end;
                end);
                local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect");
                ColorCorrectionEffect.Enabled = true;
                ColorCorrectionEffect.Parent = game.Lighting;
                ColorCorrectionEffect:SetAttribute("EmoteProperty", true);
                table.insert(u8, ColorCorrectionEffect);
                cs:AddTag(ColorCorrectionEffect, "emoteendstuff" .. (u4 or (u3 or u2)).Name);

                if shared.p(u2) then
                    game.ReplicatedStorage.Replication:FireClient(game.Players:GetPlayerFromCharacter(u2), {
                        Type = "RageCcEmote",
                        Cc = ColorCorrectionEffect
                    });
                end;

                for _, v in pairs({ u14.Eye, u14.Shade }) do
                    v.Parent = u2.Head;
                    v:SetAttribute("EmoteProperty", true);
                    table.insert(u8, v);
                    cs:AddTag(v, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
                end;

                tick();

                local function v18(p17) -- Line: 79
                    -- upvalues: u2 (ref)
                    local PlayerFromCharacter = game.Players:GetPlayerFromCharacter(u2);

                    if PlayerFromCharacter then
                        game.ReplicatedStorage.Replication:FireClient(PlayerFromCharacter, {
                            Effect = "Camshake",
                            Intensity = p17
                        });
                    end;
                end;

                v18(3);
                wait(0.1);

                while u14 do
                    if not u14.Parent then
                        return;
                    end;

                    v18(1);
                    task.wait(0.1);
                end;
            end
        }
    };
end;