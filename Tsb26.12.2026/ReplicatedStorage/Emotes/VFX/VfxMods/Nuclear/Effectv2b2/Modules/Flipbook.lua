-- ModuleScript: Flipbook
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/Nuclear/Effectv2b2/Modules/Flipbook

-- Decompiled with Potassium's decompiler.

game:GetService("TweenService");
local RunService = game:GetService("RunService");
local u1 = {
    textureSets = { { "", "rbxassetid://123444840704562", "rbxassetid://137092240719651", "rbxassetid://117585143649558", "rbxassetid://105035420145374", "rbxassetid://136979941742696", "rbxassetid://127781491718949", "rbxassetid://74230766959453", "rbxassetid://114304195939199", "rbxassetid://140544855956347", "rbxassetid://135125373352719", "rbxassetid://73985902359002", "rbxassetid://74765086201315", "rbxassetid://112672240687968", "rbxassetid://122333326866019", "rbxassetid://102185411652914", "rbxassetid://99166975389104", "rbxassetid://111018846864456", "rbxassetid://75671795457707", "rbxassetid://70561794510668", "rbxassetid://98058898784869", "rbxassetid://106503688486559", "rbxassetid://137118142669135", "rbxassetid://105232856578345", "" } }
};

local function loadTextures(p2) -- Line: 39
    -- upvalues: u1 (copy)
    return u1.textureSets[p2];
end;

function u1.animate(u3, u4, p5, p6, u7, u8) -- Line: 44
    -- upvalues: u1 (copy), RunService (copy)
    local u9 = u1.textureSets[p6];
    local u10 = 1;
    local u11 = #u9;
    local u12 = 1 / p5;
    local u13 = tick();
    local u14 = nil;
    u14 = RunService.Heartbeat:Connect(function() -- Line: 53
        -- upvalues: u13 (ref), u12 (copy), u8 (copy), u10 (ref), u11 (copy), u7 (copy), u9 (copy), u3 (copy), u4 (copy), u14 (ref)
        local v15 = tick();

        if u12 <= v15 - u13 then
            if u8 then
                u10 = math.random(1, u11);
            end;

            if u7 then
                u7.TextureId = u9[u10];
            else
                u3.Texture = u9[u10];
            end;

            u13 = v15;

            if not u8 then
                if u4 then
                    u10 = u10 % u11 + 1;

                    return;
                end;

                u10 = u10 + 1;

                if u11 < u10 then
                    u14:Disconnect();
                end;
            end;
        end;
    end);

    return u14;
end;

return u1;