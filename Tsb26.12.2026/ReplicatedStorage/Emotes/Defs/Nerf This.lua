-- ModuleScript: Nerf This
-- Path: ReplicatedStorage/Emotes/Defs/Nerf This

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local props = p1.props;

    return {
        HideWeapon = true,
        Idle = 15502977193,
        Animation = 15502978256,
        Looped = false,
        Stun = "Slowed",
        Sounds = { {
                SoundId = "rbxassetid://15502973035",
                Volume = 1,
                Looped = false
            } },

        Startup = function(p8, p9, p10) -- Line: 13, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v11 = props.Clipboard.LeftHandle:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local LeftHandle = v11.LeftHandle;
            LeftHandle:SetAttribute("EmoteProperty", true);
            table.insert(p8, LeftHandle);
            p10.md = LeftHandle;
            LeftHandle.Part0 = u2["Left Arm"];
            LeftHandle.Part1 = v11;
            LeftHandle.Parent = u2["Left Arm"];
            v11:FindFirstChild("Decal", true).Texture = "rbxassetid://" .. ({ 15114667107, 15124465439, 15143528856, 15114672498, 15143529209, 15143528539, 16136325038 })[math.random(1, 7)];
            v11.Parent = u2;
            local v12 = props.Clipboard.RightHandle:Clone();
            v12:SetAttribute("EmoteProperty", true);
            table.insert(p8, v12);
            p10.Handle = v12;
            local RightHandle = v12.RightHandle;
            RightHandle:SetAttribute("EmoteProperty", true);
            table.insert(p8, RightHandle);
            p10.md = RightHandle;
            RightHandle.Part0 = u2["Right Arm"];
            RightHandle.Part1 = v12;
            RightHandle.Parent = u2["Right Arm"];
            v12.Parent = u2;
        end
    };
end;