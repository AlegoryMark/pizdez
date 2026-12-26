-- ModuleScript: Sisyphus
-- Path: ReplicatedStorage/Emotes/Defs/Sisyphus

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local CFrame_new_ret = CFrame.new(0.0214, 0.1301, -6.1544, 0, 0, -1, 0, 1, 0, 1, 0, 0);

return function(p1, u2, p3, p4, p5, p6, u7) -- Line: 9
    -- upvalues: CFrame_new_ret (copy), RunService (copy)
    local props = p1.props;
    local u8 = nil;
    u8 = {
        Animation = 76086606688128,
        WalkAnimation = 84982482448452,
        Looped = true,
        HideWeapon = true,
        Stun = "Slowed",
        StunAttribute = 2,

        Startup = function(p9, p10) -- Line: 13, Name: Startup
            -- upvalues: u2 (copy), u7 (copy), u8 (ref), props (copy), CFrame_new_ret (ref), RunService (ref)
            local u11 = u2:FindFirstChildOfClass("Humanoid");
            local HumanoidRootPart = u2:FindFirstChild("HumanoidRootPart");

            if not (u11 and HumanoidRootPart) then
                return;
            end;

            p10.Priority = Enum.AnimationPriority.Action;
            local u12 = u7(u8.WalkAnimation);
            u12.Looped = true;
            u12.Priority = Enum.AnimationPriority.Action2;
            local v13 = props.SisyphusBoulder:Clone();
            v13.Anchored = false;
            v13.CanCollide = false;
            v13.CanQuery = false;
            v13.CanTouch = false;
            v13.Massless = true;
            v13:SetAttribute("EmoteProperty", true);
            local Weld = Instance.new("Weld");
            Weld.Name = "Roll";
            Weld.Part0 = HumanoidRootPart;
            Weld.Part1 = v13;
            Weld.C0 = CFrame_new_ret;
            Weld.Parent = v13;
            table.insert(p9, v13);
            v13.CFrame = HumanoidRootPart.CFrame * CFrame_new_ret;
            v13.Parent = u2;
            local Accessory = Instance.new("Accessory");
            Accessory.Name = "#EmoteHolder_" .. math.random(1, 100000);
            Accessory:SetAttribute("EmoteProperty", true);
            table.insert(p9, Accessory);
            Accessory.Destroying:Once(function() -- Line: 45
                -- upvalues: u12 (copy)
                if u12.IsPlaying then
                    u12:Stop(0.25);
                end;
            end);
            Accessory.Parent = u2;
            local u14 = false;
            local u15 = nil;
            table.insert(p9, RunService.Heartbeat:Connect(function() -- Line: 53
                -- upvalues: u11 (copy), u15 (ref), u14 (ref), u12 (copy)
                if u11.MoveDirection.Magnitude > 0.1 then
                    u15 = nil;

                    if not u14 then
                        u14 = true;
                        u12:Play(0.2, 1, 1);
                    end;
                elseif u14 then
                    u15 = u15 or os.clock();

                    if os.clock() - u15 >= 0.1 then
                        u14 = false;
                        u12:Stop(0.25);
                    end;
                end;
            end));
            game.ReplicatedStorage.Replication:FireAllClients({
                Type = "ReplicateEmoteVfx",
                vfxName = "Sisyphus",
                AnimSent = 76086606688128,
                Character = u2,
                RealBind = Accessory
            });
        end
    };

    return u8;
end;