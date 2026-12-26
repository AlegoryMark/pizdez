-- ModuleScript: Broccoli
-- Path: ReplicatedStorage/Emotes/Defs/Broccoli

-- Decompiled with Potassium's decompiler.

local u1 = CFrame.new(-0.0205, -1.0441, 0.1015) * CFrame.Angles(3.141592653589793, 0, 0);

return function(p2, u3, p4, p5, p6, p7, p8) -- Line: 3
    -- upvalues: u1 (copy)
    local Broccoli = p2.script.VFX.RealAssets.Broccoli;

    return {
        Animation = 132521031647759,
        Looped = false,
        HideWeapon = true,
        Stun = "Freeze",

        Startup = function(u9, p10) -- Line: 7, Name: Startup
            -- upvalues: u3 (copy), Broccoli (copy), u1 (ref)
            p10.Priority = Enum.AnimationPriority.Action4;
            local HumanoidRootPart = u3:FindFirstChild("HumanoidRootPart");
            local v11 = u3:FindFirstChild("Right Arm");

            if not (HumanoidRootPart and v11) then
                return;
            end;

            local function own(p12) -- Line: 13
                -- upvalues: u9 (copy)
                p12:SetAttribute("EmoteProperty", true);
                table.insert(u9, p12);
            end;

            local v13 = Broccoli.Chair:Clone();
            local PrimaryPart = v13.PrimaryPart;
            local Weld = Instance.new("Weld");
            Weld.Part0 = HumanoidRootPart;
            Weld.Part1 = PrimaryPart;
            Weld.C0 = PrimaryPart.CFrame;
            Weld.Parent = PrimaryPart;

            for _, child in v13:GetChildren() do
                child.CFrame = HumanoidRootPart.CFrame * child.CFrame;
            end;

            v13:SetAttribute("EmoteProperty", true);
            table.insert(u9, v13);
            v13.Parent = u3;
            local v14 = Broccoli.Plate:Clone();
            local Motor6D = Instance.new("Motor6D");
            Motor6D.Name = "Handle";
            local PrimaryPart2 = v14.PrimaryPart;
            Motor6D.Part0 = v11;
            Motor6D.Part1 = PrimaryPart2;
            Motor6D.C0 = u1;
            v14:PivotTo(v11.CFrame * Motor6D.C0);
            v14:SetAttribute("EmoteProperty", true);
            table.insert(u9, v14);
            Motor6D:SetAttribute("EmoteProperty", true);
            table.insert(u9, Motor6D);
            v14.Parent = u3;
            Motor6D.Parent = v11;
            local Accessory = Instance.new("Accessory");
            Accessory.Name = "#EmoteHolder_" .. math.random(1, 100000);
            Accessory:SetAttribute("EmoteProperty", true);
            table.insert(u9, Accessory);
            Accessory.Parent = u3;
            game.ReplicatedStorage.Replication:FireAllClients({
                Type = "ReplicateEmoteVfx",
                vfxName = "Broccoli",
                AnimSent = 132521031647759,
                Character = u3,
                RealBind = Accessory
            });
        end
    };
end;