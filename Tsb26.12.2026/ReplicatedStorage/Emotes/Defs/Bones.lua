-- ModuleScript: Bones
-- Path: ReplicatedStorage/Emotes/Defs/Bones

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local CollectionService = game:GetService("CollectionService");
local u1 = {
    FallDelay = 0.35,
    FallTime = 0.55,
    BreakTime = 0.9,
    StartSpeed = 0.15,
    Slowdown = 0.5,
    MinSpeed = 0.15,
    RebuildTravel = 0.5,
    RebuildStagger = 0.3,
    LastGap = 0.2,
    FlashBefore = 0.07
};

return function(p2, u3, p4, p5, p6, p7, p8) -- Line: 18
    -- upvalues: u1 (copy), CollectionService (copy), RunService (copy)
    return {
        Animation = 0,
        Looped = false,
        HideWeapon = true,
        Stun = "Freeze",

        Startup = function(u9, p10, p11, p12, u13) -- Line: 25, Name: Startup
            -- upvalues: u3 (copy), u1 (ref), CollectionService (ref), RunService (ref)
            local u14 = u3:FindFirstChildOfClass("Humanoid");

            if not u14 then
                return;
            end;

            local ServerTimeNow = workspace:GetServerTimeNow();
            local Accessory = Instance.new("Accessory");
            Accessory.Name = "#EmoteHolder_" .. math.random(1, 100000);
            Accessory:SetAttribute("EmoteProperty", true);
            Accessory:SetAttribute("StartedAt", ServerTimeNow);
            Accessory:SetAttribute("Seed", math.random(1, 1000000));
            Accessory:SetAttribute("Phase", "Fall");

            for i, v in u1 do
                Accessory:SetAttribute(i, v);
            end;

            CollectionService:AddTag(Accessory, "BonesEmote");
            table.insert(u9, Accessory);
            Accessory.Parent = u3;
            table.insert(u9, u14.Died:Once(function() -- Line: 44
                -- upvalues: u13 (copy)
                u13();
            end));
            local u15 = ServerTimeNow + u1.FallDelay + u1.FallTime / math.max(u1.StartSpeed, u1.MinSpeed);
            local u16 = u1.RebuildStagger + u1.LastGap + u1.RebuildTravel;
            local u17 = nil;
            u17 = RunService.Heartbeat:Connect(function() -- Line: 51
                -- upvalues: Accessory (copy), u17 (ref), u15 (copy), u14 (copy), u9 (copy), u3 (ref), u16 (copy), u1 (ref)
                local ServerTimeNow2 = workspace:GetServerTimeNow();
                local Attribute = Accessory:GetAttribute("Phase");

                if not Accessory.Parent then
                    u17:Disconnect();

                    return;
                end;

                if Attribute == "Fall" and u15 <= ServerTimeNow2 then
                    Accessory:SetAttribute("Phase", "Collapsed");

                    return;
                end;

                if Attribute ~= "Collapsed" or (u15 + 0.6 > ServerTimeNow2 or u14.MoveDirection.Magnitude <= 0.1) then
                    if Attribute == "Rebuild" and Accessory:GetAttribute("RebuildAt") + u16 - u1.FlashBefore <= ServerTimeNow2 then
                        u17:Disconnect();
                        Accessory:SetAttribute("Phase", "Whole");
                        shared.cfolder({
                            Name = "CancelEmote",
                            Parent = u3
                        }, 0.1);
                    end;

                    return;
                end;

                Accessory:SetAttribute("RebuildAt", ServerTimeNow2);
                Accessory:SetAttribute("Phase", "Rebuild");
                table.insert(u9, shared.cfolder({
                    Name = "CanWalk",
                    Parent = u3
                }));
            end);
            table.insert(u9, u17);
        end
    };
end;