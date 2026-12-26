-- ModuleScript: Smile
-- Path: ReplicatedStorage/Emotes/Defs/Smile

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local script = p1.script;
    local cs = p1.cs;
    local ogsfx = p1.ogsfx;
    local props = p1.props;
    local rnum = p1.rnum;

    return {
        HideWeapon = true,
        Animation = 15310466614,
        Looped = false,
        Stun = "Slowed",
        Sounds = {
            [2] = {
                SoundId = "rbxassetid://15310427179",
                Volume = 1.5,
                Looped = false
            },
            [0.8] = {
                SoundId = "rbxassetid://12981981352",
                Volume = 0.35
            },
            [0] = {
                SoundId = "rbxassetid://12982203916",
                Volume = 0.5
            }
        },

        Startup = function(p8, p9, p10) -- Line: 24, Name: Startup
            -- upvalues: ogsfx (copy), u2 (copy), props (copy)
            ogsfx({
                SoundId = "rbxassetid://7244593699",
                Volume = 0.75,
                Parent = u2.PrimaryPart
            }):Play();
            ogsfx({
                SoundId = "rbxassetid://13726870246",
                Volume = 0.75,
                Parent = u2.PrimaryPart
            }):Play();
            local v11 = props.Camera.Handle:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.camera = v11;
            local Handle = v11.Handle;
            Handle:SetAttribute("EmoteProperty", true);
            table.insert(p8, Handle);
            p10.md = Handle;
            v11.Name = "Handle";
            Handle.Name = "Handle";
            Handle.Part0 = u2["Left Arm"];
            Handle.Part1 = v11;
            Handle.Parent = u2["Left Arm"];
            v11.Parent = u2;
            local v12 = props.Camera.SmallHandle:Clone();
            v12:SetAttribute("EmoteProperty", true);
            table.insert(p8, v12);
            p10.picture = v12;
            local SmallHandle = v12.SmallHandle;
            SmallHandle:SetAttribute("EmoteProperty", true);
            table.insert(p8, SmallHandle);
            p10.md = SmallHandle;
            SmallHandle.Part0 = u2["Right Arm"];
            SmallHandle.Part1 = v12;
            SmallHandle.Parent = u2["Right Arm"];
            v12.Parent = u2;

            for _, descendant in pairs(p10.picture.Photo:GetDescendants()) do
                if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                    descendant.Transparency = 1;
                end;
            end;
        end,

        Keyframes = {
            flash = function(p13) -- Line: 61
                -- upvalues: cs (copy), u2 (copy), script (copy), rnum (copy)
                local Attachment = Instance.new("Attachment");
                cs:AddTag(Attachment, "emotestuff" .. u2.Name);
                Attachment.Parent = p13.camera.Camera["Camera Low"].Lends;
                game:GetService("Debris"):AddItem(Attachment, 5);
                local v14 = script.ImpactGlow:Clone();
                v14.Parent = Attachment;
                shared.resizeparticle(v14, rnum(1, 1.2));
                v14:Emit(1);
                shared.createlight({
                    Position = Attachment.WorldPosition,
                    Color = Color3.new(1, 1, 1),
                    Brightness = rnum(7, 10),
                    Fade = rnum(0.3, 0.5),
                    Range = rnum(10, 12)
                });
            end,

            visible = function(p15) -- Line: 80
                for _, descendant in pairs(p15.picture.Photo:GetDescendants()) do
                    if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                        descendant.Transparency = 0;
                    end;
                end;
            end,

            end1 = function(p16) -- Line: 88
                p16.camera:Destroy();
            end,

            end2 = function(p17) -- Line: 92
                p17.picture:Destroy();
            end
        }
    };
end;