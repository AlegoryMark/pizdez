-- ModuleScript: Spread
-- Path: ReplicatedStorage/Emotes/Defs/Spread

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;
    local props = p1.props;
    local ts = p1.ts;

    return {
        HideWeapon = true,
        Animation = 14056341330,
        Looped = false,
        Stun = "Slowed",
        Sounds = { {
                SoundId = "rbxassetid://14056281965",
                Volume = 3.5,
                Looped = false
            } },
        Keyframes = {
            gone = function(p8) -- Line: 15
                for _, v in pairs(p8) do
                    v:Destroy();
                end;
            end
        },

        Startup = function(p9, p10, p11) -- Line: 22, Name: Startup
            -- upvalues: ogsfx (copy), u2 (copy), ts (copy), props (copy)
            local v12 = ogsfx({
                SoundId = "rbxassetid://1837644729",
                Volume = 0,
                TimePosition = 1.1,
                Looped = false,
                Parent = u2.PrimaryPart
            });
            v12:SetAttribute("EmoteProperty", true);
            v12:Resume();
            ts:Create(v12, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Volume = 0.75
            }):Play();
            local v13 = props.Money.Handle:Clone();
            v13:SetAttribute("EmoteProperty", true);
            table.insert(p9, v13);
            p11.Handle = v13;
            local v14 = props.Money.M6D:Clone();
            v14:SetAttribute("EmoteProperty", true);
            table.insert(p9, v14);
            p11.md = v14;
            v14.Name = "Handle";
            v14.Part0 = u2["Left Arm"];
            v14.Part1 = v13;
            v14.Parent = u2["Left Arm"];
            v13.Parent = u2;
        end
    };
end;