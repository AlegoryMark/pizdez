-- ModuleScript: I'll Win
-- Path: ReplicatedStorage/Emotes/Defs/I'll Win

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local script = p1.script;
    local createHand = p1.createHand;
    local ogsfx = p1.ogsfx;

    return {
        HideWeapon = true,
        Animation = 16039070113,
        Stun = "Freeze",
        Sounds = { {
                SoundId = "rbxassetid://16039057960",
                Volume = 1,
                Looped = false,
                ParentTorso = true
            } },

        Startup = function(p8, p9, p10) -- Line: 15, Name: Startup
            -- upvalues: createHand (copy), u2 (copy), script (copy)
            createHand("Left", p8, u2);
            local RThumb2 = createHand("Right", p8, u2):FindFirstChild("RThumb2", true);

            if RThumb2 then
                local v11 = script.QuickStar:Clone();
                v11.Parent = RThumb2;
                p10.p = v11;
            end;
        end,

        Keyframes = {
            star = function(p12, p13, p14) -- Line: 28
                -- upvalues: ogsfx (copy)
                if p12.p then
                    p12.p:Emit(1);
                    ogsfx({
                        SoundId = "rbxassetid://16039062716",
                        Volume = 0.75,
                        Parent = p12.p.Parent
                    }):Play();
                end;
            end
        }
    };
end;