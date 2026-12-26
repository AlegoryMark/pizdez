-- ModuleScript: True Aura
-- Path: ReplicatedStorage/Emotes/Defs/True Aura

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, u4, p5, p6, p7) -- Line: 1
    local clean = p1.clean;
    local cs = p1.cs;

    return {
        Limited = true,
        AuraEffect = true,
        Preview = 72889503319833,
        Cooldown = 20,
        Idle = 104862750267967,
        HideWeapon = true,
        Animation = 103668868712897,
        Stun = "Freeze",
        Sounds = { {
                SoundId = "rbxassetid://83049960731792",
                Volume = 3
            } },

        Startup = function(p8, p9, p10) -- Line: 25, Name: Startup
            -- upvalues: clean (copy), u2 (copy), cs (copy), u4 (copy), u3 (copy)
            clean(u2);
            local Accessory = Instance.new("Accessory");
            Accessory.Name = "#EmoteHolder_" .. math.random(1, 100000);
            Accessory.Parent = u2;
            cs:AddTag(Accessory, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            game.ReplicatedStorage.Replication:FireAllClients({
                Type = "ReplicateEmoteVfx",
                vfxName = "True Aura",
                AnimSent = 103668868712897,
                Character = u2,
                RealBind = Accessory
            });
            local PrimaryPart = u2.PrimaryPart;
            local u11 = {};

            if tostring(u2) == "YungCrepetics" then
                task.delay(6.3, function() -- Line: 47
                    -- upvalues: Accessory (copy), PrimaryPart (copy), u11 (copy), u2 (ref)
                    if Accessory and Accessory.Parent then
                        local v12 = {};
                        local v13 = {};

                        for _, v in pairs(workspace:GetPartBoundsInRadius(PrimaryPart.Position, 40)) do
                            if not (not v:GetAttribute("IsTree") and v.Name ~= "TreeRoot" or table.find(u11, v.Parent)) then
                                game.ReplicatedStorage.Replication:FireAllClients({
                                    Effect = "Shake Tree",
                                    Tree = v.Parent,
                                    Intensity = Random.new():NextNumber(5, 10),
                                    From = PrimaryPart.Position
                                });
                            end;

                            local v14 = v.Parent:FindFirstChildOfClass("Humanoid");

                            if v14 and (v14.Name ~= "FakeHumanoid" and (not table.find(v12, v14) and v14 ~= u2.Humanoid)) then
                                table.insert(v13, v.Parent);
                            end;
                        end;
                    end;
                end);
            end;
        end
    };
end;