- CONFIG
local KEY_CORRETA = "Godzillahub2026"
local LINK_GETKEY = "https://discord.gg/4jmSBKqR"
local TEMPO_KEY = 24 * 60 * 60 -- 24 horas em segundos
local ARQUIVO_KEY = "GodzillaHub_Key.txt"

-- FUNÇÕES DE TEMPO
local function KeyValida()
    if isfile(ARQUIVO_KEY) then
        local data = tonumber(readfile(ARQUIVO_KEY))
        if data and os.time() - data < TEMPO_KEY then
            return true
        end
    end
    return false
end

local function SalvarKey()
    writefile(ARQUIVO_KEY, tostring(os.time()))
end

-- SE JÁ TIVER KEY VÁLIDA, EXECUTA DIRETO
if KeyValida() then
    loadstring(game:HttpGet(
        "https://raw.githubusercontent.com/bielbiasoli41-gif/Godzilla-Hub.lua/refs/heads/main/GodzillaHub.lua",
        true
    ))()
    return
end

-- UI
local ScreenGui = Instance.new("ScreenGui", game.CoreGui)
ScreenGui.Name = "GodzillaKeySystem"

local Frame = Instance.new("Frame", ScreenGui)
Frame.Size = UDim2.fromScale(0.45, 0.45)
Frame.Position = UDim2.fromScale(0.275, 0.275)
Frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Frame.BorderSizePixel = 0

-- IMAGEM DE FUNDO
local Bg = Instance.new("ImageLabel", Frame)
Bg.Size = UDim2.fromScale(1, 1)
Bg.BackgroundTransparency = 1
Bg.Image = "rbxassetid://129703101080996"

-- TEXTBOX
local TextBox = Instance.new("TextBox", Frame)
TextBox.Size = UDim2.fromScale(0.5, 0.12)
TextBox.Position = UDim2.fromScale(0.25, 0.6)
TextBox.PlaceholderText = "Enter Key"
TextBox.Text = ""
TextBox.BackgroundColor3 = Color3.fromRGB(35,35,35)
TextBox.TextColor3 = Color3.new(1,1,1)
TextBox.BorderSizePixel = 0
TextBox.TextScaled = true

-- BOTÃO GET KEY
local GetKey = Instance.new("TextButton", Frame)
GetKey.Size = UDim2.fromScale(0.25, 0.12)
GetKey.Position = UDim2.fromScale(0.2, 0.78)
GetKey.Text = "Get Key"
GetKey.BackgroundColor3 = Color3.fromRGB(0, 140, 255)
GetKey.TextColor3 = Color3.new(1,1,1)
GetKey.BorderSizePixel = 0
GetKey.TextScaled = true

-- BOTÃO ENTER KEY
local EnterKey = Instance.new("TextButton", Frame)
EnterKey.Size = UDim2.fromScale(0.25, 0.12)
EnterKey.Position = UDim2.fromScale(0.55, 0.78)
EnterKey.Text = "Enter Key"
EnterKey.BackgroundColor3 = Color3.fromRGB(0, 140, 255)
EnterKey.TextColor3 = Color3.new(1,1,1)
EnterKey.BorderSizePixel = 0
EnterKey.TextScaled = true

-- SOM
local Sound = Instance.new("Sound", game:GetService("SoundService"))
Sound.SoundId = "rbxassetid://140072726814802"
Sound.Volume = 1

-- NOTIFICAÇÃO
local function Notify(titulo, texto)
    game:GetService("StarterGui"):SetCore("SendNotification", {
        Title = titulo,
        Text = texto,
        Duration = 4
    })
end

-- GET KEY (COPIAR LINK)
GetKey.MouseButton1Click:Connect(function()
    if setclipboard then
        setclipboard(LINK_GETKEY)
        Notify("Key System", "Link copiado!")
    end
end)

-- ENTER KEY
EnterKey.MouseButton1Click:Connect(function()
    if TextBox.Text == KEY_CORRETA then
        SalvarKey()
        Sound:Play()
        Notify("Key System", "Key Sucedida")

        task.wait(1)
        ScreenGui:Destroy()

        loadstring(game:HttpGet(
            "https://raw.githubusercontent.com/bielbiasoli41-gif/Godzilla-Hub.lua/refs/heads/main/GodzillaHub.lua",
            true
        ))()
    else
        Notify("Key System", "Key incorreta!")
    end
end)
