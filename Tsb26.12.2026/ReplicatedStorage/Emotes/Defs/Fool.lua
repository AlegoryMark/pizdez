-- ModuleScript: Fool
-- Path: ReplicatedStorage/Emotes/Defs/Fool

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local script = p1.script;

    return {
        HideWeapon = true,
        Animation = 15283197429,
        Looped = false,
        Stun = "Freeze",
        Sounds = {
            [0] = {
                SoundId = "rbxassetid://15283205480",
                Volume = 1.85,
                Looped = false
            },
            [0.01] = {
                SoundId = "rbxassetid://1842188443",
                Volume = 0.6,
                Looped = false
            },
            [6.62] = {
                SoundId = "rbxassetid://15283205587",
                Volume = 1.85,
                Looped = false
            }
        },

        Startup = function(p8, p9, p10) -- Line: 25, Name: Startup
            -- upvalues: script (copy), u2 (copy)
            for _, child in pairs(script.Revolvers:GetChildren()) do
                if child.Name == "Handle2" then
                    local v11 = child:Clone();
                    v11:SetAttribute("EmoteProperty", true);
                    table.insert(p8, v11);
                    p10[v11.Name] = v11;
                    local Handle = v11.Handle;
                    Handle:SetAttribute("EmoteProperty", true);
                    table.insert(p8, Handle);
                    p10.md = Handle;
                    Handle.C0 = CFrame.new(-0.0250015259, -0.999999762, 0.00322246552, 1, 0, 0, 0, 1, 0, 0, 0, 1);
                    Handle.C1 = CFrame.new(-0.0500030518, -0.0202150345, 0.0032453537, 1, 0, 0, 0, 1, 0, 0, 0, 1);
                    v11.Name = "Handle";
                    Handle.Part0 = u2["Right Arm"];
                    Handle.Part1 = v11;
                    Handle.Parent = u2["Right Arm"];
                    v11.Parent = u2;
                end;
            end;
        end,

        Keyframes = {
            ["end"] = function(p12) -- Line: 43
                p12.Handle2:Destroy();
            end
        }
    };
end;