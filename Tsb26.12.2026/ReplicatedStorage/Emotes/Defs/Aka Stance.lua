-- ModuleScript: Aka Stance
-- Path: ReplicatedStorage/Emotes/Defs/Aka Stance

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, u4, p5, p6, p7) -- Line: 1
    local script = p1.script;
    local cmshk = p1.cmshk;
    local cs = p1.cs;
    local ogsfx = p1.ogsfx;

    return {
        Idle = 118383042869348,
        Animation = 131177495882827,
        HideWeapon = true,
        Stun = "Freeze",
        Sounds = { {
                SoundId = "rbxassetid://81330852490415",
                Volume = 2
            } },
        Keyframes = {
            start = function(p8, p9, p10, p11, p12) -- Line: 19
                -- upvalues: cmshk (copy), u2 (copy), ogsfx (copy), script (copy), cs (copy), u4 (copy), u3 (copy)
                cmshk({ u2 }, 1);
                ogsfx({
                    SoundId = "rbxassetid://91565431637142",
                    Looped = true,
                    Volume = 0.5,
                    Parent = u2.Torso
                }):Play();
                local v13 = u2["Right Arm"];

                for i = 1, 2 do
                    local v14 = script.cursedEnergy2:Clone();
                    v14.Parent = u2;
                    v14:SetAttribute("EmoteProperty", true);
                    table.insert(p8, v14);
                    cs:AddTag(v14, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
                    local Weld = Instance.new("Weld");
                    Weld.Part0 = v13;
                    Weld.Part1 = v14;
                    Weld.Parent = v14;
                    Weld.C0 = CFrame.new(0, -1, 0);
                    v13 = u2["Left Arm"];
                    local _ = i;
                end;
            end
        }
    };
end;