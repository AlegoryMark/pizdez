-- ModuleScript: Bizarre Duo
-- Path: ReplicatedStorage/Emotes/Defs/Bizarre Duo

-- Decompiled with Potassium's decompiler.

return function(p1, p2, p3, u4, p5, p6, p7) -- Line: 1
    local script = p1.script;
    local ogsfx = p1.ogsfx;

    return {
        HideWeapon = true,
        Fix = true,
        Looped = true,
        Tag = "bizarreduo1",
        Animation = 109864108341281,
        AnimationTwo = 1,
        Stun = "Freeze",

        Startup = function(p8, p9, p10, p11) -- Line: 6, Name: Startup
            -- upvalues: u4 (copy)
            if u4 then
            end;
        end,

        Dual = {
            DoBoth = false,
            NoRotate = 0,
            Freeze = false,
            NoLook = true,
            Attach = true,
            RotateCheck = true,
            Dist = CFrame.new(3.75712967, 0, 0.85508728),

            Callback = function(u12, u13, u14, p15, p16, u17) -- Line: 20, Name: Callback
                -- upvalues: script (copy), ogsfx (copy)
                if u14.done then
                    return;
                end;

                u14.done = true;
                local AnimationPlayer = require(u12.CharacterHandler:WaitForChild("AnimationPlayer"));

                local function u19(p18) -- Line: 30
                    -- upvalues: AnimationPlayer (copy), u12 (copy)
                    return AnimationPlayer.playAnimation(u12:FindFirstChild("Humanoid"), p18);
                end;

                local AnimationPlayer2 = require(u13.CharacterHandler:WaitForChild("AnimationPlayer"));

                local function u21(p20) -- Line: 38
                    -- upvalues: AnimationPlayer2 (copy), u13 (copy)
                    return AnimationPlayer2.playAnimation(u13:FindFirstChild("Humanoid"), p20);
                end;

                local v22 = u21(114351492594331);
                v22.Priority = Enum.AnimationPriority.Action4;
                v22:AdjustWeight(1);
                v22:Play();
                table.insert(u14, v22);
                u19(109864108341281):AdjustWeight(0.01);
                u21(109864108341281):AdjustWeight(0.01);
                table.insert(u14, v22.Stopped:Once(function() -- Line: 50
                    -- upvalues: u21 (copy), u14 (copy), u19 (copy)
                    local v23 = u21(114307604981653);
                    table.insert(u14, v23);
                    v23:Play();
                    local v24 = u19(119026456567237);
                    table.insert(u14, v24);
                    v24:Play();
                end));
                local v25 = u19(136739918287439);
                v25.Priority = Enum.AnimationPriority.Action4;
                v25:AdjustWeight(1);
                v25:Play();
                table.insert(u14, v25);
                task.delay(0.917, function() -- Line: 63
                    -- upvalues: u17 (copy), u14 (copy), u13 (copy), script (ref)
                    if u17.interrupted then
                        return;
                    end;

                    local Attachment = Instance.new("Attachment");
                    Attachment:SetAttribute("EmoteProperty", true);
                    table.insert(u14, Attachment);
                    Attachment.Parent = u13["Right Arm"];
                    Attachment.Position = Vector3.new(0.5, -1, -0);

                    for _, child in pairs(script.FistTouch:GetChildren()) do
                        child:Clone().Parent = Attachment;
                    end;

                    for _, child in pairs(Attachment:GetChildren()) do
                        child:Emit(child:GetAttribute("EmitCount"));
                    end;
                end);
                task.delay(1.667, function() -- Line: 76
                    -- upvalues: u17 (copy), script (ref), u14 (copy), u13 (copy)
                    if u17.interrupted then
                        return;
                    end;

                    local v26 = script.Menacing:Clone();
                    v26:SetAttribute("EmoteProperty", true);
                    table.insert(u14, v26);
                    local Weld = Instance.new("Weld");
                    Weld.Part0 = u13.PrimaryPart;
                    Weld.Part1 = v26;
                    Weld.C0 = CFrame.new(1.75713348, 0.5, 1.35508728);
                    Weld.Parent = v26;
                    v26.Parent = u13;

                    for _, descendant in pairs(v26:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            descendant:Emit(descendant:GetAttribute("EmitCount"));
                        end;
                    end;
                end);
                local Attachment = Instance.new("Attachment");
                Attachment:SetAttribute("EmoteProperty", true);
                table.insert(u14, Attachment);
                Attachment.Parent = u13.PrimaryPart;
                Attachment.Position = Vector3.new(2.325, 0, 0.209);
                ogsfx({
                    SoundId = "rbxassetid://76338639500620",
                    Volume = 0.5,
                    Parent = Attachment
                }):Play();
            end
        }
    };
end;