-- ModuleScript: Sleigh
-- Path: ReplicatedStorage/Emotes/Defs/Sleigh

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, u4, p5, p6, p7) -- Line: 1
    local script = p1.script;
    local cs = p1.cs;
    local ogsfx = p1.ogsfx;

    return {
        Animation = 104031205817566,
        Idle = 119811670686735,
        HideWeapon = true,
        Stun = "Slowed",
        Sounds = { {
                SoundId = "rbxassetid://74795975600529",
                Volume = 2
            } },

        Startup = function(u8, p9, p10, p11, u12) -- Line: 13, Name: Startup
            -- upvalues: script (copy), cs (copy), u4 (copy), u3 (copy), u2 (copy), ogsfx (copy)
            local v13 = script.Sleigh:Clone();
            v13:SetAttribute("EmoteProperty", true);
            table.insert(u8, v13);
            cs:AddTag(v13, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            local v14 = v13:FindFirstChildOfClass("Motor6D");
            v14:SetAttribute("EmoteProperty", true);
            table.insert(u8, v14);
            cs:AddTag(v14, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            v14.Part0 = u2.PrimaryPart;
            v14.Part1 = v13.Main;
            v14.Parent = u2.PrimaryPart;
            v13.Parent = u2;
            task.delay(0.65, function() -- Line: 26
                -- upvalues: u12 (copy), ogsfx (ref), u2 (ref), u8 (copy)
                if u12.interrupted then
                    return;
                end;

                local v15 = ogsfx({
                    SoundId = "rbxassetid://103153234346526",
                    Volume = 2,
                    Looped = true,
                    Parent = u2.PrimaryPart
                });
                v15:Play();
                v15:SetAttribute("EmoteProperty", true);
                table.insert(u8, v15);
            end);
        end
    };
end;