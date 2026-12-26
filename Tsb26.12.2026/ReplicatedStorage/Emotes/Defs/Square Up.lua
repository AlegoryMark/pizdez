-- ModuleScript: Square Up
-- Path: ReplicatedStorage/Emotes/Defs/Square Up

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    return {
        Fix = true,
        HideWeapon = true,
        Animation = 95561134536060,
        Stun = "Slowed",
        Sounds = { {
                SoundId = "rbxassetid://72334795012520",
                Volume = 1,
                Looped = false
            } },
        Keyframes = {
            freeze = function(p8, p9, p10) -- Line: 13
                p10:AdjustSpeed(0);
            end,

            armsinvis = function() -- Line: 17
                -- upvalues: u2 (copy)
                for _, v in pairs({ "Left Arm", "Right Arm" }) do
                    local v11 = u2:FindFirstChild(v);

                    if v11 then
                        v11.Transparency = 1;
                    end;
                end;
            end,

            legsinvis = function() -- Line: 26
                -- upvalues: u2 (copy)
                for _, v in pairs({ "Left Leg", "Right Leg" }) do
                    local v12 = u2:FindFirstChild(v);

                    if v12 then
                        v12.Transparency = 1;
                    end;
                end;
            end
        },

        Startup = function(p13, p14, p15, p16, p17, p18) -- Line: 36, Name: Startup
            -- upvalues: u2 (copy)
            local shared_cfolder_ret = shared.cfolder({
                Name = "Freeze"
            }, 1.75);
            table.insert(p13, shared_cfolder_ret);
            shared_cfolder_ret:SetAttribute("DontInterrupt", true);
            shared_cfolder_ret:SetAttribute("NoStop", true);
            shared_cfolder_ret:SetAttribute("EmoteProperty", true);

            if p18 then
                p18:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 45
                    -- upvalues: u2 (ref)
                    shared.cfolder({
                        Name = "RestoreVisibility",
                        Parent = u2
                    }, 0.25);
                end);
            end;

            task.delay(0, function() -- Line: 52
                -- upvalues: shared_cfolder_ret (copy), u2 (ref)
                shared_cfolder_ret.Parent = u2;
            end);
        end
    };
end;