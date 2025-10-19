-- 🦁 gma hub + Esp Play Avançado (Versão Persistente)
-- LocalScript em StarterPlayerScripts

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")

-- ======== UI HUB =========
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "gmaHub"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = game.CoreGui

-- 🦁 Bola flutuante
local BallButton = Instance.new("ImageButton")
BallButton.Size = UDim2.new(0,55,0,55)
BallButton.Position = UDim2.new(0.05,0,0.5,-27)
BallButton.BackgroundTransparency = 0.2
BallButton.BackgroundColor3 = Color3.fromRGB(30,30,30)
BallButton.Image = "rbxassetid://137971938944424"
BallButton.ZIndex = 3
BallButton.Parent = ScreenGui
BallButton.Active = true
BallButton.Draggable = true
Instance.new("UICorner", BallButton).CornerRadius = UDim.new(1,0)

-- 🦁 Menu
local MenuFrame = Instance.new("Frame")
MenuFrame.Size = UDim2.new(0,220,0,190)
MenuFrame.Position = UDim2.new(0,80,0.5,-95)
MenuFrame.BackgroundColor3 = Color3.fromRGB(25,25,25)
MenuFrame.BackgroundTransparency = 1
MenuFrame.Visible = false
MenuFrame.Parent = ScreenGui
Instance.new("UICorner", MenuFrame).CornerRadius = UDim.new(0,25)

local Title = Instance.new("TextLabel", MenuFrame)
Title.Text = "🦁 gma hub"
Title.Size = UDim2.new(1,0,0,30)
Title.BackgroundTransparency = 1
Title.TextColor3 = Color3.fromRGB(255,255,255)
Title.TextSize = 22
Title.Font = Enum.Font.SourceSansBold

-- Caixa de velocidade
local SpeedBox = Instance.new("TextBox", MenuFrame)
SpeedBox.PlaceholderText = "Velocidade (16)"
SpeedBox.Size = UDim2.new(1,-20,0,30)
SpeedBox.Position = UDim2.new(0,10,0,45)
SpeedBox.BackgroundColor3 = Color3.fromRGB(40,40,40)
SpeedBox.TextColor3 = Color3.fromRGB(255,255,255)
SpeedBox.TextSize = 18
Instance.new("UICorner", SpeedBox).CornerRadius = UDim.new(0,10)

-- Botão aplicar
local ApplyButton = Instance.new("TextButton", MenuFrame)
ApplyButton.Text = "Aplicar 🦁"
ApplyButton.Size = UDim2.new(1,-20,0,30)
ApplyButton.Position = UDim2.new(0,10,0,85)
ApplyButton.BackgroundColor3 = Color3.fromRGB(255,165,0)
ApplyButton.TextColor3 = Color3.fromRGB(255,255,255)
ApplyButton.Font = Enum.Font.SourceSansBold
Instance.new("UICorner", ApplyButton).CornerRadius = UDim.new(0,10)

-- Botão de Pulo Infinito
local InfiniteJumpButton = Instance.new("TextButton", MenuFrame)
InfiniteJumpButton.Text = "Pulo Infinito: OFF"
InfiniteJumpButton.Size = UDim2.new(1,-20,0,30)
InfiniteJumpButton.Position = UDim2.new(0,10,0,125)
InfiniteJumpButton.BackgroundColor3 = Color3.fromRGB(100,100,100)
InfiniteJumpButton.TextColor3 = Color3.fromRGB(255,255,255)
InfiniteJumpButton.Font = Enum.Font.SourceSansBold
Instance.new("UICorner", InfiniteJumpButton).CornerRadius = UDim.new(0,10)

-- Botão Esp Play🦁
local EspButton = Instance.new("TextButton", MenuFrame)
EspButton.Text = "Esp Play🦁"
EspButton.Size = UDim2.new(1,-20,0,30)
EspButton.Position = UDim2.new(0,10,0,165)
EspButton.BackgroundColor3 = Color3.fromRGB(100,100,100)
EspButton.TextColor3 = Color3.fromRGB(255,255,255)
EspButton.Font = Enum.Font.SourceSansBold
Instance.new("UICorner", EspButton).CornerRadius = UDim.new(0,10)

-- ====== Toggle Menu ======
local aberto = false
BallButton.MouseButton1Click:Connect(function()
	if aberto then
		local tween = TweenService:Create(MenuFrame, TweenInfo.new(0.25), {BackgroundTransparency = 1})
		tween:Play()
		tween.Completed:Wait()
		MenuFrame.Visible = false
	else
		MenuFrame.Visible = true
		local tween = TweenService:Create(MenuFrame, TweenInfo.new(0.25), {BackgroundTransparency = 0.3})
		tween:Play()
	end
	aberto = not aberto
end)

-- ======= Funções Principais =======
local currentSpeed = 16
local infiniteJumpEnabled = false
local espActive = false
local espLabels = {}

