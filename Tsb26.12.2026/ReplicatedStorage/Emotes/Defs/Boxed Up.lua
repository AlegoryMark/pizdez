-- ModuleScript: Boxed Up
-- Path: ReplicatedStorage/Emotes/Defs/Boxed Up

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;
    local props = p1.props;

    return {
        Animation = 111810635064735,
        HideWeapon = true,
        Stun = "Freeze",
        KillEmote = true,
        Sounds = { {
                SoundId = "rbxassetid://90314606305113",
                Volume = 2
            } },

        Startup = function(p8, p9, p10) -- Line: 18, Name: Startup
            -- upvalues: props (copy), u2 (copy), ogsfx (copy)
            local v11 = props.Present:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local MasterM = v11.MasterM;
            MasterM:SetAttribute("EmoteProperty", true);
            table.insert(p8, MasterM);
            p10.md = MasterM;
            MasterM.Part0 = u2.PrimaryPart;
            MasterM.Part1 = v11.Master;
            MasterM.Name = "Master";
            MasterM.Parent = u2.PrimaryPart;
            v11.Parent = u2.PrimaryPart;
            ogsfx({
                SoundId = "rbxassetid://113981806904179",
                Volume = 2,
                Parent = v11.Master.Top
            }):Play();
        end
    };
end;