-- ModuleScript: I am L
-- Path: ReplicatedStorage/Emotes/Defs/I am L

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local props = p1.props;

    return {
        Animation = 81529876579804,
        Idle = 125758472898282,
        IdleLooped = true,
        IdleEase = 0.1,
        Looped = false,
        HideWeapon = true,
        Stun = "Slowed",
        IdleSound = {
            SoundId = "rbxassetid://126520054657520",
            Volume = 1.25,
            Looped = true
        },
        Sounds = {
            [0] = {
                SoundId = "rbxassetid://140567265373635",
                ParentTorso = true,
                Volume = 1.66,
                Looped = true
            },
            [0.01] = {
                SoundId = "rbxassetid://94523189811101",
                ParentTorso = true,
                Volume = 1.8,
                Looped = false
            }
        },

        Startup = function(p8) -- Line: 17, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            for i, v in pairs({
                Chair = "Chair",
                DeathNote = "Attach"
            }) do
                local v9 = props.IamL[i]:Clone();
                v9:SetAttribute("EmoteProperty", true);
                table.insert(p8, v9);
                v9[v].Part0 = u2.PrimaryPart;
                v9.Parent = u2;
            end;
        end
    };
end;