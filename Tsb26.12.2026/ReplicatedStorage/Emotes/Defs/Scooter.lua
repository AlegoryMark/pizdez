-- ModuleScript: Scooter
-- Path: ReplicatedStorage/Emotes/Defs/Scooter

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;
    local props = p1.props;
    local rnum = p1.rnum;

    return {
        Infinite = true,
        Animation = 17292934579,
        Looped = true,
        Stun = "Slowed",
        Sounds = { {
                SoundId = "rbxassetid://17292925358",
                Volume = 0.1,
                Looped = true
            } },

        Startup = function(p8, p9, p10) -- Line: 13, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v11 = props.Scooter:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local Motor6D = v11.Motor6D;
            Motor6D:SetAttribute("EmoteProperty", true);
            table.insert(p8, Motor6D);
            p10.md = Motor6D;
            Motor6D.Part0 = u2.PrimaryPart;
            Motor6D.Part1 = v11.Base;
            Motor6D.Parent = u2.PrimaryPart;
            v11.Parent = u2;
            local v12 = u2:FindFirstChildOfClass("ForceField");
            local v13 = (workspace:GetAttribute("GameStarted") or not workspace:GetAttribute("RankedOnes")) and true or false;

            if v12 and v12:GetAttribute("Emote") then
                v13 = false;
            end;

            if v13 then
                local BodyVelocity = Instance.new("BodyVelocity");
                BodyVelocity:SetAttribute("EmoteProperty", true);
                table.insert(p8, BodyVelocity);
                p10.BV = BodyVelocity;
                BodyVelocity.Name = "moveme";
                BodyVelocity.MaxForce = Vector3.new(10000, 0, 10000);
                BodyVelocity:SetAttribute("Speed", 12);
                BodyVelocity:SetAttribute("Goto", 12);
                BodyVelocity:SetAttribute("RayCheck", true);
                BodyVelocity:SetAttribute("End", 1);
                BodyVelocity:SetAttribute("Fallout", 0.991);
                BodyVelocity.Parent = u2.PrimaryPart;
            end;
        end,

        Keyframes = {
            clap = function(u14) -- Line: 44, Name: clap
                -- upvalues: rnum (copy), ogsfx (copy), u2 (copy)
                task.delay(0.417, function() -- Line: 45
                    -- upvalues: u14 (copy), rnum (ref)
                    if u14.BV and u14.BV.Parent then
                        u14.BV:SetAttribute("Speed", 45 + rnum(-0.01, 0.01));
                    end;
                end);
                ogsfx({
                    SoundId = "rbxassetid://17292932603",
                    Volume = 0.3,
                    Parent = u2.PrimaryPart
                }):Play();
            end
        }
    };
end;