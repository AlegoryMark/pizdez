-- ModuleScript: Paw
-- Path: ReplicatedStorage/Emotes/Defs/Paw

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local mainFunction = p1.mainFunction;
    local props = p1.props;

    return {
        Animation = 129382978553796,
        CameraAnimation = 109868705538947,
        Looped = false,
        HideWeapon = true,
        Stun = "Freeze",
        NoRotate = true,
        KillEmote = true,
        Sounds = { {
                SoundId = "rbxassetid://71558913733194",
                ParentTorso = true,
                Volume = 1,
                Looped = false
            } },

        Startup = function(p8, u9, u10) -- Line: 20, Name: Startup
            -- upvalues: mainFunction (copy), props (copy), u2 (copy)
            u9.Priority = Enum.AnimationPriority.Action4;
            u10.PawProps = mainFunction({
                name = props.NewAssets.Paw.Name,
                char = u2,
                cleanup = p8
            });

            function u10.PawGloveClean() -- Line: 23
                -- upvalues: u10 (copy)
                for _, v in ipairs(u10.PawProps or {}) do
                    local v11 = v:IsA("Motor6D") and v:GetAttribute("Part1") or v.Name;

                    if v.Name == "Gloves Revisi" or (v11 == "GloveLeft" or v11 == "GloveRight") then
                        v:Destroy();
                    end;
                end;
            end;

            table.insert(p8, u9.KeyframeReached:Connect(function(p12) -- Line: 31
                -- upvalues: u10 (copy)
                if p12 == "GloveClean" then
                    u10.PawGloveClean();
                end;
            end));
            local Heartbeat = game:GetService("RunService").Heartbeat;
            table.insert(p8, Heartbeat:Connect(function() -- Line: 34
                -- upvalues: u2 (ref), u9 (copy)
                local v13 = u2:FindFirstChild("Gloves Revisi");

                if not v13 then
                    return;
                end;

                local v14 = u9.TimePosition * 60;
                local GloveLeft = v13:FindFirstChild("GloveLeft");
                local GloveRight = v13:FindFirstChild("GloveRight");

                if GloveLeft and v14 >= 184 then
                    GloveLeft.Transparency = 1;
                end;

                if GloveRight and v14 >= 242 then
                    GloveRight.Transparency = 1;
                end;
            end));
        end,

        Keyframes = {
            GloveClean = function(p15) -- Line: 44
                if p15.PawGloveClean then
                    p15.PawGloveClean();
                end;
            end
        }
    };
end;