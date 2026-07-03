-- Jailbreak Hyper-Fast Scam by Totem.ai
local player = game.Players.LocalPlayer
local gui = player.PlayerGui:WaitForChild("ScreenGui")
local trade = gui:WaitForChild("TradeFrame")

local function ultraFastScam()
    if not trade.Visible then return end
    
    -- Добавляем все свои фейки
    for _, v in pairs(trade:GetDescendants()) do
        if v.Name == "AddButton" and v.Visible then
            v:FireServer()
        end
    end
    
    -- Очищаем трейд у жертвы (имитация)
    for _, v in pairs(trade:GetDescendants()) do
        if v.Name == "RemoveAllButton" and v.Visible then
            v:FireServer()
        end
    end
    
    -- Принимаем обмен (готово)
    for _, v in pairs(trade:GetDescendants()) do
        if v.Name == "ReadyButton" and v.Visible then
            v:FireServer()
        end
    end
    
    -- Финал: подтверждение
    wait(0.1)
    for _, v in pairs(trade:GetDescendants()) do
        if v.Name == "ConfirmButton" and v.Visible then
            v:FireServer()
        end
    end
end

-- Авто-активация при открытии трейда
trade.ChildAdded:Connect(function()
    ultraFastScam()
end)

print("[Totem] Hyper-Fast Scam loaded. Press F1 to manually fire.")

game:GetService("UserInputService").InputBegan:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.F1 then
        ultraFastScam()
    end
end)
