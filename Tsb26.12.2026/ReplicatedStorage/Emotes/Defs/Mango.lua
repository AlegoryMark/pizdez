-- ModuleScript: Mango
-- Path: ReplicatedStorage/Emotes/Defs/Mango

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;
    local props = p1.props;

    return {
        HideWeapon = true,
        Animation = 17269079177,
        Stun = "Slowed",
        Sounds = {},

        Startup = function(p8, p9, p10) -- Line: 9, Name: Startup
            -- upvalues: props (copy), u2 (copy), ogsfx (copy)
            local v11 = props.MangoFork:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local Fork2 = v11.Fork2;
            Fork2:SetAttribute("EmoteProperty", true);
            table.insert(p8, Fork2);
            p10.md = Fork2;
            Fork2.Part0 = u2["Right Arm"];
            Fork2.Part1 = v11.Fork;
            Fork2.Name = "Fork";
            Fork2.Parent = u2["Right Arm"];
            v11.Parent = u2;
            ogsfx({
                SoundId = "rbxassetid://17269071380",
                Volume = 1,
                Parent = v11.Fork
            }):Play();
        end,

        Keyframes = {
            dead = function(p12, p13, p14) -- Line: 26
                p12.Handle.Mango:Destroy();
                p12.Handle.mangopart:Destroy();
            end
        }
    };
end;