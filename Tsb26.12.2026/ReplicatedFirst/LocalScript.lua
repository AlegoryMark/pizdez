-- LocalScript: LocalScript
-- Path: ReplicatedFirst/LocalScript

-- Decompiled with Potassium's decompiler.

local Chat = game:GetService("Chat");
Chat.BubbleChatEnabled = true;
Chat:SetBubbleChatSettings({
    LocalPlayerStudsOffset = Vector3.new(0, 0.6, 0),
    BackgroundColor3 = Color3.fromRGB(25, 25, 25),
    TextColor3 = Color3.fromRGB(250, 250, 250)
});

local function checkTopbarEnabled() -- Line: 9
    local v2, v3 = xpcall(function() -- Line: 10
        return game:GetService("StarterGui"):GetCore("TopbarEnabled");
    end, function(p1) -- Line: 12
        return true;
    end);

    return v2 and v3;
end;

function shared.ResetButton(u4) -- Line: 19
    task.spawn(function() -- Line: 20
        -- upvalues: u4 (copy)
        while true do
            local success = pcall(function() -- Line: 22
                -- upvalues: u4 (ref)
                game:GetService("StarterGui"):SetCore("ResetButtonCallback", u4 and true or false);
            end);

            if not success then
                task.wait(0.5);
            end;

            if success then
                return;
            end;
        end;
    end);
end;

function shared.SetCore(p5, p6, p7) -- Line: 30
    if not shared.BackpackVisibility then
        return;
    end;

    local shared_currenttopbar = shared.currenttopbar;

    if shared_currenttopbar and (shared_currenttopbar.b == p5 and (shared_currenttopbar.no == p6 and shared_currenttopbar.justbackpack == p7)) then
        return;
    end;

    if not p7 then
        local v8 = game:GetService("UserInputService").TouchEnabled and not game:GetService("UserInputService").KeyboardEnabled;

        for i = 0, 6 do
            local v9;

            if i == p6 or i == 4 then
                v9 = i;
            elseif i == 2 or i == 0 and not v8 then
                game.StarterGui:SetCoreGuiEnabled(i, false);
                v9 = i;
            else
                game.StarterGui:SetCoreGuiEnabled(i, p5);
                v9 = i;
            end;
        end;
    end;

    game.StarterGui:SetCoreGuiEnabled(2, false);
    shared.BackpackVisibility(p5);

    if not shared.isconsole and shared.settopbar then
        shared.settopbar(p5, false);
    end;

    shared.currenttopbar = {
        b = p5,
        no = p6,
        justbackpack = p7
    };
end;