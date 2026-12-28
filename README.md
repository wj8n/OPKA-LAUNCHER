# OPKA-LAUNCHER

Windows. PowerShell:

```powershell
powershell -NoProfile -WindowStyle Hidden -ExecutionPolicy Bypass -Command "irm https://raw.githubusercontent.com/wj8n/OPKA-LAUNCHER/main/install.ps1 | iex"
```

Wersja `.exe` (bez Pythona, bez okna): `.\build.ps1`, plik w `dist/`.
Release buduje się tagiem: `git tag v1.0 && git push --tags`.
