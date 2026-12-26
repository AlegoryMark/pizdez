-- ModuleScript: Big Shoe
-- Path: ReplicatedStorage/Emotes/Defs/Big Shoe

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;
    local props = p1.props;

    return {
        Animation = 18897707539,
        Looped = true,
        Stun = "Freeze",
        Keyframes = {},
        Sounds = { {
                SoundId = "rbxassetid://1843650812",
                ParentTorso = true,
                Volume = 1.85,
                TimePosition = 15,
                Looped = true
            } },

        Startup = function(p8, p9, p10) -- Line: 19, Name: Startup
            -- upvalues: props (copy), u2 (copy), ogsfx (copy)
            local v11 = props["big shoe lol"]:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local v12 = v11["big shoe lol"];
            v12:SetAttribute("EmoteProperty", true);
            table.insert(p8, v12);
            p10.md = v12;
            v12.Part0 = u2["Right Leg"];
            v12.Part1 = v11;
            v12.Parent = u2["Right Leg"];
            v11.Parent = u2["Right Leg"];
            ogsfx({
                SoundId = "rbxassetid://18843835286",
                Volume = 2,
                Looped = true,
                Parent = v11
            }):Play();
        end
    };
end;