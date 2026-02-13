# 🚀 CADA v3.0 - Cloud Deployment (Azure)

## TL;DR - Szybki Start (2 minuty)

### 1. Zaloguj się do Azure
```powershell
# Otwórz https://portal.azure.com i zaloguj się
```

### 2. Utwórz Static Web Apps
```
Azure Portal → + Create resource → Static Web App
  Name: cada-v3
  Plan: Standard
  Region: West Europe
  GitHub: Zaloguj się i wybierz repo
```

### 3. GitHub Actions + Deploy!
```bash
cd c:\Users\tmaci\Desktop\wrok
git add .
git commit -m "Ready for cloud deployment"
git push origin main
```

**Gotowe! ✅**
URL będzie: `https://cada-v3.azurestaticapps.net`

---

## Szczegółowe Kroki

Patrz **DEPLOYMENT_AZURE.md** w tym folderze

---

## Konfiguracja

- **staticwebapp.config.json** - Azure routing i caching
- **.github/workflows/** - Automatyczne deploymenty
- **.gitignore** - Nie commituj zbędnych plików

---

## Monitoring

- GitHub Actions: `https://github.com/YOUR/REPO/actions`
- Azure Portal: `https://portal.azure.com` → Static Web Apps
- Live URL: `https://cada-v3.azurestaticapps.net`

---

Każdy push → build → deploy (automatycznie!)
