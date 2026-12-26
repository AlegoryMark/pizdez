-- ModuleScript: Inner Rage
-- Path: ReplicatedStorage/Emotes/Defs/Inner Rage

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, u4, u5, u6, p7) -- Line: 1
    local script = p1.script;
    local clean = p1.clean;
    local cs = p1.cs;
    local hairIndex = p1.hairIndex;
    local ts = p1.ts;
    local u8 = nil;
    u8 = {
        Cooldown = 10,
        CanRotate = true,
        AuraEffect = true,
        Animation = 96993907314948,
        Preview = 104557346054564,
        Idle = 127234845846317,
        Limited = true,
        HideWeapon = true,
        CanColor = true,
        Stun = "Freeze",
        Sounds = { {
                SoundId = "rbxassetid://117425361961655",
                ParentTorso = true,
                Volume = 3
            } },
        End = { 117177504280717, 0.35, {} },

        Startup = function(p9, p10, p11) -- Line: 32, Name: Startup
            -- upvalues: clean (copy), u2 (copy), u6 (copy), u5 (copy), cs (copy), u4 (copy), u3 (copy), ts (copy), hairIndex (copy), script (copy), u8 (ref)
            clean(u2, u6);
            local u12 = u5:GetColor() or (math.random(1, 2) == 2 and Color3.fromRGB(1, 1, 1) or Color3.fromRGB(255, 255, 255));
            local Accessory = Instance.new("Accessory");
            Accessory.Name = "#EmoteHolder_" .. math.random(1, 100000);
            Accessory.Parent = u2;
            cs:AddTag(Accessory, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            game.ReplicatedStorage.Replication:FireAllClients({
                Type = "ReplicateEmoteVfx",
                vfxName = "Energy Explosion",
                AnimSent = 96993907314948,
                NoInsertion = true,
                Character = u2,
                RealBind = Accessory,
                Colour = u12
            });
            local u13 = {};
            local u14 = {};
            local u15 = {};
            local u16 = false;

            local function attach() -- Line: 61
                -- upvalues: u16 (ref), u2 (ref), u14 (copy), u13 (copy), ts (ref), u12 (ref), hairIndex (ref), u6 (ref), script (ref), u15 (copy)
                if not u16 then
                    u16 = true;
                    (function() -- Line: 66
                        -- upvalues: u2 (ref), u14 (ref), u13 (ref), ts (ref), u12 (ref), hairIndex (ref)
                        for _, child in pairs(u2.FakeHead:GetChildren()) do
                            if child:IsA("Accessory") and (child:FindFirstChild("Handle") and child:FindFirstChild("Handle"):FindFirstChild("HairAttachment")) then
                                local Handle = child:FindFirstChild("Handle");
                                table.insert(u14, Handle);

                                for _, child2 in pairs(Handle:GetChildren()) do
                                    if child2:IsA("SpecialMesh") then
                                        child2:SetAttribute("basetext", child2.TextureId);
                                    end;
                                end;
                            end;
                        end;

                        for _, v in pairs(u14) do
                            local v17 = v:Clone();
                            table.insert(u13, v17);
                            local Weld = Instance.new("Weld");
                            Weld.Part0 = v17;
                            Weld.Part1 = v;
                            Weld.Parent = v17;
                            v17.Parent = game.Workspace.Thrown;
                            v.Transparency = 1;
                            ts:Create(v, TweenInfo.new(0.25, Enum.EasingStyle.Sine), {
                                Transparency = 0
                            }):Play();
                            local v18 = v:FindFirstChildOfClass("SpecialMesh");

                            if v18 then
                                v18.TextureId = "";
                                local v19 = game.ReplicatedStorage.Resources.DeathEffect.Template:Clone();
                                v19.Color3 = Color3.new(u12.R * 5, u12.G * 5, u12.B * 5);
                                v19.Parent = v17;
                            end;
                        end;

                        hairIndex[u2] = {
                            hairs = u14,
                            destroy = u13
                        };
                        u2.Destroying:Once(function() -- Line: 104
                            -- upvalues: hairIndex (ref), u2 (ref), u13 (ref)
                            if hairIndex[u2] and hairIndex[u2].destroy == u13 then
                                hairIndex[u2] = nil;
                            end;
                        end);
                    end)();
                    local Folder = Instance.new("Folder");
                    Folder.Name = "InnerRageHolder";
                    Folder:SetAttribute("LimAura", true);
                    Folder:SetAttribute("EmoteEffect", true);
                    Folder:SetAttribute("EmoteAura", u6);
                    Folder.Parent = u2;
                    local v20 = {};

                    for _, child in pairs(script.AuraReal:GetChildren()) do
                        local v21 = child:Clone();
                        v21:SetAttribute("LimAura", true);
                        v21:SetAttribute("EmoteAura", u6);
                        table.insert(v20, v21);

                        if v21:IsA("Attachment") or v21:IsA("PointLight") then
                            v21.Parent = u2.PrimaryPart;
                        else
                            local Weld = Instance.new("Weld");
                            Weld.Part0 = u2.PrimaryPart;
                            Weld.Part1 = v21;
                            Weld.Parent = v21;
                        end;

                        for _, descendant in pairs(v21:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") or descendant:IsA("PointLight") then
                                descendant.Enabled = false;
                                table.insert(u15, descendant);
                                descendant:SetAttribute("LimitedAura", true);
                                descendant:SetAttribute("InnerRageAura", true);

                                if descendant:IsA("ParticleEmitter") or descendant:IsA("Beam") then
                                    descendant.Color = ColorSequence.new(Color3.new(u12.R, u12.G, u12.B));
                                end;

                                if descendant:IsA("PointLight") or (descendant:IsA("SpotLight") or descendant:IsA("SurfaceLight")) then
                                    descendant.Brightness = descendant.Brightness * 1.3;
                                    descendant.Color = Color3.new(u12.R * 1.3, u12.G * 1.3, u12.B * 1.3);
                                end;
                            end;
                        end;
                    end;
                end;
            end;

            local u22 = false;

            local function light() -- Line: 164
                -- upvalues: u22 (ref), u15 (copy)
                if u22 then
                    return;
                end;

                u22 = true;

                for _, v in pairs(u15) do
                    v.Enabled = true;
                end;
            end;

            function u8.EndState(p23) -- Line: 174
                -- upvalues: attach (copy), u22 (ref), u15 (copy), u16 (ref), Accessory (copy)
                if p23 then
                    attach();

                    if not u22 then
                        u22 = true;

                        for _, v in pairs(u15) do
                            v.Enabled = true;
                        end;
                    end;
                else
                    u16 = true;
                    u22 = true;
                end;

                Accessory:Destroy();
            end;

            task.delay(1.3, function() -- Line: 184
                -- upvalues: Accessory (copy), attach (copy)
                if Accessory.Parent then
                    attach();
                end;
            end);
            task.delay(5.3, function() -- Line: 190
                -- upvalues: Accessory (copy), u22 (ref), u15 (copy), u2 (ref)
                if not Accessory.Parent then
                    return;
                end;

                if not u22 then
                    u22 = true;

                    for _, v in pairs(u15) do
                        v.Enabled = true;
                    end;
                end;

                wait(0.05);

                for _, v in pairs(u2.Humanoid:GetPlayingAnimationTracks()) do
                    if v.Animation.AnimationId == "rbxassetid://127234845846317" then
                        v:Stop();
                    end;
                end;
            end);
        end
    };

    return u8;
end;