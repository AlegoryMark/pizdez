-- ModuleScript: Puppeteer
-- Path: ReplicatedStorage/Emotes/Defs/Puppeteer

-- Decompiled with Potassium's decompiler.

local CollectionService = game:GetService("CollectionService");
local Debris = game:GetService("Debris");

local function controlOf(p1) -- Line: 4
    for _, child in p1:GetChildren() do
        if child.Name == "PuppeteerControl" and child:GetAttribute("EmoteAura") then
            return child;
        end;
    end;
end;

return function(p2, u3, p4, p5, p6, u7, u8) -- Line: 12
    -- upvalues: controlOf (copy), CollectionService (copy), Debris (copy)
    local script = p2.script;

    return {
        Animation = 140409327160261,
        Idle = 93567750175564,
        Looped = false,
        HideWeapon = true,
        Stun = "Freeze",

        Startup = function(p9, p10, p11, p12, u13) -- Line: 21, Name: Startup
            -- upvalues: u3 (copy), controlOf (ref), u7 (copy), CollectionService (ref), script (copy), Debris (ref), u8 (copy)
            local v14 = u3:FindFirstChildOfClass("Humanoid");

            if not v14 then
                return;
            end;

            if not controlOf(u3) then
                local Folder = Instance.new("Folder");
                Folder.Name = "PuppeteerControl";
                Folder:SetAttribute("StartedAt", workspace:GetServerTimeNow());
                Folder:SetAttribute("EmoteAura", u7);
                CollectionService:AddTag(Folder, "PuppeteerControl");
                Folder.Parent = u3;
                local Aura = script.VFX.RealAssets.Puppeteer.Aura;
                local v15 = u3:FindFirstChild(Aura:GetAttribute("PartName") or "HumanoidRootPart");
                local u16;

                if v15 then
                    u16 = Aura:Clone();
                    u16.Name = "PuppeteerAura";
                    u16:SetAttribute("EmoteAura", u7);
                    u16.Parent = v15;
                else
                    u16 = nil;
                end;

                local u17 = v14.Died:Once(function() -- Line: 45
                    -- upvalues: Folder (copy), u16 (ref), Debris (ref)
                    Folder:Destroy();

                    if u16 then
                        for _, child in u16:GetChildren() do
                            if child:IsA("ParticleEmitter") then
                                child.Enabled = false;
                            end;
                        end;

                        Debris:AddItem(u16, 1.5);
                    end;
                end);
                Folder.Destroying:Once(function() -- Line: 56
                    -- upvalues: u17 (copy)
                    u17:Disconnect();
                end);
            end;

            local Accessory = Instance.new("Accessory");
            Accessory.Name = "#EmoteHolder_" .. math.random(1, 100000);
            Accessory:SetAttribute("EmoteProperty", true);
            table.insert(p9, Accessory);
            Accessory.Parent = u3;
            table.insert(p9, p10.Stopped:Connect(function() -- Line: 67
                -- upvalues: u13 (copy), Accessory (copy), u3 (ref), u8 (ref)
                task.defer(function() -- Line: 68
                    -- upvalues: u13 (ref), Accessory (ref), u3 (ref), u8 (ref)
                    if u13.interrupted or Accessory.Parent ~= u3 then
                        return;
                    end;

                    u8(93567750175564).Looped = true;
                    Accessory:SetAttribute("IdleAt", workspace:GetServerTimeNow());
                end);
            end));
            game.ReplicatedStorage.Replication:FireAllClients({
                Type = "ReplicateEmoteVfx",
                vfxName = "Puppeteer",
                AnimSent = 140409327160261,
                Character = u3,
                RealBind = Accessory
            });
        end
    };
end;