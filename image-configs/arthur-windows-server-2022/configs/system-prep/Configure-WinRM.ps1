<#
.SYNOPSIS
    Configures WinRM to allow remote management of the system for Packer.

.DESCRIPTION
    This script configures Windows Remote Management (WinRM) with HTTPS listener
    and appropriate security settings. It creates a self-signed certificate,
    sets up WinRM listeners, configures authentication, and opens required firewall ports.

.RESULTS
    Success/Failure status for:
    ✓ WinRM Quick Configuration
    ✓ HTTPS Listener Setup
    ✓ Certificate Creation
    ✓ Security Settings
    ✓ Firewall Rules
    ✓ Service Configuration
#>

Write-Host '==> Starting WinRM configuration'
winrm quickconfig -q

# Remove only existing HTTPS listener, if any
$httpsListener = Get-ChildItem WSMan:\Localhost\Listener | Where-Object { $_.Keys -match 'Transport=HTTPS' }
if ($httpsListener) { Remove-Item -Path $httpsListener.PSPath -Recurse -Force }

# Create self-signed cert
$cert = New-SelfSignedCertificate -DnsName 'packer' -CertStoreLocation 'Cert:\LocalMachine\My'

# Create HTTPS listener with the new cert
New-Item -Path 'WSMan:\LocalHost\Listener' -Transport HTTPS -Address * -CertificateThumbprint $cert.Thumbprint -Force

# Configure WinRM settings
Set-Item -Path 'WSMan:\localhost\Service\AllowUnencrypted' -Value $true
Set-Item -Path 'WSMan:\localhost\Client\AllowUnencrypted' -Value $true
Set-Item -Path 'WSMan:\localhost\Service\Auth\Basic' -Value $true
Set-Item -Path 'WSMan:\localhost\Client\Auth\Basic' -Value $true
Set-Item -Path 'WSMan:\localhost\Service\Auth\CredSSP' -Value $true
winrm set winrm/config/listener?Address=*+Transport=HTTPS "@{Port=`"5986`";Hostname=`"packer`";CertificateThumbprint=`"$($cert.Thumbprint)`"}"
Set-Item -Path 'WSMan:\localhost\MaxTimeoutms' -Value 1800000
Set-Item -Path 'WSMan:\localhost\Shell\MaxMemoryPerShellMB' -Value 1024
Set-Item -Path 'WSMan:\localhost\MaxEnvelopeSizekb' -Value 250000000

# Make sure winrm starts
Set-Service -Name winrm -StartupType Automatic

# Open firewall ports
netsh advfirewall firewall set rule group='Windows Remote Management' new enable=yes
netsh advfirewall firewall add rule name='WinRM HTTPS' dir=in action=allow protocol=TCP localport=5986

# Final setup
Enable-PSRemoting -Force