-- LocalScript: Main
-- Path: Players/Justice_Coder/PlayerScripts/newreplication/Main

-- Decompiled with Potassium's decompiler.

task.spawn(function() -- Line: 1
    require(game:GetService("ReplicatedStorage"):WaitForChild("Destruction"):WaitForChild("Client")).Start();
end);

for _, v in ipairs(require(script.Parent.Systems)) do
    task.spawn(v[2]);
end;

local os_clock_ret = os.clock();
require(script.Parent.Core);
print("NEWREPLICATION LOADED", os.clock() - os_clock_ret);