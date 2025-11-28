-- Configuración inicial
local duracionTotal = 180 -- 3 minutos en segundos
local tiempoInicio = tick()

-- Crear interfaz de carga
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "LoadingScreen"
screenGui.Parent = game.StarterGui

-- Pantalla negra completa
local frameNegro = Instance.new("Frame")
frameNegro.Size = UDim2.new(1, 0, 1, 0)
frameNegro.BackgroundTransparency = 0
frameNegro.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
frameNegro.Parent = screenGui

-- Barra de progreso
local barraProgreso = Instance.new("Frame")
barraProgreso.Size = UDim2.new(0, 0, 0.1, 0)
barraProgreso.Position = UDim2.new(0.5, -150, 0.5, -25)
barraProgreso.AnchorPoint = Vector2.new(0.5, 0.5)
barraProgreso.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
barraProgreso.Parent = frameNegro

-- Texto de porcentaje
local textoPorcentaje = Instance.new("TextLabel")
textoPorcentaje.Text = "1%"
textoPorcentaje.Size = UDim2.new(0, 300, 0, 50)
textoPorcentaje.Position = UDim2.new(0.5, -150, 0.5, 25)
textoPorcentaje.AnchorPoint = Vector2.new(0.5, 0.5)
textoPorcentaje.BackgroundTransparency = 1
textoPorcentaje.TextColor3 = Color3.fromRGB(255, 255, 255)
textoPorcentaje.FontSize = Enum.FontSize.Size24
textoPorcentaje.Parent = frameNegro

-- Función para desactivar sonidos
local function desactivarSonidos()
    for _, objeto in pairs(workspace:GetDescendants()) do
        if objeto:IsA("Sound") then
            objeto:Stop()
            objeto.Volume = 0
        end
    end
end

-- Desactivar todos los sonidos al inicio
desactivarSonidos()

-- Bucle principal de carga
while true do
    -- Calcular progreso
    local tiempoTranscurrido = tick() - tiempoInicio
    local progreso = math.min(tiempoTranscurrido / duracionTotal, 1)
    
    -- Actualizar barra de progreso
    barraProgreso.Size = UDim2.new(progreso, 0, 0.1, 0)
    
    -- Actualizar texto con porcentaje
    textoPorcentaje.Text = string.format("%d%%", math.floor(progreso * 100))
    
    -- Esperar un momento antes de actualizar nuevamente
    task.wait(0.1)
    
    -- Verificar si ha terminado el tiempo
    if tick() - tiempoInicio >= duracionTotal then
        break
    end
end

-- Limpiar la pantalla de carga cuando termine
game.StarterGui.LoadingScreen:Destroy()
