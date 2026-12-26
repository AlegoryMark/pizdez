-- LocalScript: StrengthTestClient
-- Path: Players/Justice_Coder/PlayerScripts/StrengthTestClient

-- Decompiled with Potassium's decompiler.

task.spawn(function() -- Line: 1
    if not workspace:GetAttribute("StrengthTest") then
        return;
    end;

    require(game.ReplicatedStorage:WaitForChild("StrengthTest")).client();
end);