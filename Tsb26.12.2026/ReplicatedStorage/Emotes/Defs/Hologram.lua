-- ModuleScript: Hologram
-- Path: ReplicatedStorage/Emotes/Defs/Hologram

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local cs = p1.cs;
    local props = p1.props;

    return {
        Animation = 15090734317,
        Looped = true,
        Stun = "Slowed",
        Sounds = { {
                SoundId = "rbxassetid://15090888419",
                Volume = 2.5,
                Looped = true
            } },

        Startup = function(p8, p9, p10) -- Line: 13, Name: Startup
            -- upvalues: props (copy), cs (copy), u2 (copy)
            for _, child in pairs(props.Hologram:GetChildren()) do
                if child:IsA("Model") then
                    local v11 = child:Clone();
                    table.insert(p8, v11);
                    cs:AddTag(v11, "emotestuff" .. u2.Name);

                    for _, child2 in pairs(v11:GetChildren()) do
                        child2:SetAttribute("EmoteProperty", true);
                        table.insert(p8, child2);
                        cs:AddTag(child2, "emotestuff" .. u2.Name);
                        local v12 = props.Hologram:FindFirstChild(child2.Name);
                        child2.Material = Enum.Material.Glass;
                        child2:SetAttribute("Exempt", true);
                        child2.Transparency = 0.25;
                        child2.Size = Vector3.new(1.2, 1.15, 0);
                        child2.Parent = workspace.Thrown;

                        if v12 then
                            local v13 = v12:Clone();
                            table.insert(p8, v13);
                            v13:SetAttribute("EmoteProperty", true);
                            v13.Part0 = u2.PrimaryPart;
                            v13.Part1 = child2;
                            v13.Parent = u2.PrimaryPart;
                            local v14 = { 15090670461, 15090671388, 15090674168, 15090675904, 15090677327, 15090678837, 15090680066, 15090681663 };
                            local v15 = v14[math.random(#v14)];
                            local v16 = child2;

                            for i = 1, 2 do
                                local Decal = Instance.new("Decal");
                                Decal.Color3 = Color3.fromRGB(450, 450, 450);
                                Decal.Transparency = 0.35;
                                Decal.Texture = "rbxthumb://type=Asset&id=" .. v15 .. "&w=420&h=420";
                                Decal.Face = i == 1 and Enum.NormalId.Front or Enum.NormalId.Back;
                                Decal.Parent = v16;
                                local _ = i;
                            end;
                        end;
                    end;

                    v11:SetAttribute("EmoteProperty", true);
                    v11.Parent = u2;
                end;
            end;
        end
    };
end;