-- ModuleScript: Power Up
-- Path: ReplicatedStorage/Emotes/Defs/Power Up

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, p4, u5, p6, p7) -- Line: 1
    local script = p1.script;

    return {
        CanColor = true,
        Animation = 17292505729,
        Stun = "Freeze",
        Sounds = { {
                SoundId = "rbxassetid://17292499081",
                Volume = 1.25,
                ParentTorso = true
            } },
        Keyframes = {
            start = function(p8, p9, p10) -- Line: 14
                -- upvalues: script (copy), u3 (copy), u5 (copy), u2 (copy)
                local v11 = script.powerupaura.Attachment:Clone();
                v11:SetAttribute("EmoteProperty", true);
                table.insert(p9, v11);
                p8.att = v11;
                local v12 = u5:GetColor() or Color3.new(math.random(), math.random(), math.random());

                if u2.Name == "Weakest Dummy" then
                    v12 = ({
                        BrickColor.new("Bright red").Color,
                        BrickColor.new("Bright yellow").Color,
                        BrickColor.new("Electric blue").Color,
                        BrickColor.new("White").Color
                    })[math.random(1, 4)];
                end;

                for _, child in pairs(v11:GetChildren()) do
                    child.Color = ColorSequence.new(v12);
                end;

                v11.Parent = u2.PrimaryPart;
                v11.big:Emit(5);
                v11.ParticleEmitter.Enabled = true;
            end,

            ["end"] = function(p13, p14, p15) -- Line: 37
                p13.att.ParticleEmitter.Enabled = false;
            end
        }
    };
end;