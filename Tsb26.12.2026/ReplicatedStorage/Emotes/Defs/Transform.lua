-- ModuleScript: Transform
-- Path: ReplicatedStorage/Emotes/Defs/Transform

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local script = p1.script;
    local props = p1.props;

    return {
        Cooldown = 5,
        Animation = 95977571599797,
        HideWeapon = true,
        Stun = "Slowed",
        StunAttribute = 1.25,
        Sounds = { {
                SoundId = "rbxassetid://94428920940989",
                Volume = 1,
                ParentTorso = true
            } },

        Startup = function(p8, p9, p10) -- Line: 14, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v11 = props.Watch:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local Watch = v11.Watch;
            Watch:SetAttribute("EmoteProperty", true);
            table.insert(p8, Watch);
            p10.md = Watch;
            Watch.Part0 = u2["Left Arm"];
            Watch.Part1 = v11;
            Watch.Parent = u2["Left Arm"];
            v11.Parent = u2;
        end,

        Keyframes = {
            disguise = function(p12, p13, p14) -- Line: 24
                -- upvalues: script (copy), u2 (copy)
                local v15 = script.CloneGlow:Clone();
                v15.Parent = u2.PrimaryPart;
                v15:Emit(10);
                game:GetService("Debris"):AddItem(v15, v15.Lifetime.Max + 1);
                shared.cfolder({
                    Name = "randomdisguise#",
                    Parent = u2
                }, 0.2);
            end
        }
    };
end;