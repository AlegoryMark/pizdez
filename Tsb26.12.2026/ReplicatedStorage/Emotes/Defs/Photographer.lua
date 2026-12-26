-- ModuleScript: Photographer
-- Path: ReplicatedStorage/Emotes/Defs/Photographer

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");

return function(p1, u2, p3, p4, p5, p6, u7) -- Line: 10
    -- upvalues: Players (copy), RunService (copy)
    local script = p1.script;
    local u8 = nil;
    u8 = {
        Animation = 94025448952126,
        SwitchAnimation = 114608837451938,
        StandAnimation = 77277141020547,
        Looped = true,
        Ease = 0,
        HideWeapon = true,
        Stun = "Slowed",
        StunAttribute = 1.3,

        Startup = function(p9, u10) -- Line: 14, Name: Startup
            -- upvalues: u2 (copy), u7 (copy), u8 (ref), script (copy), Players (ref), RunService (ref)
            if not u2:FindFirstChildOfClass("Humanoid") then
                return;
            end;

            local u11 = u7(u8.SwitchAnimation);
            local u12 = u7(u8.StandAnimation);
            u11.Looped = false;
            u12.Looped = true;
            u11.Priority = Enum.AnimationPriority.Action2;
            u12.Priority = Enum.AnimationPriority.Action2;
            local v13 = u2:FindFirstChild("Right Arm");

            if v13 then
                local v14 = script.VFX.RealAssets.Photographer.Camera:Clone();
                v14.Name = "CameraProp";
                v14:SetAttribute("EmoteProperty", true);
                table.insert(p9, v14);
                local v15 = nil;
                local v16 = nil;

                for _, child in v14:GetChildren() do
                    if child:IsA("BasePart") and child.Name == "Handle" then
                        v16 = child;
                    elseif child:IsA("Motor6D") then
                        v15 = child;
                    end;
                end;

                v15:SetAttribute("EmoteProperty", true);
                table.insert(p9, v15);
                v15.Part0 = v13;
                v15.Part1 = v16;
                v15.Parent = v13;
                v14.Parent = u2;
            end;

            local Accessory = Instance.new("Accessory");
            Accessory.Name = "#EmoteHolder_" .. math.random(1, 100000);
            Accessory:SetAttribute("EmoteProperty", true);
            Accessory:SetAttribute("Shots", 0);
            local RemoteEvent = Instance.new("RemoteEvent");
            RemoteEvent.Name = "Zoom";
            RemoteEvent.Parent = Accessory;
            local RemoteEvent2 = Instance.new("RemoteEvent");
            RemoteEvent2.Name = "Picture";
            RemoteEvent2.Parent = Accessory;
            table.insert(p9, Accessory);
            Accessory.Destroying:Once(function() -- Line: 58
                -- upvalues: u11 (copy), u12 (copy)
                u11:Stop(0.35);
                u12:Stop(0.35);
            end);
            Accessory.Parent = u2;
            local u17 = "Walk";

            local function toWalk() -- Line: 65
                -- upvalues: u17 (ref), u11 (copy), u12 (copy), u10 (copy)
                u17 = "Walk";

                if u11.IsPlaying then
                    u11:Stop(0.35);
                end;

                if u12.IsPlaying then
                    u12:Stop(0.35);
                end;

                u10:AdjustWeight(1, 0.35);
            end;

            local function toSwitch() -- Line: 75
                -- upvalues: u17 (ref), u10 (copy), u11 (copy)
                u17 = "Switch";
                u10:AdjustWeight(0.001, 0.25);
                u11:Play(0.25, 1, 1);
            end;

            local function toStand() -- Line: 80
                -- upvalues: u17 (ref), u12 (copy), u11 (copy)
                u17 = "Stand";
                u12:Play(0.2, 1, 1);

                if u11.IsPlaying then
                    u11:Stop(0.2);
                end;
            end;

            local PlayerFromCharacter = Players:GetPlayerFromCharacter(u2);
            local u18 = (-1 / 0);
            RemoteEvent.OnServerEvent:Connect(function(p19, p20) -- Line: 90
                -- upvalues: PlayerFromCharacter (copy), u18 (ref), u17 (ref), u10 (copy), u11 (copy), u12 (copy)
                if p19 ~= PlayerFromCharacter or (type(p20) ~= "boolean" or os.clock() - u18 < 0.15) then
                    return;
                end;

                u18 = os.clock();

                if not p20 or u17 ~= "Walk" then
                    if not p20 and u17 ~= "Walk" then
                        u17 = "Walk";

                        if u11.IsPlaying then
                            u11:Stop(0.35);
                        end;

                        if u12.IsPlaying then
                            u12:Stop(0.35);
                        end;

                        u10:AdjustWeight(1, 0.35);
                    end;

                    return;
                end;

                u17 = "Switch";
                u10:AdjustWeight(0.001, 0.25);
                u11:Play(0.25, 1, 1);
            end);
            local u21 = (-1 / 0);
            RemoteEvent2.OnServerEvent:Connect(function(p22) -- Line: 102
                -- upvalues: PlayerFromCharacter (copy), u17 (ref), u21 (ref), Accessory (copy)
                if p22 ~= PlayerFromCharacter or (u17 == "Walk" or os.clock() - u21 < 0.27999999999999997) then
                    return;
                end;

                u21 = os.clock();
                Accessory:SetAttribute("Shots", (Accessory:GetAttribute("Shots") or 0) + 1);
            end);
            table.insert(p9, RunService.Heartbeat:Connect(function() -- Line: 109
                -- upvalues: u17 (ref), u11 (copy), u12 (copy)
                if u17 == "Switch" and not (u11.IsPlaying and (u11.Length <= 0 or u11.TimePosition < u11.Length - 0.2)) then
                    u17 = "Stand";
                    u12:Play(0.2, 1, 1);

                    if u11.IsPlaying then
                        u11:Stop(0.2);
                    end;
                end;
            end));
            game.ReplicatedStorage.Replication:FireAllClients({
                Type = "ReplicateEmoteVfx",
                vfxName = "Photographer",
                Character = u2,
                AnimSent = u8.Animation,
                RealBind = Accessory
            });
        end
    };

    return u8;
end;