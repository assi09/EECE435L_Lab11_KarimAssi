# Windows proof steps for Lab 11

The Microsoft Windows App on a Mac only connects to a Windows computer. Use a real Windows desktop, such as a campus computer lab PC, for these steps.

1. Download this repository as a ZIP from GitHub and extract it in Windows.
2. From the official [WiX v3.14.1 release](https://github.com/wixtoolset/wix3/releases/tag/wix3141rtm), download `wix314-binaries.zip`. Extract it into `tools\wix` inside the project folder so that `tools\wix\candle.exe` exists. This portable release avoids a system installation. The build command adds that folder to `PATH` automatically.
3. Run `packaging\windows\build_with_wix.cmd`. Capture the Command Prompt showing `candle.exe`, `light.exe`, and the built MSI. Save the screenshot as `evidence/windows/01_msi_creation.png`.
4. Double-click `dist\helloworld_Karim_Assi.msi` and complete the installer. Capture the installation window as `evidence/windows/02_msi_installation.png`.
5. Press **Win+R**, type `appwiz.cpl`, and press Enter. Locate **Hello World Karim Assi** in Programs and Features. Capture it as `evidence/windows/03_installed_program.png`.
6. Open Command Prompt and run `"C:\Program Files\Hello World Karim Assi\helloworld.exe"`. Capture the greeting as `evidence/windows/04_windows_execution.png`.
7. Open **Windows PowerShell** from the Start menu. Paste this command to show the installed MSI's name, version, and publisher. Capture the output as `evidence/windows/05_msi_metadata.png`.

   ```powershell
   Get-ItemProperty 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*', 'HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*' | Where-Object { $_.DisplayName -eq 'Hello World Karim Assi' } | Select-Object DisplayName, DisplayVersion, Publisher
   ```
8. Copy the five screenshot files into the repository's `evidence/windows/` folder and commit and push them. The Moodle upload remains `Moodle_Submission.txt` containing only the repository URL.

Use the WiX-built MSI from step 3 as the final `dist/helloworld_Karim_Assi.msi` in GitHub after capturing the screenshots.
