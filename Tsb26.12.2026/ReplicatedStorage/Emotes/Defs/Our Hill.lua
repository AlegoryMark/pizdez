-- ModuleScript: Our Hill
-- Path: ReplicatedStorage/Emotes/Defs/Our Hill

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local cs = p1.cs;
    local props = p1.props;

    return {
        HideWeapon = true,
        Animation = 73523771913372,
        Stun = "Freeze",
        Sounds = { {
                SoundId = "rbxassetid://76078643902403",
                Volume = 1
            } },

        Startup = function(p8, p9, p10) -- Line: 12, Name: Startup
            -- upvalues: props (copy), cs (copy), u2 (copy)
            local v11 = props.Flag:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local Flag = v11.Flag.Flag;
            Flag:SetAttribute("EmoteProperty", true);
            cs:AddTag(Flag, "emotestuff" .. u2.Name);
            game:GetService("Debris"):AddItem(Flag, 7.5);
            p10.md = Flag;
            Flag.Part0 = u2.PrimaryPart;
            Flag.Part1 = v11.Flag;
            Flag.Parent = u2.PrimaryPart;
            v11.Parent = u2;
        end,

        Keyframes = {
            show = function(p12, p13, p14) -- Line: 22
                for _, child in pairs(p12.Handle:GetChildren()) do
                    child.Transparency = 0;
                end;
            end,

            place = function(p15, p16, p17) -- Line: 29
                -- upvalues: cs (copy), u2 (copy)
                table.remove(p16, table.find(p16, p15.Handle));
                local Handle = p15.Handle;
                cs:AddTag(Handle, "emotestuff" .. u2.Name);
                game:GetService("Debris"):AddItem(Handle, 10);
                p15.md:Destroy();

                for _, child in pairs(Handle:GetChildren()) do
                    child.Anchored = true;
                end;

                Handle.Parent = workspace.Thrown;
            end
        }
    };
end;