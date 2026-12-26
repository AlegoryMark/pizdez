-- ModuleScript: Millionare
-- Path: ReplicatedStorage/Emotes/Defs/Millionare

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;
    local props = p1.props;
    local ts = p1.ts;

    return {
        HideWeapon = true,
        Animation = 14613239786,
        Looped = false,
        Stun = "Slowed",
        Sounds = { {
                SoundId = "rbxassetid://14613168242",
                Volume = 1,
                Looped = false
            } },

        Startup = function(p8, p9, p10) -- Line: 14, Name: Startup
            -- upvalues: props (copy), u2 (copy), ogsfx (copy), ts (copy)
            local v11 = props.Briefcase:Clone();
            p10.bb = v11;
            table.insert(p8, v11);
            v11:SetAttribute("EmoteProperty", true);
            local M6D = v11.M6D;
            table.insert(p8, M6D);
            M6D:SetAttribute("EmoteProperty", true);
            M6D.Part0 = u2.PrimaryPart;
            M6D.Part1 = v11.Root;
            M6D.Name = "Root";
            M6D.Parent = u2.PrimaryPart;
            v11.Parent = u2;
            local v12 = ogsfx({
                SoundId = "rbxassetid://9042544497",
                Volume = 0,
                TimePosition = 1.15,
                Looped = false,
                Parent = u2.PrimaryPart
            });
            v12:SetAttribute("EmoteProperty", true);
            v12:Resume();
            ts:Create(v12, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Volume = 0.3
            }):Play();
        end,

        Keyframes = {
            ["end"] = function(p13) -- Line: 41
                p13.bb:Destroy();
            end
        }
    };
end;