local function applyCharacterSettings(newChar)
	character = newChar
	humanoid = newChar:WaitForChild("Humanoid")
	humanoid.WalkSpeed = currentSpeed
	if espActive then
		for _,p in pairs(Players:GetPlayers()) do
			if p ~= player then
				task.defer(function()
					pcall(function()
						local char = p.Character
						if char and not char:FindFirstChild("EspLabel") then
							local root = char:FindFirstChild("HumanoidRootPart")
							if root then
								local bill = Instance.new("BillboardGui")
								bill.Name = "EspLabel"
								bill.Adornee = root
								bill.AlwaysOnTop = true
								bill.Size = UDim2.new(0,120,0,35)
								bill.StudsOffset = Vector3.new(0,3,0)
								bill.Parent = char

								local textLabel = Instance.new("TextLabel")
								textLabel.Size = UDim2.new(1,0,1,0)
								textLabel.BackgroundTransparency = 1
								textLabel.TextStrokeTransparency = 0
								textLabel.Font = Enum.Font.SourceSansBold
								textLabel.TextScaled = true
								textLabel.Text = p.Name
								if player:IsFriendsWith(p.UserId) then
									textLabel.TextColor3 = Color3.fromRGB(0,170,255)
								else
									textLabel.TextColor3 = Color3.fromRGB(255,0,0)
								end
								textLabel.Parent = bill
								espLabels[p] = bill
							end
						end
					end)
				end)
			end
		end
	end
end

ApplyButton.MouseButton1Click:Connect(function()
	local s = tonumber(SpeedBox.Text)
	currentSpeed = s or 16
	if humanoid then humanoid.WalkSpeed = currentSpeed end
end)

RunService.RenderStepped:Connect(function()
	if humanoid and humanoid.WalkSpeed ~= currentSpeed then
		humanoid.WalkSpeed = currentSpeed
	end
end)

InfiniteJumpButton.MouseButton1Click:Connect(function()
	infiniteJumpEnabled = not infiniteJumpEnabled
	if infiniteJumpEnabled then
		InfiniteJumpButton.BackgroundColor3 = Color3.fromRGB(0,170,255)
		InfiniteJumpButton.Text = "Pulo Infinito: ON"
	else
		InfiniteJumpButton.BackgroundColor3 = Color3.fromRGB(100,100,100)
		InfiniteJumpButton.Text = "Pulo Infinito: OFF"
	end
end)

UserInputService.JumpRequest:Connect(function()
	if infiniteJumpEnabled and humanoid then
		humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
	end
end)

local function createEspLabel(targetPlayer)
	if espLabels[targetPlayer] then return end
	local char = targetPlayer.Character
	if not char then return end
	local rootPart = char:FindFirstChild("HumanoidRootPart")
	if not rootPart then return end

	local bill = Instance.new("BillboardGui")
	bill.Name = "EspLabel"
	bill.Adornee = rootPart
	bill.AlwaysOnTop = true
	bill.Size = UDim2.new(0,120,0,35)
	bill.StudsOffset = Vector3.new(0,3,0)
	bill.Parent = char

	local textLabel = Instance.new("TextLabel")
	textLabel.Size = UDim2.new(1,0,1,0)
	textLabel.BackgroundTransparency = 1
	textLabel.TextStrokeTransparency = 0
	textLabel.Font = Enum.Font.SourceSansBold
	textLabel.TextScaled = true
	textLabel.Text = targetPlayer.Name
	if player:IsFriendsWith(targetPlayer.UserId) then
		textLabel.TextColor3 = Color3.fromRGB(0,170,255)
	else
		textLabel.TextColor3 = Color3.fromRGB(255,0,0)
	end
	textLabel.Parent = bill
	espLabels[targetPlayer] = bill
end

local function removeEspLabel(targetPlayer)
	if espLabels[targetPlayer] then
		espLabels[targetPlayer]:Destroy()
		espLabels[targetPlayer] = nil
	end
end

local function toggleEsp()
	espActive = not espActive
	if espActive then
		EspButton.BackgroundColor3 = Color3.fromRGB(0,170,255)
		EspButton.Text = "Esp Play🦁 (Ativo)"
		for _,p in pairs(Players:GetPlayers()) do
			if p ~= player then createEspLabel(p) end
		end
	else
		EspButton.BackgroundColor3 = Color3.fromRGB(100,100,100)
		EspButton.Text = "Esp Play🦁"
		for _,p in pairs(Players:GetPlayers()) do
			removeEspLabel(p)
		end
	end
end
EspButton.MouseButton1Click:Connect(toggleEsp)

Players.PlayerAdded:Connect(function(p)
	if espActive and p ~= player then
		p.CharacterAdded:Connect(function()
			task.wait(1)
			createEspLabel(p)
		end)
	end
end)

Players.PlayerRemoving:Connect(removeEspLabel)

player.CharacterAdded:Connect(function(newChar)
	task.wait(1)
	applyCharacterSettings(newChar)
end)

applyCharacterSettings(character)
