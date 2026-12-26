-- ModuleScript: Bread
-- Path: ReplicatedStorage/Emotes/Defs/Bread

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;
    local props = p1.props;
    local ts = p1.ts;

    return {
        HideWeapon = true,
        Animation = 17121769642,
        Stun = "Slowed",
        Sounds = {},

        Startup = function(p8, p9, p10) -- Line: 9, Name: Startup
            -- upvalues: props (copy), u2 (copy), ogsfx (copy)
            p10.breads = {};
            local v11 = {
                Bread1 = CFrame.new(-0.9290413856506348, -0.3216838836669922, -0.9804582595825195, -1, 0, 0, 0, 1, 0, 0, 0, -1),
                Bread2 = CFrame.new(-0.9290413856506348, -0.41446352005004883, -0.9804582595825195, -1, 0, 0, 0, 1, 0, 0, 0, -1),
                Bread3 = CFrame.new(-0.9290413856506348, -0.5068368911743164, -0.9804582595825195, -1, 0, 0, 0, 1, 0, 0, 0, -1),
                Bread4 = CFrame.new(-0.9290413856506348, -0.599616527557373, -0.9804582595825195, -1, 0, 0, 0, 1, 0, 0, 0, -1)
            };

            for i, v in pairs(v11) do
                local v12 = props.Bread1:Clone();
                v12:SetAttribute("EmoteProperty", true);
                table.insert(p8, v12);
                p10.Handle = v12;
                v12.Name = i;
                local Motor6D = Instance.new("Motor6D");
                Motor6D:SetAttribute("EmoteProperty", true);
                table.insert(p8, Motor6D);
                p10.md = Motor6D;
                v12.Name = i;
                Motor6D.Part0 = u2.Torso;
                Motor6D.Part1 = v12;
                Motor6D.Parent = u2.Torso;
                Motor6D.C0 = v;
                v12.Parent = u2;
                table.insert(p10.breads, v12);
            end;

            ogsfx({
                SoundId = "rbxassetid://17121814784",
                Volume = 1,
                Parent = u2["Right Arm"]
            }):Play();
        end,

        Keyframes = {
            ["end"] = function(p13, p14) -- Line: 37
                -- upvalues: ts (copy)
                for _, v in pairs(p13.breads) do
                    for _, v2 in pairs({ v, v.Crust }) do
                        ts:Create(v2, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            Size = Vector3.new()
                        }):Play();
                    end;
                end;
            end
        }
    };
end;