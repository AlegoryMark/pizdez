-- ModuleScript: Great Sun
-- Path: ReplicatedStorage/Emotes/Defs/Great Sun

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local script = p1.script;

    return {
        Animation = 136339287971184,
        Idle = 88169856864853,
        Looped = false,
        Stun = "Freeze",
        Sounds = { {
                SoundId = "rbxassetid://98894698386316",
                Volume = 1.2
            } },

        Startup = function(u8, p9, p10) -- Line: 15, Name: Startup
            -- upvalues: script (copy), u2 (copy)
            local function _(p11) -- Line: 16
                -- upvalues: u8 (copy)
                p11:SetAttribute("EmoteProperty", true);
                table.insert(u8, p11);
            end;

            local v12 = script.GreatSun.floorpart:Clone();
            v12.CFrame = u2:GetPivot() * CFrame.new(0, -2.9, 0);
            v12.Parent = workspace.Thrown;
            local v13 = script.GreatSun.cruelsun:Clone();
            v13.fx.PointLight.Brightness = 0;
            v13.fx.PointLight.Range = 0;
            v13.Size = Vector3.new(0, 0, 0);
            v13.CFrame = u2:GetPivot() * CFrame.new(-2.137481689453125, 10.601249694824219, 0.0050048828125);
            v13.Parent = workspace.Thrown;
            v13.Anchored = false;
            local Weld = Instance.new("Weld");
            Weld.Part0 = u2.PrimaryPart;
            Weld.Part1 = v13;
            Weld.C0 = CFrame.new(-2.137481689453125, 10.601249694824219, 0.0050048828125);
            Weld.Parent = v13;
            table.insert(u8, Weld);
            v12:SetAttribute("EmoteProperty", true);
            table.insert(u8, v12);
            v13:SetAttribute("EmoteProperty", true);
            table.insert(u8, v13);
            p10.Sun = v13;
            p10.Floor = v12;
        end,

        Keyframes = {
            startup = function(p14) -- Line: 43
                p14.Sun.SunLoop:Play();
                game:GetService("TweenService"):Create(p14.Sun.SunLoop, TweenInfo.new(1), {
                    Volume = 1
                }):Play();
                game:GetService("TweenService"):Create(p14.Sun, TweenInfo.new(1), {
                    Size = Vector3.new(11.403, 11.403, 11.403)
                }):Play();
                game:GetService("TweenService"):Create(p14.Sun.fx.PointLight, TweenInfo.new(1), {
                    Brightness = 4,
                    Range = 25
                }):Play();

                for _, descendant in pairs(p14.Sun:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        descendant.Enabled = true;
                    end;
                end;

                for _, descendant in pairs(p14.Floor:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        descendant.Enabled = true;
                    end;
                end;
            end
        }
    };
end;