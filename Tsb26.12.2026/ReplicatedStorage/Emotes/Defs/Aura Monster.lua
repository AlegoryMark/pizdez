-- ModuleScript: Aura Monster
-- Path: ReplicatedStorage/Emotes/Defs/Aura Monster

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local props = p1.props;

    return {
        Animation = 135223134384699,
        Looped = true,
        HideWeapon = true,
        Stun = "Slowed",
        Sounds = { {
                SoundId = "rbxassetid://107798255083407",
                ParentTorso = true,
                Volume = 0.63,
                Looped = true
            } },

        Startup = function(p8) -- Line: 12, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v9 = props.AuraMonster.Stairs:Clone();
            v9:SetAttribute("EmoteProperty", true);
            table.insert(p8, v9);

            for _, child in v9.Motors:GetChildren() do
                child.Part0 = u2.PrimaryPart;
            end;

            v9.Parent = u2;
        end
    };
end;