-- ModuleScript: Mighty Throw
-- Path: ReplicatedStorage/Emotes/Defs/Mighty Throw

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local props = p1.props;
    local cs = p1.cs;
    local ogsfx = p1.ogsfx;

    return {
        Animation = 126306581116785,
        Looped = false,
        HideWeapon = true,
        Stun = "Freeze",
        NoRotate = true,
        KillEmote = true,
        Sounds = { {
                SoundId = "rbxassetid://125752326711327",
                ParentTorso = true,
                Volume = 1,
                Looped = false
            } },

        Startup = function(p8, p9) -- Line: 14, Name: Startup
            -- upvalues: props (copy), cs (copy), u2 (copy), ogsfx (copy)
            p9.Priority = Enum.AnimationPriority.Action4;
            local MightyThrow = props.NewAssets.MightyThrow;
            local v10 = MightyThrow.Parts["greatsword flamme"]:Clone();
            v10:SetAttribute("EmoteProperty", true);
            table.insert(p8, v10);
            cs:AddTag(v10, "emoteendstuff" .. u2.Name);
            v10.Parent = u2;
            local v11 = MightyThrow.Welds.Handle:Clone();
            v11.Part0 = u2["Right Arm"];
            v11.Part1 = v10.Handle;
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            cs:AddTag(v11, "emoteendstuff" .. u2.Name);
            v11.Parent = u2["Right Arm"];
            local v12 = ogsfx({
                SoundId = "rbxassetid://88800392262852",
                Volume = 1,
                Parent = v10.blade
            });
            table.insert(p8, v12);
            v12:Play();
        end
    };
end;