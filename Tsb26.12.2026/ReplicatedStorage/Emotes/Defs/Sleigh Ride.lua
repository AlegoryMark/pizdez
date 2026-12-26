-- ModuleScript: Sleigh Ride
-- Path: ReplicatedStorage/Emotes/Defs/Sleigh Ride

-- Decompiled with Potassium's decompiler.

local CollectionService = game:GetService("CollectionService");
local RunService = game:GetService("RunService");
local v1 = { 125883655307050, 72232429629328, 88827001123846, 77485885646123, 86946457219816, 129727033906201 };
local u2 = { {
        Name = "Driver",
        Animation = 116246873411249
    } };
local u3 = { -9, -12.5, -15, -18.5, -22, -24.5, -28 };
local u4 = { 3, 7, 11, 15, 19 };

for i = 1, 59 do
    u2[i + 1] = {
        Name = "Helper",
        Animation = v1[(i - 1) % #v1 + 1]
    };
    local _ = i;
end;

local function slotOf(p5) -- Line: 16
    -- upvalues: u3 (copy), u4 (copy)
    local v6 = (p5 - 1) // 2 % #u3 + 1;
    local v7 = u4[(p5 - 1) // (#u3 * 2) + 1] or u4[#u4];

    return CFrame.new(p5 % 2 == 1 == (v6 ~= 3) and v7 and v7 or -v7, 0, u3[v6]);
end;

local function front(p8) -- Line: 23
    -- upvalues: u2 (copy), slotOf (copy)
    local v9 = 0;
    local v10 = true;

    for i = 2, #u2 do
        local v11;

        if p8[i] or v10 then
            local Z = slotOf(i - 1).Z;
            v9 = math.min(v9, Z);

            if v10 then
                v10 = p8[i] ~= nil;
            end;

            v11 = i;
        else
            v11 = i;
        end;
    end;

    return Vector3.new(0, 2.5, v9);
end;

return function(p12, u13, u14, u15, p16, p17, p18) -- Line: 34
    -- upvalues: u2 (copy), front (copy), CollectionService (copy), slotOf (copy), RunService (copy)
    local u19 = nil;
    local u20 = false;

    local function changed(p21) -- Line: 42
        -- upvalues: u19 (ref), u20 (ref), u14 (copy)
        if not (u19 and u19.Parent) then
            return;
        end;

        u19:SetAttribute("Crew", p21);

        if p21 < 8 then
            u20 = false;

            return;
        end;

        if not u20 and u14 then
            u20 = true;
            game.ReplicatedStorage.Replication:FireClient(u14, {
                Effect = "Notification",
                Title = "SLEIGH RIDE",
                Text = "Your sleigh can fly now. Look up to climb and look down to land"
            });
        end;
    end;

    local u22 = nil;
    u22 = {
        Animation = 116246873411249,
        Looped = true,
        HideWeapon = true,
        Stun = "Slowed",
        StunAttribute = 1000,
        NoRotate = true,
        Multi = {
            Range = 110,
            Reach = 40,
            Ordered = true,
            Roles = u2,

            Label = function(p23) -- Line: 38, Name: label
                return p23 < 8 and "JOIN IN (" .. p23 .. "/" .. 8 .. ")" or "JOIN IN (" .. p23 .. ")";
            end,

            Changed = changed,
            Front = front
        },

        Startup = function(p24, p25, p26, p27, u28) -- Line: 76, Name: Startup
            -- upvalues: u13 (copy), u15 (copy), u19 (ref), CollectionService (ref), u22 (ref), slotOf (ref), u14 (copy), RunService (ref)
            local v29 = u13:FindFirstChildOfClass("Humanoid");
            local HumanoidRootPart = u13:FindFirstChild("HumanoidRootPart");

            if not (v29 and HumanoidRootPart) then
                return;
            end;

            local Accessory = Instance.new("Accessory");
            Accessory.Name = "#EmoteHolder_" .. math.random(1, 100000);
            Accessory:SetAttribute("EmoteProperty", true);
            Accessory:SetAttribute("SpawnedAt", workspace:GetServerTimeNow());
            table.insert(p24, Accessory);
            table.insert(p24, v29.Died:Once(function() -- Line: 88
                -- upvalues: u28 (copy)
                u28();
            end));

            if not u15 then
                Accessory:SetAttribute("Crew", 1);
                u19 = Accessory;
                local DoingEmote = u13:FindFirstChild("DoingEmote");

                if DoingEmote then
                    DoingEmote:SetAttribute("KeepOnJump", true);
                end;

                CollectionService:AddTag(Accessory, "SleighRide");
                Accessory.Parent = u13;

                return;
            end;

            local v30 = u22.MultiRole - 1;
            local u31 = slotOf(v30);
            local ObjectValue = Instance.new("ObjectValue");
            ObjectValue.Name = "Host";
            ObjectValue.Value = u15;
            ObjectValue.Parent = Accessory;
            Accessory:SetAttribute("Seat", v30);
            Accessory:SetAttribute("Slot", u31);
            CollectionService:AddTag(Accessory, "SleighRidePull");
            local u32 = {};

            local function ghost(p33) -- Line: 115
                -- upvalues: u32 (copy)
                if p33:IsA("BasePart") then
                    p33.CollisionGroup = "nocol";
                    table.insert(u32, p33);
                end;
            end;

            for _, descendant in u13:GetDescendants() do
                if descendant:IsA("BasePart") then
                    descendant.CollisionGroup = "nocol";
                    table.insert(u32, descendant);
                end;
            end;

            local u34 = u13.DescendantAdded:Connect(ghost);
            local u35;

            if u14 then
                u35 = nil;
            else
                u35 = RunService.Heartbeat:Connect(function() -- Line: 127
                    -- upvalues: u15 (ref), HumanoidRootPart (copy), u31 (copy)
                    local HumanoidRootPart2 = u15:FindFirstChild("HumanoidRootPart");

                    if HumanoidRootPart2 and HumanoidRootPart.Parent then
                        HumanoidRootPart.CFrame = HumanoidRootPart2.CFrame * u31;
                        HumanoidRootPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
                        HumanoidRootPart.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
                    end;
                end);
            end;

            local u36 = nil;
            u36 = Accessory.AncestryChanged:Connect(function() -- Line: 137
                -- upvalues: Accessory (copy), u36 (ref), u34 (copy), u35 (ref), u32 (copy)
                if Accessory:IsDescendantOf(workspace) then
                    return;
                end;

                u36:Disconnect();
                u34:Disconnect();

                if u35 then
                    u35:Disconnect();
                end;

                for _, v in u32 do
                    if v.CollisionGroup == "nocol" then
                        v.CollisionGroup = "playercol";
                    end;
                end;
            end);
            Accessory.Parent = u13;
        end
    };

    return u22;
end;