-- ModuleScript: Death
-- Path: ReplicatedStorage/Emotes/Defs/Death

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, u4, p5, p6, p7) -- Line: 1
    local script = p1.script;
    local cmshk = p1.cmshk;
    local cs = p1.cs;
    local disableParticles = p1.disableParticles;
    local emitAll = p1.emitAll;

    return {
        Animation = 74441004296237,
        HideWeapon = true,
        Stun = "Slowed",
        Looped = true,
        Infinite = true,
        DontDisconnectMarkers = true,
        Sounds = { {
                SoundId = "rbxassetid://125713401851477",
                Volume = 2,
                Looped = true
            } },
        Keyframes = {
            stop = function() -- Line: 21
                -- upvalues: u2 (copy), disableParticles (copy)
                for _, child in pairs(u2.PrimaryPart:GetChildren()) do
                    if child:GetAttribute("Wolf") then
                        disableParticles(child);
                    end;
                end;
            end,

            clang = function(p8, p9) -- Line: 29
                -- upvalues: cmshk (copy), u2 (copy), script (copy), cs (copy), u4 (copy), u3 (copy), emitAll (copy)
                cmshk({ u2 }, 2, 0.5);
                local Sparks2 = u2:FindFirstChild("Sparks2");

                if not Sparks2 then
                    Sparks2 = script.BadWolf.Sparks2:Clone();
                    Sparks2:SetAttribute("EmoteProperty", true);
                    table.insert(p9, Sparks2);
                    cs:AddTag(Sparks2, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
                    Sparks2.Parent = u2;
                    local v10 = Sparks2:FindFirstChildOfClass("Motor6D");
                    v10:SetAttribute("EmoteProperty", true);
                    table.insert(p9, v10);
                    cs:AddTag(v10, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
                    v10.Part0 = u2.PrimaryPart;
                    v10.Part1 = Sparks2;
                    v10.Parent = u2.PrimaryPart;
                end;

                emitAll(Sparks2, {
                    Multiplier = 2
                });
            end,

            restart = function() -- Line: 52
                -- upvalues: u2 (copy), disableParticles (copy)
                for _, child in pairs(u2.PrimaryPart:GetChildren()) do
                    if child:GetAttribute("Wolf") then
                        disableParticles(child, true);
                    end;
                end;
            end,

            spin = function(p11, u12, p13) -- Line: 60
                -- upvalues: cs (copy), u4 (copy), u3 (copy), u2 (copy), disableParticles (copy), script (copy)
                local function _(p14) -- Line: 61
                    -- upvalues: u12 (copy), cs (ref), u4 (ref), u3 (ref), u2 (ref)
                    p14:SetAttribute("EmoteProperty", true);
                    table.insert(u12, p14);
                    cs:AddTag(p14, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
                    p14.Parent = u2;
                end;

                for _, child in pairs(u2.PrimaryPart:GetChildren()) do
                    if child:GetAttribute("Wolf") then
                        disableParticles(child);
                    end;
                end;

                if not (u2:FindFirstChild("SpinL") or u2:FindFirstChild("SpinR")) then
                    local BadWolf = script.BadWolf;

                    for _, v in pairs({ BadWolf.SpinL, BadWolf.SpinR }) do
                        local v15 = v:Clone();
                        v15:SetAttribute("EmoteProperty", true);
                        table.insert(u12, v15);
                        cs:AddTag(v15, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
                        v15.Parent = u2;
                        local v16 = v15:FindFirstChildOfClass("Motor6D");
                        v16.Parent = tostring(v) == "SpinL" and u2["Left Arm"] or u2["Right Arm"];
                        v16.Part0 = tostring(v) == "SpinL" and u2["Left Arm"] or u2["Right Arm"];
                        v16.Part1 = v15;
                    end;
                end;

                local v17 = { u2:FindFirstChild("SpinL"), (u2:FindFirstChild("SpinR")) };

                local function v19(p18) -- Line: 89
                    for _, descendant in pairs(p18:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            task.spawn(function() -- Line: 92
                                -- upvalues: descendant (copy)
                                descendant.Enabled = true;
                                task.wait(descendant:GetAttribute("EmitDuration"));

                                if not (descendant and descendant.Parent) then
                                    return;
                                end;

                                descendant.Enabled = false;
                            end);
                        end;
                    end;
                end;

                for _, v in pairs(v17) do
                    v19(v);
                end;
            end
        },

        Startup = function(u20, p21, p22) -- Line: 111, Name: Startup
            -- upvalues: cs (copy), u4 (copy), u3 (copy), u2 (copy), script (copy)
            local function _(p23) -- Line: 112
                -- upvalues: u20 (copy), cs (ref), u4 (ref), u3 (ref), u2 (ref)
                p23:SetAttribute("EmoteProperty", true);
                table.insert(u20, p23);
                cs:AddTag(p23, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
                p23.Parent = u2;
            end;

            local BadWolf = script.BadWolf;

            local function v28(p24) -- Line: 118
                -- upvalues: u20 (copy), cs (ref), u4 (ref), u3 (ref), u2 (ref)
                for _, v in pairs(p24.things) do
                    local v25 = v:Clone();
                    v25:SetAttribute("EmoteProperty", true);
                    table.insert(u20, v25);
                    cs:AddTag(v25, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
                    v25.Parent = u2;
                    local v26 = v25:FindFirstChildOfClass("Motor6D");
                    v26:SetAttribute("EmoteProperty", true);
                    table.insert(u20, v26);
                    cs:AddTag(v26, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
                    local v27 = u2["Right Arm"];

                    if v.Name == p24.Left then
                        v27 = u2["Left Arm"];
                    end;

                    if p24.Parent then
                        v27 = p24.Parent;
                    end;

                    v26.Part0 = v27;
                    v26.Part1 = v25;
                    v26.Parent = v27;
                    v25.Parent = p24.Parent or u2;

                    if p24.set then
                        v25:SetAttribute("Wolf", true);
                    end;
                end;
            end;

            v28({
                Left = "HandleL",
                things = { BadWolf.HandleL, BadWolf.HandleR }
            });
            v28({
                Left = "Left",
                set = true,
                things = { BadWolf.Left, BadWolf.Right },
                Parent = u2.PrimaryPart
            });
        end
    };
end;