-- ModuleScript: Pro Artist
-- Path: ReplicatedStorage/Emotes/Defs/Pro Artist

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, u4, p5, p6, p7) -- Line: 1
    local cs = p1.cs;
    local props = p1.props;

    return {
        Animation = 108591985511918,
        Idle = 135563445002852,
        HideWeapon = true,
        Stun = "Freeze",
        Sounds = { {
                SoundId = "rbxassetid://121117309929969",
                Volume = 2
            } },

        Startup = function(p8, p9, p10) -- Line: 12, Name: Startup
            -- upvalues: props (copy), cs (copy), u4 (copy), u3 (copy), u2 (copy)
            local v11 = props.Pencil:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            cs:AddTag(v11, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            local v12 = v11:FindFirstChildOfClass("Motor6D");
            v12:SetAttribute("EmoteProperty", true);
            table.insert(p8, v12);
            cs:AddTag(v12, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            v12.Part0 = u2.PrimaryPart;
            v12.Part1 = v11.Cylinder;
            v12.Parent = u2.PrimaryPart;
            v11.Parent = u2;
            local v13 = props.Paper:Clone();
            v13:SetAttribute("EmoteProperty", true);
            table.insert(p8, v13);
            cs:AddTag(v13, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            local v14 = v13:FindFirstChildOfClass("Motor6D");
            local Person = v13.Person;
            Person.Texture = "";
            Person.Transparency = 1;
            v14:SetAttribute("EmoteProperty", true);
            table.insert(p8, v14);
            cs:AddTag(v14, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            v14.Part0 = u2.PrimaryPart;
            v14.Part1 = v13;
            v14.Parent = u2.PrimaryPart;
            v13.Parent = u2;
            local PrimaryPart = u2.PrimaryPart;
            local v15 = 1000;
            local v16 = nil;

            for _, v in pairs(game.Players:GetPlayers()) do
                local Character = v.Character;

                if Character and (Character ~= u2 and Character.PrimaryPart) then
                    local Magnitude = (Character.PrimaryPart.Position - PrimaryPart.Position).Magnitude;

                    if Magnitude < v15 then
                        v16 = v;
                        v15 = Magnitude;
                    end;
                end;
            end;

            local v17 = v16 or game.Players:GetPlayerFromCharacter(u2);

            if v17 then
                Person.Texture = "rbxthumb://type=AvatarHeadShot&id=" .. v17.UserId .. "&w=420&h=420";
                game:GetService("TweenService"):Create(Person, TweenInfo.new(3), {
                    Transparency = 0
                }):Play();
            end;
        end
    };
end;