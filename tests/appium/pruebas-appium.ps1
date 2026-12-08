$ErrorActionPreference = "Stop"

$servidor = "http://127.0.0.1:4723"
$sesionId = $null

function Buscar-Elemento($xpath) {
    $respuesta = Invoke-RestMethod `
        -Uri "$servidor/session/$sesionId/element" `
        -Method Post `
        -ContentType "application/json" `
        -Body (@{
            using = "xpath"
            value = $xpath
        } | ConvertTo-Json)

    return $respuesta.value.ELEMENT
}

try {
    Write-Host "`nIniciando pruebas Appium..." -ForegroundColor Cyan

    $body = @{
        capabilities = @{
            alwaysMatch = @{
                platformName = "Android"
                "appium:automationName" = "UiAutomator2"
                "appium:deviceName" = "Medium Phone"
                "appium:udid" = "emulator-5556"
                "appium:appPackage" = "host.exp.exponent"
                "appium:appActivity" = "host.exp.exponent.experience.ExperienceActivity"
                "appium:noReset" = $true
                "appium:newCommandTimeout" = 300
            }
        }
    } | ConvertTo-Json -Depth 10

    $sesion = Invoke-RestMethod `
        -Uri "$servidor/session" `
        -Method Post `
        -ContentType "application/json" `
        -Body $body

    $sesionId = $sesion.value.sessionId
    Write-Host "Sesion Appium creada: $sesionId" -ForegroundColor Green

    # Prueba 1: localizar una tarea por su nombre
    $tarea = Buscar-Elemento "//android.widget.TextView[@text='Prueba Celular Android']"
    if (-not $tarea) { throw "No se encontro la tarea." }
    Write-Host "PRUEBA 1 APROBADA: tarea localizada." -ForegroundColor Green

    # Prueba 2: comprobar que la tarea esta completada
    $casilla = Buscar-Elemento "//android.widget.CheckBox[@content-desc='Marcar Prueba Celular Android como pendiente']"
    $estado = Invoke-RestMethod `
        -Uri "$servidor/session/$sesionId/element/$casilla/attribute/checked" `
        -Method Get

    if ($estado.value -ne "true") {
        throw "La tarea no aparece como completada."
    }
    Write-Host "PRUEBA 2 APROBADA: tarea completada." -ForegroundColor Green

    # Prueba 3: leer una coordenada de ubicacion
    $latitudElemento = Buscar-Elemento "//android.widget.TextView[starts-with(@text,'Latitud:')]"
    $latitud = Invoke-RestMethod `
        -Uri "$servidor/session/$sesionId/element/$latitudElemento/attribute/text" `
        -Method Get

    if ($latitud.value -notmatch '^Latitud: -?\d+(\.\d+)?$') {
        throw "No se pudo leer una latitud valida."
    }
    Write-Host "PRUEBA 3 APROBADA: $($latitud.value)" -ForegroundColor Green

    Write-Host "`nRESULTADO: las 3 pruebas finalizaron correctamente." -ForegroundColor Green
}
catch {
    Write-Host "`nERROR EN LAS PRUEBAS: $($_.Exception.Message)" -ForegroundColor Red
}
finally {
    if ($sesionId) {
        try {
            Invoke-RestMethod -Uri "$servidor/session/$sesionId" -Method Delete | Out-Null
            Write-Host "Sesion Appium cerrada."
        }
        catch {
            Write-Host "No se pudo cerrar la sesion automaticamente."
        }
    }
}
