-- ModuleScript: Fancy Reading
-- Path: ReplicatedStorage/Emotes/Defs/Fancy Reading

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local props = p1.props;

    return {
        HideWeapon = true,
        Animation = 16583901798,
        Idle = 16583918087,
        Looped = false,
        Stun = "Slowed",
        Sounds = {
            [0] = {
                SoundId = "rbxassetid://16583992179",
                Volume = 1
            },
            [0.01] = {
                SoundId = "rbxassetid://9046455305",
                Volume = 0.4,
                Looped = true
            }
        },

        Startup = function(p8, p9, p10) -- Line: 19, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v11 = props.book:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            v11.Parent = u2;
            local LeftHandle = v11.LeftHandle;
            LeftHandle:SetAttribute("EmoteProperty", true);
            table.insert(p8, LeftHandle);
            LeftHandle.RootPart.Part0 = LeftHandle;
            LeftHandle.RootPart.Part1 = v11.RootPart;
            LeftHandle.Parent = u2;
            local v12 = props.monocle:Clone();
            v12:SetAttribute("EmoteProperty", true);
            table.insert(p8, v12);
            local m6d = v12.m6d;
            m6d:SetAttribute("EmoteProperty", true);
            table.insert(p8, m6d);
            m6d.Part0 = u2.Head;
            m6d.Part1 = v12["Meshes/monocle_Cylinder.002"];
            m6d.Name = "Meshes/monocle_Cylinder.002";
            m6d.Parent = u2.Head;
            v12.Parent = u2.Head;
            local m6d2 = v11.m6d;
            m6d2:SetAttribute("EmoteProperty", true);
            table.insert(p8, m6d2);
            m6d2.Name = "LeftHandle";
            m6d2.Part0 = u2["Left Arm"];
            m6d2.Part1 = LeftHandle;
            m6d2.Parent = u2["Left Arm"];
            v11.Parent = u2["Left Arm"];
        end
    };
end;