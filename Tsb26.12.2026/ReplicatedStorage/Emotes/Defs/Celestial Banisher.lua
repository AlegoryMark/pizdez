-- ModuleScript: Celestial Banisher
-- Path: ReplicatedStorage/Emotes/Defs/Celestial Banisher

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, u4, p5, p6, p7) -- Line: 1
    local script = p1.script;
    local cs = p1.cs;

    return {
        Animation = 77002367518293,
        HideWeapon = true,
        Stun = "Freeze",
        KillEmote = true,
        Sounds = { {
                SoundId = "rbxassetid://125543979037675",
                Volume = 3
            } },

        Startup = function(u8, p9, p10) -- Line: 13, Name: Startup
            -- upvalues: cs (copy), u4 (copy), u3 (copy), u2 (copy), script (copy)
            local function _(p11) -- Line: 14
                -- upvalues: u8 (copy), cs (ref), u4 (ref), u3 (ref), u2 (ref)
                p11:SetAttribute("EmoteProperty", true);
                table.insert(u8, p11);
                cs:AddTag(p11, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
                game.Debris:AddItem(p11, 15);
            end;

            local v12 = script.StrikeThing.StrikeAttachment:Clone();
            v12:SetAttribute("EmoteProperty", true);
            table.insert(u8, v12);
            cs:AddTag(v12, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            game.Debris:AddItem(v12, 15);
            game.Debris:AddItem(v12, 5);
            v12.Parent = u2["Right Arm"];
        end
    };
end;