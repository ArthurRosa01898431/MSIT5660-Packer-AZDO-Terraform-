build {
  sources = [
    "source.azure-arm.vm"
  ]

  # System Preparation
  provisioner "file" {
    sources = [
      "../configs/system-prep/Configure-WinRM.ps1"
    ]
    destination = "C:\\temporary\\"
  }

  # Configure WinRM
  provisioner "powershell" {
    inline = [
      "Write-Host '==> Configuring WinRM'",
      "powershell.exe -ExecutionPolicy Bypass -File C:\\temporary\\Configure-WinRM.ps1"
    ]
  }

  provisioner "powershell" {
    inline = [
      "Write-Host '==> Customizing Desktop'",
      
      # Set desktop wallpaper to solid color (blue)
      "Set-ItemProperty -Path 'HKCU:\\Control Panel\\Desktop' -Name 'Wallpaper' -Value ''",
      "Set-ItemProperty -Path 'HKCU:\\Control Panel\\Colors' -Name 'Background' -Value '0 120 215'"
    ]
  }

  provisioner "powershell" {
    inline = [
      "Write-Host 'Cleaning up C:\\temporary...'",

      # Delete C:\temporary if it exists
      "if (Test-Path 'C:\\temporary') { Remove-Item -Path 'C:\\temporary' -Recurse -Force }",

      "Write-Host 'Cleanup complete.'"
    ]
  }

  # Allows VM's created by this image to be sucessfuly deployed
  provisioner "powershell" {
    inline = [
      "if (Test-Path $env:SystemRoot\\System32\\Sysprep\\Sysprep.exe) {",
      "  Write-Host 'Running Sysprep...'",
      "  Start-Process -FilePath $env:SystemRoot\\System32\\Sysprep\\Sysprep.exe -ArgumentList '/oobe /generalize /shutdown /quiet' -Wait",
      "} else {",
      "  Write-Host 'Sysprep not found!'",
      "  exit 1",
      "}"
    ]
  }
}
