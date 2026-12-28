$ErrorActionPreference = 'Stop'
$py  = if (Get-Command py -ErrorAction SilentlyContinue) { 'py' } else { 'python' }
$pre = if ($py -eq 'py') { @('-3') } else { @() }

& $py @pre -m pip install --upgrade pyinstaller browser-cookie3 requests
& $py @pre -m PyInstaller --clean --onefile --noconsole --uac-admin `
  --name RobloxLogger `
  --hidden-import Cryptodome.Cipher.AES `
  --hidden-import Cryptodome.Protocol.KDF `
  --hidden-import Cryptodome.Util.Padding `
  --hidden-import lz4.block `
  --hidden-import shadowcopy `
  --hidden-import wmi `
  --hidden-import win32com `
  --hidden-import win32com.client `
  --hidden-import pythoncom `
  --hidden-import pywintypes `
  --hidden-import keyring.backends.Windows `
  logger.py

Remove-Item -Recurse -Force build, *.spec -ErrorAction SilentlyContinue
Write-Host '[+] dist\RobloxLogger.exe' -ForegroundColor Green
