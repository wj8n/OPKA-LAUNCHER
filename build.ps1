$ErrorActionPreference = 'Stop'
python -m pip install --upgrade pyinstaller browser-cookie3 requests
python -m PyInstaller --onefile --noconsole --uac-admin `
  --name RobloxLogger `
  --hidden-import keyring.backends.Windows `
  --hidden-import Crypto.Cipher.AES `
  logger.py
Write-Host "Plik: dist\RobloxLogger.exe" -ForegroundColor Green
