<#
    .SYNOPSIS
        Script de Instalação Silenciosa do Tricentis Tosca.
    .DESCRIPTION
        Automatiza a instalação do Tosca Testsuite em ambientes On-Premise ou Cloud.
        Autor: Rafael M. Sales
#>

$InstallerPath = "C:\Software\Tosca16.0.msi"
$LogPath = "C:\Windows\Temp\Tosca_Install.log"

# Parâmetros de Instalação Silenciosa
# ADDLOCAL define os componentes (Commander, Executor, Wizard, etc)
$Arguments = "/i `"$InstallerPath`" /qn /norestart /l*v `"$LogPath`" ADDLOCAL=ALL"

Write-Host "Iniciando a instalação do Tricentis Tosca... Por favor, aguarde." -ForegroundColor Cyan

try {
    $Process = Start-Process msiexec.exe -ArgumentList $Arguments -Wait -PassThru

    if ($Process.ExitCode -eq 0) {
        Write-Host "✅ Instalação concluída com sucesso!" -ForegroundColor Green
    }
    elseif ($Process.ExitCode -eq 3010) {
        Write-Host "⚠️ Instalação concluída, mas o sistema requer REBOOT." -ForegroundColor Yellow
    }
    else {
        Write-Host "❌ Falha na instalação. Código de erro: $($Process.ExitCode)" -ForegroundColor Red
        Write-Host "Verifique o log em: $LogPath"
    }
}
catch {
    Write-Error "Ocorreu um erro crítico durante a execução: $_"
}

# Configurações Pós-Instalação - Licenciamento Cloud
Write-Host "Configurando servidor de licença..." -ForegroundColor Cyan
# [Configuração via Registro ou Arquivo XML de Licença]
# New-ItemProperty -Path "HKLM:\SOFTWARE\TRICENTIS\Tosca Testsuite\Licensing" -Name "LicenseServer" -Value "cloud-license.tricentis.com"
