-- ModuleScript: Fancy
-- Path: ReplicatedStorage/Emotes/Defs/Fancy

-- Decompiled with Potassium's decompiler.

local u1 = { {
        Name = "Black",
        Shirt = 101441170528931,
        Pants = 105892710920820
    }, {
        Name = "Brown",
        Shirt = 118558808596960,
        Pants = 119781643239504
    }, {
        Name = "Burgundy",
        Shirt = 102987100982712,
        Pants = 125158911068540
    }, {
        Name = "Cream",
        Shirt = 104959648276666,
        Pants = 85546775465509
    }, {
        Name = "Gray",
        Shirt = 113213576294924,
        Pants = 134310712823829
    }, {
        Name = "LightGray",
        Shirt = 122582927264959,
        Pants = 76039555607703
    }, {
        Name = "Navy",
        Shirt = 102233323632029,
        Pants = 129727119657198
    }, {
        Name = "Purple",
        Shirt = 78244992486175,
        Pants = 92735996552683
    }, {
        Name = "Red",
        Shirt = 73931772793149,
        Pants = 95684768800955
    }, {
        Name = "Tan",
        Shirt = 99771083122213,
        Pants = 134072550974202
    } };

return function(p2, u3, p4, p5, p6, p7, p8) -- Line: 16
    -- upvalues: u1 (copy)
    local script = p2.script;

    return {
        Animation = 81906086985094,
        Looped = true,
        HideWeapon = true,
        Stun = "Freeze",

        Startup = function(p9, p10) -- Line: 24, Name: Startup
            -- upvalues: u3 (copy), script (copy), u1 (ref)
            local HumanoidRootPart = u3:FindFirstChild("HumanoidRootPart");

            if not HumanoidRootPart then
                return;
            end;

            local v11 = script.VFX.RealAssets.Fancy.Chair:Clone();
            v11.Name = "FancyChair";
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p9, v11);
            local v12 = v11:FindFirstChildOfClass("Motor6D");
            v12:SetAttribute("EmoteProperty", true);
            table.insert(p9, v12);
            local v13 = nil;

            for _, child in v11:GetChildren() do
                if child:IsA("BasePart") and child.Name == "Handle" then
                    v13 = child;
                end;
            end;

            v12.Part0 = HumanoidRootPart;
            v12.Part1 = v13;
            v12.Parent = HumanoidRootPart;
            v11.Parent = u3;
            local u14 = {};
            local u15 = u3:FindFirstChildOfClass("Shirt");

            if not u15 then
                u15 = Instance.new("Shirt");
                u15.Parent = u3;
                table.insert(u14, u15);
            end;

            local u16 = u3:FindFirstChildOfClass("Pants");

            if not u16 then
                u16 = Instance.new("Pants");
                u16.Parent = u3;
                table.insert(u14, u16);
            end;

            local u17 = u3:FindFirstChildOfClass("ShirtGraphic");
            local ShirtTemplate = u15.ShirtTemplate;
            local PantsTemplate = u16.PantsTemplate;
            local u18;

            if u17 then
                u18 = u17.Graphic;
            else
                u18 = u17;
            end;

            if u17 then
                u17.Graphic = "";
            end;

            local Accessory = Instance.new("Accessory");
            Accessory.Name = "#EmoteHolder_" .. math.random(1, 100000);
            Accessory:SetAttribute("EmoteProperty", true);
            table.insert(p9, Accessory);
            local u19 = {};
            local v20 = {};

            for i = 1, 42 do
                local v21 = i;
                local v22;

                repeat
                    v22 = math.random(1, #u1);
                until #u1 < 2 or v22 ~= u19[v21 - 1] and (v21 < 42 or v22 ~= u19[1]);

                u19[v21] = v22;
                v20[v21] = u1[v22].Shirt .. "/" .. u1[v22].Pants;
            end;

            Accessory:SetAttribute("Order", table.concat(v20, ","));
            local u23 = 0;
            local u24 = (-1 / 0);

            local function change() -- Line: 83
                -- upvalues: u24 (ref), u23 (ref), u1 (ref), u19 (copy), u15 (ref), u16 (ref), Accessory (copy)
                if os.clock() - u24 < 0.3 then
                    return;
                end;

                u24 = os.clock();
                u23 = u23 + 1;
                local v25 = u1[u19[(u23 - 1) % 42 + 1]];
                u15.ShirtTemplate = "rbxassetid://" .. v25.Shirt;
                u16.PantsTemplate = "rbxassetid://" .. v25.Pants;
                Accessory:SetAttribute("Suit", v25.Name);
                Accessory:SetAttribute("Changes", u23);
            end;

            Accessory.Destroying:Once(function() -- Line: 96
                -- upvalues: u15 (ref), ShirtTemplate (copy), u16 (ref), PantsTemplate (copy), u17 (copy), u18 (copy), u14 (copy)
                if u15.Parent then
                    u15.ShirtTemplate = ShirtTemplate;
                end;

                if u16.Parent then
                    u16.PantsTemplate = PantsTemplate;
                end;

                if u17 and u17.Parent then
                    u17.Graphic = u18;
                end;

                for _, v in u14 do
                    v:Destroy();
                end;
            end);
            change();
            Accessory.Parent = u3;
            local MarkerReachedSignal = p10:GetMarkerReachedSignal("Change");
            table.insert(p9, MarkerReachedSignal:Connect(change));
            game.ReplicatedStorage.Replication:FireAllClients({
                Type = "ReplicateEmoteVfx",
                vfxName = "Fancy",
                AnimSent = 81906086985094,
                Character = u3,
                RealBind = Accessory
            });
        end
    };
end;