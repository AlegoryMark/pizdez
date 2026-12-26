-- ModuleScript: Spider
-- Path: ReplicatedStorage/Emotes/Defs/Spider

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local props = p1.props;

    return {
        HideWeapon = true,
        Animation = 84352551694194,
        Idle = 116556793266735,
        Stun = "Slowed",
        StunAttribute = 1,
        Sounds = {
            [0] = {
                SoundId = "rbxassetid://98010853317105",
                ParentTorso = true,
                Volume = 1
            },
            [1.25] = {
                SoundId = "rbxassetid://96737293385093",
                ParentTorso = true,
                Volume = 0.75,
                Looped = true
            }
        },

        Startup = function(p8, p9, p10) -- Line: 20, Name: Startup
            -- upvalues: u2 (copy), props (copy)
            local shared_cfolder_ret = shared.cfolder({
                Name = "Freeze"
            }, 1.25);
            table.insert(p8, shared_cfolder_ret);
            shared_cfolder_ret:SetAttribute("DontInterrupt", true);
            shared_cfolder_ret:SetAttribute("NoStop", true);
            shared_cfolder_ret:SetAttribute("EmoteProperty", true);
            task.delay(0, function() -- Line: 28
                -- upvalues: shared_cfolder_ret (copy), u2 (ref)
                shared_cfolder_ret.Parent = u2;
            end);
            local v11 = props["Left Arm2"]:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local v12 = v11:FindFirstChildOfClass("Motor6D");
            v12:SetAttribute("EmoteProperty", true);
            table.insert(p8, v12);
            p10.md = v12;
            v12.Part0 = u2.Torso;
            v12.Part1 = v11;
            v12.Parent = u2.Torso;
            v11.Parent = u2;
            local v13 = props["Right Arm2"]:Clone();
            v13:SetAttribute("EmoteProperty", true);
            table.insert(p8, v13);
            p10.Handle = v13;
            local v14 = v13:FindFirstChildOfClass("Motor6D");
            v14:SetAttribute("EmoteProperty", true);
            table.insert(p8, v14);
            p10.md = v14;
            v14.Part0 = u2.Torso;
            v14.Part1 = v13;
            v14.Parent = u2.Torso;
            v13.Parent = u2;

            for _, v in pairs({ v11, v13 }) do
                local Model = Instance.new("Model");
                Model:SetAttribute("EmoteProperty", true);
                table.insert(p8, Model);
                Instance.new("Humanoid").Parent = Model;
                local v15 = u2:FindFirstChild((string.sub(v.Name, 0, #v.Name - 1)));

                if v15 then
                    local v16 = v15:Clone();
                    v16:ClearAllChildren();
                    v16.Parent = Model;
                    local Weld = Instance.new("Weld");
                    Weld.Part0 = v;
                    Weld.Part1 = v16;
                    Weld.Parent = v16;
                end;

                for _, child in pairs(u2:GetChildren()) do
                    if child:IsA("BodyColors") or (child:IsA("Shirt") or child:IsA("CharacterMesh")) then
                        child:Clone().Parent = Model;
                    end;
                end;

                v.Transparency = 1;
                Model.Parent = u2;
            end;
        end,

        End = { 128242451039706, 3.417, {
                SoundId = "rbxassetid://136022219424831",
                Volume = 1
            } }
    };
end;