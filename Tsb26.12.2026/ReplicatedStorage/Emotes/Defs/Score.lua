-- ModuleScript: Score
-- Path: ReplicatedStorage/Emotes/Defs/Score

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local cs = p1.cs;
    local props = p1.props;

    return {
        Animation = 14678167232,
        Looped = false,
        Stun = "Slowed",
        Sounds = { {
                SoundId = "rbxassetid://14678100852",
                Volume = 1.25,
                Looped = false
            } },
        Keyframes = {
            freeze = function(p8, p9, p10) -- Line: 14
                p10:AdjustSpeed(0);
            end,

            score = function(p11, p12, p13) -- Line: 18
                -- upvalues: cs (copy)
                local v14 = nil;

                for _, v in pairs(cs:GetTagged("notepad")) do
                    if v ~= p11.Handle and (v.pages.Position - p11.Handle.pages.Position).magnitude <= 25 then
                        local v15 = v:FindFirstChildWhichIsA("TextLabel", true);

                        if v15 then
                            v14 = v15.Text;
                        end;
                    end;
                end;

                local SurfaceGui = p11.Handle.pages.SurfaceGui;
                SurfaceGui.TextLabel.Text = v14 or math.random(-1, 10);
                SurfaceGui.Enabled = true;
            end
        },

        Startup = function(p16, p17, p18) -- Line: 34, Name: Startup
            -- upvalues: props (copy), cs (copy), u2 (copy)
            local v19 = props.Notepad.Model:Clone();
            v19:SetAttribute("EmoteProperty", true);
            table.insert(p16, v19);
            p18.Handle = v19;
            cs:AddTag(v19, "notepad");

            for _, child in pairs(props.Notepad:GetChildren()) do
                if child:IsA("Motor6D") then
                    local v20 = child:Clone();
                    v20:SetAttribute("EmoteProperty", true);
                    table.insert(p16, v20);
                    p18.md = v20;
                    v20.Part0 = u2["Left Arm"];
                    v20.Part1 = v19[child.Name];
                    v20.Parent = u2["Left Arm"];
                end;
            end;

            v19.Parent = u2;
        end
    };
end;