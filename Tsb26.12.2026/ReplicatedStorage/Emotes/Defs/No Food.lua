-- ModuleScript: No Food
-- Path: ReplicatedStorage/Emotes/Defs/No Food

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, u4, p5, p6, p7) -- Line: 1
    local cs = p1.cs;
    local props = p1.props;

    return {
        Animation = 78471208835198,
        HideWeapon = true,
        Stun = "Freeze",
        Sounds = { {
                SoundId = "rbxassetid://111126885447675",
                Volume = 1.35
            } },

        Startup = function(u8, p9, p10) -- Line: 12, Name: Startup
            -- upvalues: cs (copy), u4 (copy), u3 (copy), u2 (copy), props (copy)
            local function v12(p11) -- Line: 13
                -- upvalues: u8 (copy), cs (ref), u4 (ref), u3 (ref), u2 (ref)
                game.Debris:AddItem(p11, 10);
                p11:SetAttribute("EmoteProperty", true);
                table.insert(u8, p11);
                cs:AddTag(p11, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
                p11.Parent = workspace.Thrown;
            end;

            local u13 = props.Fridge:Clone();
            v12(u13);
            u13:SetPrimaryPartCFrame(u2.PrimaryPart.CFrame);
            shared.sfx({
                SoundId = "rbxassetid://78599170612031",
                Volume = 1.5,
                Parent = u13.PrimaryPart
            }):Play();
            local Weld = Instance.new("Weld");
            Weld.Parent = u13;
            Weld.Part0 = u2.PrimaryPart;
            Weld.Part1 = u13.PrimaryPart;
            Weld.C0 = CFrame.new(-0.0510409996, -0.0289990902, -7.0736084, 1, 0, 0, 0, 1, 0, 0, 0, 1);
            local Animation = Instance.new("Animation");
            Animation.AnimationId = "rbxassetid://103093875701281";
            game.Debris:AddItem(Animation, 5);
            u13.AnimationController:LoadAnimation(Animation):Play();
            local task_delay_ret = task.delay(3, function() -- Line: 45
                -- upvalues: u13 (copy), Weld (copy), u8 (copy)
                if u13 and u13.Parent then
                    game.Debris:AddItem(u13, 1.15);

                    if Weld and Weld.Parent then
                        Weld:Destroy("");
                    end;

                    u13:SetAttribute("EmoteProperty", false);
                    table.remove(u8, table.find(u8, u13));
                end;
            end);
            table.insert(u8, task_delay_ret);
        end
    };
end;