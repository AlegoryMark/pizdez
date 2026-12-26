-- ModuleScript: You Alright?
-- Path: ReplicatedStorage/Emotes/Defs/You Alright_

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;
    local props = p1.props;

    return {
        HideWeapon = true,
        Animation = 14612894074,
        Looped = false,
        Stun = "Freeze",
        Sounds = { {
                SoundId = "rbxassetid://14612768785",
                Volume = 2,
                Looped = false
            } },

        Startup = function(p8, p9, p10) -- Line: 14, Name: Startup
            -- upvalues: props (copy), u2 (copy), ogsfx (copy)
            local v11 = props.basketball:Clone();
            p10.bb = v11;
            table.insert(p8, v11);
            v11:SetAttribute("EmoteProperty", true);
            local v12 = v11:FindFirstChildOfClass("Motor6D");
            table.insert(p8, v12);
            v12:SetAttribute("EmoteProperty", true);
            v12.Part0 = u2["Left Arm"];
            v12.Parent = u2["Left Arm"];
            v12.C0 = CFrame.new(-0.035, -1.542, -0.006);
            v12.Part1 = v11.Handle;
            v11.Parent = u2;
            ogsfx({
                SoundId = "rbxassetid://14612801058",
                Volume = 0.4,
                Parent = v11.Handle
            }):Play();
        end,

        Keyframes = {
            ["end"] = function(p13) -- Line: 35
                p13.bb:Destroy();
            end
        }
    };
end;