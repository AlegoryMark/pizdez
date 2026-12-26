-- ModuleScript: Eternal Seal
-- Path: ReplicatedStorage/Emotes/Defs/Eternal Seal

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, u4, p5, p6, p7) -- Line: 1
    local script = p1.script;
    local cs = p1.cs;
    local ogsfx = p1.ogsfx;
    local props = p1.props;
    local ts = p1.ts;

    return {
        Preview = 88190176825744,
        Animation = 100255267749203,
        HideWeapon = true,
        Limited = true,
        Stun = "Freeze",
        KillEmote = true,
        Sounds = { {
                SoundId = "rbxassetid://79605009444651",
                ParentTorso = true,
                Volume = 2
            } },
        Keyframes = {
            one = function(p8, p9, p10, p11) -- Line: 16
                p8.sound.Parent = p8.strings:FindFirstChild("1_001", true);
            end,

            two = function(p12, p13, p14, p15) -- Line: 20
                p12.sound.Parent = p12.realmp.RealmPrismPart;
            end
        },

        Startup = function(u16, p17, p18) -- Line: 25, Name: Startup
            -- upvalues: cs (copy), u4 (copy), u3 (copy), u2 (copy), script (copy), props (copy), ogsfx (copy), ts (copy)
            local function _(p19) -- Line: 26
                -- upvalues: u16 (copy), cs (ref), u4 (ref), u3 (ref), u2 (ref)
                p19:SetAttribute("EmoteProperty", true);
                table.insert(u16, p19);
                cs:AddTag(p19, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
                p19.Parent = workspace.Thrown;
            end;

            local u20 = script.PrisonRealmRig:Clone();
            u20:SetAttribute("EmoteProperty", true);
            table.insert(u16, u20);
            cs:AddTag(u20, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            u20.Parent = workspace.Thrown;
            local v21 = props.RealmPrism:Clone();
            v21:SetAttribute("EmoteProperty", true);
            table.insert(u16, v21);
            cs:AddTag(v21, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            v21.Parent = workspace.Thrown;
            local v22 = props.Strings:Clone();
            v22:SetAttribute("EmoteProperty", true);
            table.insert(u16, v22);
            cs:AddTag(v22, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            v22.Parent = workspace.Thrown;

            for _, v in pairs({ u20, v21, unpack(v22:GetChildren()) }) do
                v.PrimaryPart.Anchored = false;
                local Weld = Instance.new("Weld");
                Weld.Part0 = u2.PrimaryPart;
                Weld.Part1 = v.PrimaryPart;
                Weld.C0 = v:GetAttribute("Offset");
                Weld.Parent = v.PrimaryPart;
            end;

            p18.realmp = v21;
            p18.strings = v22;
            local v23 = ogsfx({
                SoundId = "rbxassetid://116434570262349",
                Volume = 2,
                Parent = u20:FindFirstChild("Bone_L", true)
            });
            p18.sound = v23;
            v23:Play();
            local Animation = Instance.new("Animation");
            Animation.AnimationId = "rbxassetid://132931842051377";
            local v24 = u20.AnimationController:LoadAnimation(Animation);
            v24:Play();
            table.insert(u16, v24);
            local Animation2 = Instance.new("Animation");
            Animation2.AnimationId = "rbxassetid://73313263538976";
            local v25 = v21.Humanoid:LoadAnimation(Animation2);
            v25:Play();
            table.insert(u16, v25);

            for i, v in pairs({ 115400109213203, 129152881643120, 116148929833466, 106613129685108, 85535076926939, 136688312702757 }) do
                local Animation3 = Instance.new("Animation");
                Animation3.AnimationId = "rbxassetid://" .. v;
                local v26 = v22["String" .. i].AnimationController:LoadAnimation(Animation3);
                v26:Play();
                table.insert(u16, v26);
            end;

            local Cube_2 = u20.Cube_2;
            local Cube_finals = u20.Cube_finals;
            local OPEN = u20.OPEN;
            local CIRCLE_001 = u20.CIRCLE_001;
            local Sphere_001 = u20.Sphere_001;
            local RealmPrismPart = v21.RealmPrismPart;
            local Eye_014 = v22.String4.Eye_014;
            local Cube_001 = v22.String2.Cube_001;
            local Cube_0012 = v22.String6.Cube_001;
            local Eye_0142 = v22.String6.Eye_014;
            local Eye_0143 = v22.String1.Eye_014;
            local Cube_0013 = v22.String3.Cube_001;
            local Cube_0014 = v22.String1.Cube_001;
            local Eye_0144 = v22.String2.Eye_014;
            local Eye_0145 = v22.String3.Eye_014;
            local Cube_0015 = v22.String4.Cube_001;
            local Cube_0016 = v22.String5.Cube_001;
            local Eye_0146 = v22.String5.Eye_014;
            local Talismanmesh = u20.Talismanmesh;
            task.delay(3.667, function() -- Line: 93
                -- upvalues: u20 (copy)
                if not u20.Parent then
                    return;
                end;

                u20.RootPart.PrismRootPart.Talisman.ParticleEmitter:Emit(1);
            end);
            RealmPrismPart.Transparency = 1;
            RealmPrismPart.Size = Vector3.new(0.01, 0.01, 0.01);
            Eye_014.Transparency = 1;
            Eye_014.Size = Vector3.new(0.01, 0.01, 0.01);
            Cube_001.Transparency = 1;
            Cube_001.Size = Vector3.new(0.01, 0.01, 0.01);
            Eye_0143.Transparency = 1;
            Eye_0143.Size = Vector3.new(0.01, 0.01, 0.01);
            Eye_0142.Transparency = 1;
            Cube_0013.Transparency = 1;
            Cube_0013.Size = Vector3.new(0.01, 0.01, 0.01);
            Eye_0146.Transparency = 1;
            Eye_0146.Size = Vector3.new(0.01, 0.01, 0.01);
            Cube_0012.Transparency = 1;
            Eye_0145.Transparency = 1;
            Eye_0145.Size = Vector3.new(0.01, 0.01, 0.01);
            Cube_0016.Transparency = 1;
            Cube_0016.Size = Vector3.new(0.01, 0.01, 0.01);
            Eye_0144.Transparency = 1;
            Eye_0144.Size = Vector3.new(0.01, 0.01, 0.01);
            Cube_0014.Transparency = 1;
            Cube_0014.Size = Vector3.new(0.01, 0.01, 0.01);
            Cube_0015.Transparency = 1;
            Cube_0015.Size = Vector3.new(0.01, 0.01, 0.01);
            OPEN.Transparency = 1;
            OPEN.Size = Vector3.new(1.1759775, 1.1805156, 0.5182548);
            Cube_finals.Transparency = 1;
            Cube_finals.Size = Vector3.new(1.5681943, 1.5681939, 0.40960672);
            Cube_2.Transparency = 1;
            Cube_2.Size = Vector3.new(1.5681942, 1.5681938, 0.66054153);
            Sphere_001.Transparency = 1;
            Sphere_001.Size = Vector3.new(0.54944634, 0.54944646, 0.54944646);
            CIRCLE_001.Transparency = 1;
            CIRCLE_001.Size = Vector3.new(0.4889227, 0.43917945, 0.20095001);
            RealmPrismPart.Size = Vector3.new(0.01, 0.01, 0.01);
            task.delay(9.15, function() -- Line: 134
                -- upvalues: ts (ref), RealmPrismPart (copy)
                ts:Create(RealmPrismPart, TweenInfo.new(0.01666666666666572, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Transparency = 0
                }):Play();
            end);
            task.delay(9.166666666666666, function() -- Line: 137
                -- upvalues: ts (ref), RealmPrismPart (copy)
                ts:Create(RealmPrismPart, TweenInfo.new(0.016666666666667496, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Size = Vector3.new(3.34, 3.312, 3.316)
                }):Play();
            end);
            task.delay(9.183333333333334, function() -- Line: 140
                -- upvalues: ts (ref), RealmPrismPart (copy)
                ts:Create(RealmPrismPart, TweenInfo.new(0.049999999999998934, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Size = Vector3.new(1.6697042, 1.6561147, 1.6576525)
                }):Play();
            end);
            task.delay(9.233333333333333, function() -- Line: 143
                -- upvalues: ts (ref), RealmPrismPart (copy)
                ts:Create(RealmPrismPart, TweenInfo.new(0.11666666666666714, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Size = Vector3.new(1.063, 2, 1.057)
                }):Play();
            end);
            task.delay(9.35, function() -- Line: 146
                -- upvalues: ts (ref), RealmPrismPart (copy)
                ts:Create(RealmPrismPart, TweenInfo.new(0.2833333333333332, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Size = Vector3.new(0.5, 0.5, 0.5)
                }):Play();
            end);
            task.delay(9.633333333333333, function() -- Line: 149
                -- upvalues: ts (ref), RealmPrismPart (copy)
                ts:Create(RealmPrismPart, TweenInfo.new(3.6500000000000004, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Transparency = 0
                }):Play();
            end);
            task.delay(13.283333333333333, function() -- Line: 152
                -- upvalues: ts (ref), RealmPrismPart (copy)
                ts:Create(RealmPrismPart, TweenInfo.new(0.016666666666667496, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Transparency = 1
                }):Play();
            end);
            task.delay(6.85, function() -- Line: 156
                -- upvalues: ts (ref), Eye_014 (copy), Cube_001 (copy), Eye_0143 (copy), Eye_0142 (copy), Cube_0013 (copy), Eye_0146 (copy), Cube_0012 (copy), Eye_0145 (copy), Cube_0016 (copy), Eye_0144 (copy), Cube_0014 (copy), Cube_0015 (copy)
                ts:Create(Eye_014, TweenInfo.new(0.016666666666666607, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Transparency = 0,
                    Size = Vector3.new(0.01, 0.01, 0.01)
                }):Play();
                ts:Create(Cube_001, TweenInfo.new(0.016666666666666607, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Transparency = 0,
                    Size = Vector3.new(0.01, 0.01, 0.01)
                }):Play();
                ts:Create(Eye_0143, TweenInfo.new(0.016666666666666607, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Transparency = 0,
                    Size = Vector3.new(0.01, 0.01, 0.01)
                }):Play();
                ts:Create(Eye_0142, TweenInfo.new(0.016666666666666607, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Transparency = 0,
                    Size = Vector3.new(0.01, 0.01, 0.01)
                }):Play();
                ts:Create(Cube_0013, TweenInfo.new(0.016666666666666607, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Transparency = 0,
                    Size = Vector3.new(0.01, 0.01, 0.01)
                }):Play();
                ts:Create(Eye_0146, TweenInfo.new(0.016666666666666607, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Transparency = 0,
                    Size = Vector3.new(0.01, 0.01, 0.01)
                }):Play();
                ts:Create(Cube_0012, TweenInfo.new(0.016666666666666607, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Transparency = 0,
                    Size = Vector3.new(0.01, 0.01, 0.01)
                }):Play();
                ts:Create(Eye_0145, TweenInfo.new(0.016666666666666607, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Transparency = 0,
                    Size = Vector3.new(0.01, 0.01, 0.01)
                }):Play();
                ts:Create(Cube_0016, TweenInfo.new(0.016666666666666607, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Transparency = 0,
                    Size = Vector3.new(0.01, 0.01, 0.01)
                }):Play();
                ts:Create(Eye_0144, TweenInfo.new(0.016666666666666607, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Transparency = 0,
                    Size = Vector3.new(0.01, 0.01, 0.01)
                }):Play();
                ts:Create(Cube_0014, TweenInfo.new(0.016666666666666607, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Transparency = 0,
                    Size = Vector3.new(0.01, 0.01, 0.01)
                }):Play();
                ts:Create(Cube_0015, TweenInfo.new(0.016666666666666607, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Transparency = 0,
                    Size = Vector3.new(0.01, 0.01, 0.01)
                }):Play();
            end);
            task.delay(6.866666666666666, function() -- Line: 170
                -- upvalues: ts (ref), Eye_014 (copy), Cube_001 (copy), Eye_0143 (copy), Eye_0142 (copy), Cube_0013 (copy), Eye_0146 (copy), Cube_0012 (copy), Eye_0145 (copy), Cube_0016 (copy), Eye_0144 (copy), Cube_0014 (copy), Cube_0015 (copy)
                ts:Create(Eye_014, TweenInfo.new(0.3166666666666673, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Size = Vector3.new(1.7093806, 1.6954684, 1.6970426)
                }):Play();
                ts:Create(Cube_001, TweenInfo.new(0.3166666666666673, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Size = Vector3.new(6.3459573, 0.60056186, 1.4169755)
                }):Play();
                ts:Create(Eye_0143, TweenInfo.new(0.3166666666666673, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Size = Vector3.new(1.7093806, 1.6954684, 1.6970426)
                }):Play();
                ts:Create(Eye_0142, TweenInfo.new(0.3166666666666673, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Size = Vector3.new(1.7093806, 1.6954684, 1.6970426)
                }):Play();
                ts:Create(Cube_0013, TweenInfo.new(0.3166666666666673, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Size = Vector3.new(6.3459573, 0.60056186, 1.4169755)
                }):Play();
                ts:Create(Eye_0146, TweenInfo.new(0.3166666666666673, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Size = Vector3.new(1.7093806, 1.6954684, 1.6970426)
                }):Play();
                ts:Create(Cube_0012, TweenInfo.new(0.3166666666666673, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Size = Vector3.new(6.3459573, 0.60056186, 1.4169755)
                }):Play();
                ts:Create(Eye_0145, TweenInfo.new(0.3166666666666673, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Size = Vector3.new(1.7093806, 1.6954684, 1.6970426)
                }):Play();
                ts:Create(Cube_0016, TweenInfo.new(0.3166666666666673, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Size = Vector3.new(6.3459573, 0.60056186, 1.4169755)
                }):Play();
                ts:Create(Eye_0144, TweenInfo.new(0.3166666666666673, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Size = Vector3.new(1.7093806, 1.6954684, 1.6970426)
                }):Play();
                ts:Create(Cube_0014, TweenInfo.new(0.3166666666666673, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Size = Vector3.new(6.3459573, 0.60056186, 1.4169755)
                }):Play();
                ts:Create(Cube_0015, TweenInfo.new(0.3166666666666673, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Size = Vector3.new(6.3459573, 0.60056186, 1.4169755)
                }):Play();
            end);
            task.delay(7.183333333333334, function() -- Line: 184
                -- upvalues: ts (ref), Eye_014 (copy), Cube_001 (copy), Eye_0143 (copy), Eye_0142 (copy), Cube_0013 (copy), Eye_0146 (copy), Cube_0012 (copy), Eye_0145 (copy), Cube_0016 (copy), Eye_0144 (copy), Cube_0014 (copy), Cube_0015 (copy)
                ts:Create(Eye_014, TweenInfo.new(1.916666666666666, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Size = Vector3.new(1.7093806, 1.6954684, 1.6970426)
                }):Play();
                ts:Create(Cube_001, TweenInfo.new(1.916666666666666, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Size = Vector3.new(6.3459573, 0.60056186, 1.4169755)
                }):Play();
                ts:Create(Eye_0143, TweenInfo.new(1.916666666666666, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Size = Vector3.new(1.7093806, 1.6954684, 1.6970426)
                }):Play();
                ts:Create(Eye_0142, TweenInfo.new(1.916666666666666, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Size = Vector3.new(1.7093806, 1.6954684, 1.6970426)
                }):Play();
                ts:Create(Cube_0013, TweenInfo.new(1.916666666666666, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Size = Vector3.new(6.3459573, 0.60056186, 1.4169755)
                }):Play();
                ts:Create(Eye_0146, TweenInfo.new(1.916666666666666, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Size = Vector3.new(1.7093806, 1.6954684, 1.6970426)
                }):Play();
                ts:Create(Cube_0012, TweenInfo.new(1.916666666666666, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Size = Vector3.new(6.3459573, 0.60056186, 1.4169755)
                }):Play();
                ts:Create(Eye_0145, TweenInfo.new(1.916666666666666, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Size = Vector3.new(1.7093806, 1.6954684, 1.6970426)
                }):Play();
                ts:Create(Cube_0016, TweenInfo.new(1.916666666666666, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Size = Vector3.new(6.3459573, 0.60056186, 1.4169755)
                }):Play();
                ts:Create(Eye_0144, TweenInfo.new(1.916666666666666, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Size = Vector3.new(1.7093806, 1.6954684, 1.6970426)
                }):Play();
                ts:Create(Cube_0014, TweenInfo.new(1.916666666666666, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Size = Vector3.new(6.3459573, 0.60056186, 1.4169755)
                }):Play();
                ts:Create(Cube_0015, TweenInfo.new(1.916666666666666, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Size = Vector3.new(6.3459573, 0.60056186, 1.4169755)
                }):Play();
            end);
            task.delay(9.1, function() -- Line: 198
                -- upvalues: ts (ref), Eye_014 (copy), Cube_001 (copy), Eye_0143 (copy), Eye_0142 (copy), Cube_0013 (copy), Eye_0146 (copy), Cube_0012 (copy), Eye_0145 (copy), Cube_0016 (copy), Eye_0144 (copy), Cube_0014 (copy), Cube_0015 (copy)
                ts:Create(Eye_014, TweenInfo.new(0.11666666666666714, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Transparency = 0
                }):Play();
                ts:Create(Cube_001, TweenInfo.new(0.11666666666666714, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Transparency = 0
                }):Play();
                ts:Create(Eye_0143, TweenInfo.new(0.11666666666666714, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Transparency = 0
                }):Play();
                ts:Create(Eye_0142, TweenInfo.new(0.11666666666666714, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Transparency = 0
                }):Play();
                ts:Create(Cube_0013, TweenInfo.new(0.11666666666666714, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Transparency = 0
                }):Play();
                ts:Create(Eye_0146, TweenInfo.new(0.11666666666666714, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Transparency = 0
                }):Play();
                ts:Create(Cube_0012, TweenInfo.new(0.11666666666666714, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Transparency = 0
                }):Play();
                ts:Create(Eye_0145, TweenInfo.new(0.11666666666666714, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Transparency = 0
                }):Play();
                ts:Create(Cube_0016, TweenInfo.new(0.11666666666666714, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Transparency = 0
                }):Play();
                ts:Create(Eye_0144, TweenInfo.new(0.11666666666666714, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Transparency = 0
                }):Play();
                ts:Create(Cube_0014, TweenInfo.new(0.11666666666666714, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Transparency = 0
                }):Play();
                ts:Create(Cube_0015, TweenInfo.new(0.11666666666666714, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Transparency = 0
                }):Play();
            end);
            task.delay(9.216666666666667, function() -- Line: 212
                -- upvalues: ts (ref), Eye_014 (copy), Cube_001 (copy), Eye_0143 (copy), Eye_0142 (copy), Cube_0013 (copy), Eye_0146 (copy), Cube_0012 (copy), Eye_0145 (copy), Cube_0016 (copy), Eye_0144 (copy), Cube_0014 (copy), Cube_0015 (copy)
                ts:Create(Eye_014, TweenInfo.new(0.01666666666666572, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Transparency = 1,
                    Size = Vector3.new(0.01, 0.01, 0.01)
                }):Play();
                ts:Create(Cube_001, TweenInfo.new(0.01666666666666572, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Transparency = 1,
                    Size = Vector3.new(0.01, 0.01, 0.01)
                }):Play();
                ts:Create(Eye_0143, TweenInfo.new(0.01666666666666572, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Transparency = 1,
                    Size = Vector3.new(0.01, 0.01, 0.01)
                }):Play();
                ts:Create(Eye_0142, TweenInfo.new(0.01666666666666572, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Transparency = 1,
                    Size = Vector3.new(0.01, 0.01, 0.01)
                }):Play();
                ts:Create(Cube_0013, TweenInfo.new(0.01666666666666572, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Transparency = 1,
                    Size = Vector3.new(0.01, 0.01, 0.01)
                }):Play();
                ts:Create(Eye_0146, TweenInfo.new(0.01666666666666572, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Transparency = 1,
                    Size = Vector3.new(0.01, 0.01, 0.01)
                }):Play();
                ts:Create(Cube_0012, TweenInfo.new(0.01666666666666572, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Transparency = 1,
                    Size = Vector3.new(0.01, 0.01, 0.01)
                }):Play();
                ts:Create(Eye_0145, TweenInfo.new(0.01666666666666572, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Transparency = 1,
                    Size = Vector3.new(0.01, 0.01, 0.01)
                }):Play();
                ts:Create(Cube_0016, TweenInfo.new(0.01666666666666572, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Transparency = 1,
                    Size = Vector3.new(0.01, 0.01, 0.01)
                }):Play();
                ts:Create(Eye_0144, TweenInfo.new(0.01666666666666572, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Transparency = 1,
                    Size = Vector3.new(0.01, 0.01, 0.01)
                }):Play();
                ts:Create(Cube_0014, TweenInfo.new(0.01666666666666572, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Transparency = 1,
                    Size = Vector3.new(0.01, 0.01, 0.01)
                }):Play();
                ts:Create(Cube_0015, TweenInfo.new(0.01666666666666572, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Transparency = 1,
                    Size = Vector3.new(0.01, 0.01, 0.01)
                }):Play();
            end);
            task.delay(0.4, function() -- Line: 226
                -- upvalues: ts (ref), OPEN (copy), Cube_finals (copy), Cube_2 (copy), Sphere_001 (copy), CIRCLE_001 (copy)
                ts:Create(OPEN, TweenInfo.new(0.016666666666666663, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Transparency = 0
                }):Play();
                ts:Create(Cube_finals, TweenInfo.new(0.016666666666666663, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Transparency = 0
                }):Play();
                ts:Create(Cube_2, TweenInfo.new(0.016666666666666663, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Transparency = 0
                }):Play();
                ts:Create(Sphere_001, TweenInfo.new(0.016666666666666663, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Transparency = 0
                }):Play();
                ts:Create(CIRCLE_001, TweenInfo.new(0.016666666666666663, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Transparency = 0
                }):Play();
            end);
            task.delay(0.4166666666666667, function() -- Line: 233
                -- upvalues: ts (ref), OPEN (copy), Cube_finals (copy), Cube_2 (copy), Sphere_001 (copy), CIRCLE_001 (copy)
                ts:Create(OPEN, TweenInfo.new(4.133333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Size = Vector3.new(1.1759775, 1.1805156, 0.5182548)
                }):Play();
                ts:Create(Cube_finals, TweenInfo.new(4.133333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Size = Vector3.new(1.5681943, 1.5681939, 0.40960672)
                }):Play();
                ts:Create(Cube_2, TweenInfo.new(4.133333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Size = Vector3.new(1.5681942, 1.5681938, 0.66054153)
                }):Play();
                ts:Create(Sphere_001, TweenInfo.new(4.133333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Size = Vector3.new(0.54944634, 0.54944646, 0.54944646)
                }):Play();
                ts:Create(CIRCLE_001, TweenInfo.new(4.133333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Size = Vector3.new(0.4889227, 0.43917945, 0.20095001)
                }):Play();
            end);
            task.delay(4.55, function() -- Line: 240
                -- upvalues: ts (ref), Talismanmesh (copy), OPEN (copy), Cube_finals (copy), Cube_2 (copy), Sphere_001 (copy), CIRCLE_001 (copy)
                ts:Create(Talismanmesh, TweenInfo.new(0.016666666666666607, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Transparency = 1
                }):Play();
                ts:Create(OPEN, TweenInfo.new(0.31666666666666643, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Size = Vector3.new(7.461335, 7.493675, 2.7742624)
                }):Play();
                ts:Create(Cube_finals, TweenInfo.new(0.31666666666666643, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Size = Vector3.new(10.256355, 10.256352, 2.0000129)
                }):Play();
                ts:Create(Cube_2, TweenInfo.new(0.31666666666666643, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Size = Vector3.new(10.256354, 10.256351, 3.7882278)
                }):Play();
                ts:Create(Sphere_001, TweenInfo.new(0.31666666666666643, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Size = Vector3.new(2.9965398, 2.9965405, 2.996541)
                }):Play();
                ts:Create(CIRCLE_001, TweenInfo.new(0.31666666666666643, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Size = Vector3.new(2.5652354, 2.2107546, 0.51308066)
                }):Play();
            end);
            task.delay(4.866666666666666, function() -- Line: 248
                -- upvalues: ts (ref), OPEN (copy), Cube_finals (copy), Cube_2 (copy), Sphere_001 (copy), CIRCLE_001 (copy)
                ts:Create(OPEN, TweenInfo.new(1.4500000000000002, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Size = Vector3.new(7.461335, 7.493675, 2.7742624)
                }):Play();
                ts:Create(Cube_finals, TweenInfo.new(1.4500000000000002, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Size = Vector3.new(10.256355, 10.256352, 2.0000129)
                }):Play();
                ts:Create(Cube_2, TweenInfo.new(1.4500000000000002, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Size = Vector3.new(10.256354, 10.256351, 3.7882278)
                }):Play();
                ts:Create(Sphere_001, TweenInfo.new(1.4500000000000002, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Size = Vector3.new(2.9965398, 2.9965405, 2.996541)
                }):Play();
                ts:Create(CIRCLE_001, TweenInfo.new(1.4500000000000002, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Size = Vector3.new(2.5652354, 2.2107546, 0.51308066)
                }):Play();
            end);
            task.delay(6.316666666666666, function() -- Line: 255
                -- upvalues: ts (ref), OPEN (copy), Cube_finals (copy), Cube_2 (copy), Sphere_001 (copy), CIRCLE_001 (copy)
                ts:Create(OPEN, TweenInfo.new(0.35000000000000053, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Transparency = 0,
                    Size = Vector3.new(0.1, 0.1, 0.1)
                }):Play();
                ts:Create(Cube_finals, TweenInfo.new(0.35000000000000053, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Transparency = 0,
                    Size = Vector3.new(0.1, 0.1, 0.1)
                }):Play();
                ts:Create(Cube_2, TweenInfo.new(0.35000000000000053, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Transparency = 0,
                    Size = Vector3.new(0.1, 0.1, 0.1)
                }):Play();
                ts:Create(Sphere_001, TweenInfo.new(0.35000000000000053, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Transparency = 0,
                    Size = Vector3.new(0.1, 0.1, 0.1)
                }):Play();
                ts:Create(CIRCLE_001, TweenInfo.new(0.35000000000000053, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Transparency = 0,
                    Size = Vector3.new(0.1, 0.1, 0.1)
                }):Play();
            end);
            task.delay(6.666666666666667, function() -- Line: 262
                -- upvalues: ts (ref), OPEN (copy), Cube_finals (copy), Cube_2 (copy), Sphere_001 (copy), CIRCLE_001 (copy)
                ts:Create(OPEN, TweenInfo.new(0.016666666666666607, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Transparency = 1
                }):Play();
                ts:Create(Cube_finals, TweenInfo.new(0.016666666666666607, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Transparency = 1
                }):Play();
                ts:Create(Cube_2, TweenInfo.new(0.016666666666666607, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Transparency = 1
                }):Play();
                ts:Create(Sphere_001, TweenInfo.new(0.016666666666666607, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Transparency = 1
                }):Play();
                ts:Create(CIRCLE_001, TweenInfo.new(0.016666666666666607, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Transparency = 1
                }):Play();
            end);
        end
    };
end;