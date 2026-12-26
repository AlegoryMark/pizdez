-- ModuleScript: Lifeform
-- Path: ReplicatedStorage/Emotes/Defs/Lifeform

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, u4, p5, u6, p7) -- Line: 1
    local script = p1.script;
    local clean = p1.clean;
    local cs = p1.cs;
    local u8 = nil;
    u8 = {
        Animation = 71308731679724,
        Stun = "Freeze",
        Limited = true,
        Preview = 76084431152851,
        Sounds = {},

        Startup = function(p9, p10, p11, p12, p13) -- Line: 14, Name: Startup
            -- upvalues: clean (copy), u2 (copy), u6 (copy), cs (copy), u4 (copy), u3 (copy), script (copy), u8 (ref)
            clean(u2, u6);

            if p13 and p13.interrupted then
                return;
            end;

            for _, descendant in ipairs(u2:GetDescendants()) do
                if descendant:GetAttribute("LifeformPiece") then
                    descendant:Destroy();
                end;
            end;

            local Accessory = Instance.new("Accessory");
            Accessory.Name = "#EmoteHolder_" .. math.random(1, 100000);
            Accessory.Parent = u2;
            cs:AddTag(Accessory, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            game.ReplicatedStorage.Replication:FireAllClients({
                Type = "ReplicateEmoteVfx",
                vfxName = "Lifeform",
                AnimSent = 71308731679724,
                Character = u2,
                RealBind = Accessory
            });
            local u14 = u2;
            local PrimaryPart = u2.PrimaryPart;
            u2:FindFirstChild("Head");
            local u15 = u2["Left Arm"];
            local u16 = u2["Right Arm"];
            local Lifeformassets = script.Lifeformassets;
            local u17 = Lifeformassets.Mask:Clone();
            u17:SetAttribute("EmoteEffect", true);
            u17:SetAttribute("EmoteAura", u6);
            u17:SetAttribute("LifeformPiece", true);
            u17.Parent = u14;
            local u18 = u17:FindFirstChildOfClass("Motor6D");
            u18:SetAttribute("EmoteEffect", true);
            u18.Part0 = u2.PrimaryPart;
            u18.Parent = u2.PrimaryPart;
            u18.Part1 = u17.Mask;
            local u19 = false;
            local u20 = nil;

            local function u37(p21) -- Line: 65
                -- upvalues: Accessory (copy), u19 (ref), u17 (copy), u20 (ref), u18 (copy), Lifeformassets (copy), u6 (ref), u14 (copy), u2 (ref), script (ref), PrimaryPart (copy), u15 (copy), u16 (copy)
                if not (Accessory and (Accessory.Parent or p21)) then
                    return;
                end;

                if u19 then
                    return;
                end;

                u19 = true;

                if not u17.Parent then
                    return;
                end;

                if u20 then
                    u20:Disconnect();
                end;

                if u17 and u17.Parent then
                    u17:Destroy();
                end;

                if u18 and u18.Parent then
                    u18:Destroy();
                end;

                local v22 = Lifeformassets.Mask:Clone();
                v22:SetAttribute("EmoteEffect", true);
                v22:SetAttribute("EmoteAura", u6);
                v22:SetAttribute("LifeformPiece", true);
                v22.Parent = u14;
                local v23 = v22:FindFirstChildOfClass("Motor6D");
                v23:SetAttribute("EmoteEffect", true);
                v23:SetAttribute("EmoteAura", u6);
                v23:SetAttribute("LifeformPiece", true);
                v23.Parent = u2.Head;
                v23.Part0 = u2.Head;
                v23.Part1 = v22.Mask;
                v23.CurrentAngle = 0;
                v23.C0 = CFrame.new(0, 0.025, -0.513);
                local shared_sfx_ret = shared.sfx({
                    SoundId = "rbxassetid://123572830176617",
                    Volume = 0.04,
                    RollOffMaxDistance = 30,
                    PlaybackSpeed = 1,
                    Looped = true,
                    Parent = v22.Mask
                });
                shared_sfx_ret:Play();
                local shared_sfx_ret2 = shared.sfx({
                    SoundId = "rbxassetid://81973993022826",
                    Volume = 0.35,
                    RollOffMaxDistance = 40,
                    PlaybackSpeed = 1.1,
                    Looped = true,
                    Parent = u2.Torso
                });
                shared_sfx_ret2:Play();

                for _, v in pairs({ shared_sfx_ret2, shared_sfx_ret }) do
                    v:SetAttribute("EmoteEffect", true);
                    v:SetAttribute("EmoteAura", u6);
                    v:SetAttribute("LifeformPiece", true);
                end;

                local function v25(p24) -- Line: 127
                    for _, child in pairs(p24:GetChildren()) do
                        if child:IsA("ParticleEmitter") then
                            child.Enabled = true;
                            child.Rate = child.Rate / 1.35;
                        end;
                    end;
                end;

                for _, descendant in pairs(v22:GetDescendants()) do
                    if descendant:IsA("Attachment") then
                        if tostring(descendant) == "eyeflare" then
                            v25(descendant);
                        elseif not descendant:FindFirstChild("glow") then
                            descendant:Destroy("");
                        end;
                    end;
                end;

                v23.CurrentAngle = 0;
                local lifeformaura = script.lifeformaura;
                local v26 = u2;
                local u27 = {};

                local function parent(p28, p29) -- Line: 160
                    -- upvalues: u6 (ref), u27 (copy), u2 (ref)
                    local v30 = p29[tostring(p28)];

                    if not v30 then
                        return;
                    end;

                    for _, child in pairs(p28:GetChildren()) do
                        local v31 = child:Clone();
                        v31.Parent = v30;
                        v31:SetAttribute("LimitedAura", true);
                        v31:SetAttribute("EmoteAura", u6);
                        v31:SetAttribute("LifeformPiece", true);

                        for _, descendant in pairs(v31:GetDescendants()) do
                            if (descendant:IsA("Trail") or descendant:IsA("Beam")) and (descendant.Attachment0 and descendant.Attachment1) then
                                u27[descendant] = {
                                    Attachment0 = descendant.Attachment0.CFrame,
                                    Attachment1 = descendant.Attachment1.CFrame
                                };
                            end;
                        end;
                    end;

                    if next(u27) then
                        for i, v in pairs(u27) do
                            local Attachment0 = v.Attachment0;
                            local Attachment1 = v.Attachment1;
                            local Parent = i.Parent.Parent;
                            local v32 = i;

                            for _, descendant in pairs(u2:GetDescendants()) do
                                if descendant:IsA("Attachment") then
                                    local Parent2 = descendant.Parent;

                                    if Parent2 and (Parent2:IsA("BasePart") and Parent2 == Parent) then
                                        local CFrame2 = descendant.CFrame;

                                        if CFrame2 == Attachment0 then
                                            v32.Attachment0 = descendant;
                                        elseif CFrame2 == Attachment1 then
                                            v32.Attachment1 = descendant;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                end;

                for _, child in pairs(lifeformaura:GetChildren()) do
                    local v33 = lifeformaura:FindFirstChild((tostring(child)));

                    if v33 then
                        parent(v33, v26);
                    end;
                end;

                local v34 = Lifeformassets.Blades:Clone();
                v34.Parent = u14;
                v34:PivotTo(PrimaryPart.CFrame * CFrame.new(0, -3, 0));
                local Weld = Instance.new("Weld");
                local v35 = v34["Arm.002"];
                Weld.Part0 = u15;
                Weld.Part1 = v35;
                Weld.Name = "Arm.002";
                Weld.C0 = CFrame.new(-0.38418591, 0.2967906, -0.00624084473, 1, 0, 0, 0, 1, 0, 0, 0, 1);
                Weld.Parent = u15;
                local Weld2 = Instance.new("Weld");
                local v36 = v34["Arm.001"];
                Weld2.Part0 = u16;
                Weld2.Part1 = v36;
                Weld2.Name = "Arm.001";
                Weld2.C0 = CFrame.new(0.384193301, 0.2967906, -0.00624084473, 1, 0, 0, 0, 1, 0, 0, 0, 1);
                Weld2.Parent = u16;

                for _, v in pairs({
                    v23,
                    Weld2,
                    Weld,
                    v34
                }) do
                    v:SetAttribute("EmoteEffect", true);
                    v:SetAttribute("EmoteAura", u6);
                    v:SetAttribute("LifeformPiece", true);
                end;
            end;

            function u8.EndState(p38) -- Line: 252
                -- upvalues: u37 (copy), u19 (ref), Accessory (copy)
                if p38 then
                    u37(true);
                else
                    u19 = true;
                end;

                Accessory:Destroy();
            end;

            task.delay(13, function() -- Line: 261
                -- upvalues: u19 (ref), u37 (copy)
                if not u19 then
                    u37();
                end;
            end);
            u20 = Accessory:GetPropertyChangedSignal("Parent"):Once(function() -- Line: 267
                -- upvalues: u37 (copy)
                u37(true);
            end);

            for _, v in pairs({ u18 }) do
                v:SetAttribute("EmoteEffect", true);
                v:SetAttribute("EmoteAura", u6);
                v:SetAttribute("LifeformPiece", true);
            end;
        end
    };

    return u8;
end;