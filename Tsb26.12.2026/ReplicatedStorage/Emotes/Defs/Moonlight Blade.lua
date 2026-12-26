-- ModuleScript: Moonlight Blade
-- Path: ReplicatedStorage/Emotes/Defs/Moonlight Blade

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, u4, p5, p6, p7) -- Line: 1
    local cs = p1.cs;
    local props = p1.props;

    return {
        StunAttribute = 1.5,
        Animation = 128517914413709,
        Looped = false,
        Stun = "Slowed",
        Sounds = {
            [0] = {
                SoundId = "rbxassetid://131885679205734",
                Volume = 1.25
            },
            [6] = {
                SoundId = "rbxassetid://128405033807309",
                Volume = 1.25,
                Looped = true
            },
            [1] = {
                SoundId = "rbxassetid://120830407661030",
                Volume = 0.5,
                Looped = true
            }
        },

        Startup = function(p8, p9, p10) -- Line: 24, Name: Startup
            -- upvalues: props (copy), cs (copy), u4 (copy), u3 (copy), u2 (copy)
            local v11 = props.clonedsword:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            cs:AddTag(v11, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            local HandleM = v11.HandleM;
            HandleM:SetAttribute("EmoteProperty", true);
            table.insert(p8, HandleM);
            cs:AddTag(HandleM, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            HandleM.Part0 = u2["Right Arm"];
            HandleM.Part1 = v11.Handle;
            HandleM.Parent = u2["Right Arm"];
            HandleM.Name = "Handle";
            v11.Parent = u2;
        end,

        Keyframes = {
            swap = function() -- Line: 41
                -- upvalues: u2 (copy)
                local v12 = nil;

                for _, descendant in pairs(u2:GetDescendants()) do
                    if tostring(descendant) == "ice dagger" and descendant:IsA("BasePart") then
                        v12 = descendant;
                        break;
                    end;
                end;

                game:GetService("TweenService"):Create(v12, TweenInfo.new(0.35), {
                    Transparency = 0
                }):Play();

                if v12 and v12.Parent:IsA("MeshPart") then
                    game:GetService("TweenService"):Create(v12.Parent, TweenInfo.new(0.35), {
                        Transparency = 1
                    }):Play();
                end;
            end,

            swapback = function() -- Line: 58
                -- upvalues: u2 (copy)
                local v13 = nil;

                for _, descendant in pairs(u2:GetDescendants()) do
                    if tostring(descendant) == "ice dagger" and descendant:IsA("BasePart") then
                        v13 = descendant;
                        break;
                    end;
                end;

                game:GetService("TweenService"):Create(v13, TweenInfo.new(0.065), {
                    Transparency = 1
                }):Play();

                if v13 and v13.Parent:IsA("MeshPart") then
                    game:GetService("TweenService"):Create(v13.Parent, TweenInfo.new(0.065), {
                        Transparency = 0
                    }):Play();
                end;
            end
        }
    };
end;