-- ModuleScript: Doom
-- Path: ReplicatedStorage/Emotes/Defs/Doom

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local props = p1.props;
    local createHand = p1.createHand;

    return {
        Animation = 94841075205052,
        Idle = 114807192089839,
        IdleLooped = true,
        IdleEase = 0.1,
        Looped = false,
        HideWeapon = true,
        Stun = "Slowed",
        Sounds = { {
                SoundId = "rbxassetid://117668400585979",
                ParentTorso = true,
                Volume = 0.5,
                Looped = true
            } },

        Startup = function(p8) -- Line: 15, Name: Startup
            -- upvalues: createHand (copy), u2 (copy), props (copy)
            for _, v in { "Left", "Right" } do
                local v9 = createHand(v, p8, u2)[v .. "HandleMain"];
                local m6d = v9.m6d;
                v9.Size = Vector3.new(1.006, v9.Size.Y, 1.006);
                m6d.C1 = CFrame.new(0, m6d.C1.Y, 0);
            end;

            local v10 = props.DoomMask:Clone();
            local Doom = v10.Doom;
            local Joint = v10.Joint;
            Joint.Name = "Doom";
            Joint.Part0 = u2["Right Arm"];
            Joint.Part1 = Doom;
            Joint.Parent = u2["Right Arm"];

            for _, v in { v10, Joint } do
                v:SetAttribute("EmoteProperty", true);
                table.insert(p8, v);
            end;

            v10.Parent = u2;
        end
    };
end;