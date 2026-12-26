-- ModuleScript: Weight
-- Path: ReplicatedStorage/Emotes/Defs/Weight

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;
    local props = p1.props;

    return {
        HideWeapon = true,
        Animation = 15674270929,
        Looped = false,
        Stun = "Freeze",
        Keyframes = {
            freeze = function(p8, p9, p10) -- Line: 6
                p10:AdjustSpeed(0);
            end
        },

        Startup = function(p11, p12, p13) -- Line: 11, Name: Startup
            -- upvalues: props (copy), u2 (copy), ogsfx (copy)
            local v14 = props.Weight:Clone();
            v14:SetAttribute("EmoteProperty", true);
            table.insert(p11, v14);
            p13.Handle = v14;
            local v15 = v14:FindFirstChildOfClass("Motor6D");
            v15:SetAttribute("EmoteProperty", true);
            table.insert(p11, v15);
            p13.md = v15;
            v15.Part0 = u2["Left Arm"];
            v15.Part1 = v14.Handle;
            v15.Name = "Handle";
            v15.Parent = u2["Left Arm"];
            v14.Parent = u2;
            ogsfx({
                SoundId = "rbxassetid://15674264465",
                Volume = 2,
                Parent = u2.Torso
            }):Play();
        end
    };
end;