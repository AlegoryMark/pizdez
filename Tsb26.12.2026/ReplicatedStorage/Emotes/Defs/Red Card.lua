-- ModuleScript: Red Card
-- Path: ReplicatedStorage/Emotes/Defs/Red Card

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, u4, p5, p6, p7) -- Line: 1
    local cs = p1.cs;
    local props = p1.props;
    local ts = p1.ts;

    return {
        Animation = 16591707771,
        HideWeapon = true,
        Stun = "Freeze",
        Sounds = {},

        Startup = function(p8, p9, p10) -- Line: 8, Name: Startup
            -- upvalues: props (copy), cs (copy), u4 (copy), u3 (copy), u2 (copy)
            local v11 = props.whistlecard:Clone();
            v11:SetAttribute("EmoteProperty", true);
            cs:AddTag(v11, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            local m6d = v11.m6d;
            m6d:SetAttribute("EmoteProperty", true);
            cs:AddTag(m6d, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            m6d.Part0 = u2["Left Arm"];
            m6d.Part1 = v11.Handle;
            m6d.Name = "Handle";
            m6d.Parent = u2["Left Arm"];
            v11.Parent = u2["Left Arm"];
            p10.whistle = v11.whistle;
            p10.card = v11.redcard;
        end,

        Keyframes = {
            whistle = function(p12, p13, p14) -- Line: 21
                -- upvalues: ts (copy)
                ts:Create(p12.whistle, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Size = Vector3.new()
                }):Play();
            end,

            card = function(p15, p16, p17) -- Line: 27
                -- upvalues: ts (copy)
                ts:Create(p15.card, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Size = Vector3.new()
                }):Play();
            end
        }
    };
end;