-- ModuleScript: Amplify
-- Path: ReplicatedStorage/Emotes/Defs/Amplify

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, u4, p5, p6, p7) -- Line: 1
    local script = p1.script;
    local cmshk = p1.cmshk;
    local cs = p1.cs;

    return {
        Animation = 106778226674700,
        HideWeapon = true,
        Stun = "Freeze",
        MeleeEffects = true,
        Sounds = { {
                SoundId = "rbxassetid://112089323132965",
                Volume = 2
            } },
        Keyframes = {
            first = function(u8, p9, p10, p11, p12) -- Line: 21
                -- upvalues: script (copy), cs (copy), u4 (copy), u3 (copy), u2 (copy), cmshk (copy)
                local AmplifyVfx = script.AmplifyVfx;
                local u13 = {};
                local u14 = {};

                local function v19(p15, p16) -- Line: 28
                    -- upvalues: AmplifyVfx (copy), u8 (copy), cs (ref), u4 (ref), u3 (ref), u2 (ref), u14 (copy), u13 (copy)
                    local v17 = AmplifyVfx[p15]:Clone();
                    v17.Parent = p16;
                    game.Debris:AddItem(v17, 5);
                    v17:SetAttribute("EmoteProperty", true);
                    table.insert(u8, v17);
                    cs:AddTag(v17, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
                    local v18 = v17:FindFirstChildOfClass("Motor6D");

                    if v18 then
                        v17.CanCollide = false;
                        v17.Massless = true;
                        v17.Anchored = false;
                        v18.Part0 = p16;
                        v18.Part1 = v17;
                    else
                        v17.CFrame = u2.PrimaryPart.CFrame * CFrame.new(0, 0, -2);
                    end;

                    for _, descendant in pairs(v17:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            descendant:Emit(descendant:GetAttribute("EmitCount"));

                            if v18 then
                                descendant.Enabled = true;
                                table.insert(u14, descendant);
                            end;

                            if tostring(p15) == "head" then
                                table.insert(u13, descendant);
                            end;
                        end;
                    end;
                end;

                cmshk({ u2 }, 1);
                v19("arm", u2["Right Arm"]);
                v19("head", u2.Head);
                wait(1.1);

                for _, v in pairs(u13) do
                    v.Enabled = false;
                end;

                for _, v in pairs(u14) do
                    v.Enabled = false;
                    game.Debris:AddItem(v, 1);
                end;
            end,

            sec = function(u20, p21, p22, p23, p24) -- Line: 75
                -- upvalues: script (copy), cs (copy), u4 (copy), u3 (copy), u2 (copy), cmshk (copy)
                local AmplifyVfx = script.AmplifyVfx;

                local function v29(p25, p26) -- Line: 78
                    -- upvalues: AmplifyVfx (copy), u20 (copy), cs (ref), u4 (ref), u3 (ref), u2 (ref)
                    local v27 = AmplifyVfx[p25]:Clone();
                    v27.Parent = p26;
                    game.Debris:AddItem(v27, 5);
                    v27:SetAttribute("EmoteProperty", true);
                    table.insert(u20, v27);
                    cs:AddTag(v27, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
                    local v28 = v27:FindFirstChildOfClass("Motor6D");

                    if v28 then
                        v27.CanCollide = false;
                        v27.Massless = true;
                        v27.Anchored = false;
                        v28.Part0 = p26;
                        v28.Part1 = v27;
                    else
                        v27.CFrame = u2.PrimaryPart.CFrame * CFrame.new(0, 0, -2);
                    end;

                    for _, descendant in pairs(v27:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            descendant:Emit(descendant:GetAttribute("EmitCount"));

                            if v28 then
                                descendant.Enabled = true;
                            end;
                        end;
                    end;
                end;

                cmshk({ u2 }, 3);
                v29("arm2", u2["Left Arm"]);
                v29("auraoff", u2["Left Arm"]);
                shared.MeleeEffects({
                    Effect = "Amplify",
                    time = 30,
                    Char = u2
                });
            end
        }
    };
end;