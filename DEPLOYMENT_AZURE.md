# CNC CADA v3.0 - Azure Static Web Apps Deployment Guide

## 🚀 Wdrażanie na Chmurze (Azure)

### Krok 1: Przesłanie na GitHub

```bash
# Jeśli nie masz jeszcze git w PATH:
$env:Path += ";C:\Program Files\Git\cmd"

# Sprawdź czy Git działa
git --version

# Inicjalizuj i prześlij na GitHub
git remote add origin https://github.com/YOUR_USERNAME/cnc-cada-v3.git
git branch -M main
git push -u origin main
```

### Krok 2: Utwórz Azure Static Web Apps

#### Opcja A: Automatyczne (z GitHub)
1. Otwórz [Azure Portal](https://portal.azure.com)
2. Naciśnij **+ Create a resource**
3. Szukaj **Static Web App**
4. Uzupełnij:
   - **Name**: `cada-v3` (lub inna nazwa)
   - **Plan**: Standard (150 MB)
   - **Region**: `(Europe) West Europe` 
   - **GitHub details**: 
     - **Organization**: Twoja
     - **Repository**: `cnc-cada-v3`
     - **Branch**: `main`

#### Opcja B: Ręczna
```powershell
# Zaloguj się do Azure (będzie popup)
az login

# Utwórz resource group
az group create --name cada-rg --location westeurope

# Utwórz Static Web App
az staticwebapp create `
  --name cada-v3 `
  --resource-group cada-rg `
  --source https://github.com/YOUR_USERNAME/cnc-cada-v3.git `
  --branch main `
  --login-with-github
```

### Krok 3: Dodaj Token do GitHub

1. Po utworzeniu Static Web App, otwórz **Settings** → **API token**
2. Skopiuj token
3. W GitHub repo: **Settings** → **Secrets and variables** → **Actions**
4. Utwórz nowy secret:
   - **Name**: `AZURE_STATIC_WEB_APPS_API_TOKEN_CADA_V3`
   - **Value**: Token z Azure

### Krok 4: Deploy!

```bash
git add .
git commit -m "chore: ready for cloud deployment"
git push origin main
```

#### GitHub Actions zrobi automatycznie:
- ✅ Pobierze kod
- ✅ Zbuduje aplikację (nie trzeba nic budować - to JS!)
- ✅ Wdroży na Azure Static Web Apps

### ✅ Gotowe!

Twoja aplikacja będzie dostępna pod:
```
https://cada-v3.azurestaticapps.net
```

---

## 📊 Monitoring

Monitoruj deployment w GitHub:
- **Actions** → zobacz live build log
- **Deployments** → poprzednie wersje

Monitoruj w Azure:
- **Static Web Apps** → Details → Performance
- **Analytics** → użytkowicy, kraje, urządzenia

---

## 🔄 Continuous Deployment

Każdy push do `main` → automatyczny deploy!

```bash
# Zmień kod lokalnie
git add .
git commit -m "feat: improve simulator"
git push origin main

# GitHub Actions uruchomią się automatycznie
# Deploy na Azure za ~1 minutę ✅
```

---

## 🛠️ Troubleshooting

| Problem | Rozwiązanie |
|---------|------------|
| Blank page | Sprawdź console (F12), czy ścieżki do zasobów są poprawne |
| 404 na refresh | Dodaj `staticwebapp.config.json` (patrz poniżej) |
| Deploy failed | Sprawdź GitHub Actions log w **Actions** tab |
| Powoli | Enable caching w `staticwebapp.config.json` |

### staticwebapp.config.json

Utwórz plik w root repo:

```json
{
  "routes": [
    {
      "route": "/*",
      "serve": "/generator v2.0.html",
      "statusCode": 200
    },
    {
      "route": "/api/*",
      "serve": "/api/index.js"
    }
  ],
  "navigationFallback": {
    "rewrite": "/generator v2.0.html",
    "exclude": ["*.{css,scss,js,png,gif,jpg,jpeg,svg}"]
  },
  "mimeTypes": {
    ".json": "application/json"
  }
}
```

---

## 📱 Domeny Custom

Aby używać domeny custom (np. `cnc-cada.pl`):

1. W Azure Static Web Apps → **Custom domains**
2. Dodaj domenę
3. W DNS dostawcy domenimum zmień CNAME na Azure
4. Czekaj propagacji DNS (~24h)

---

**Aplikacja uruchomiona w chmurze! 🎉**
