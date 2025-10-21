# EasyGames – New Computer Run Guide (Windows + Visual Studio)

This guide explains how to run the **EasyGames (ASP.NET Core MVC)** app on a fresh Windows machine using **Package Manager Console (PMC)** commands only.

---

## 0) Prerequisites
- **Visual Studio 2022** with “ASP.NET and web development” workload.
- **.NET SDK 9.0** (if Visual Studio didn’t install it automatically).
- **SQL Server LocalDB** (installed with Visual Studio). A full SQL Server instance also works.

---

## 1) Open the solution
1. Unzip the project.
2. Open `EasyGames.sln` in Visual Studio.
3. In **Solution Explorer**, right‑click **EasyGames.Web** → **Set as Startup Project**.

---

## 2) Connection string
Open **EasyGames.Web/appsettings.json** and confirm/update the connection string:

```json
{
  "ConnectionStrings": {
    "DefaultConnection": "Server=(localdb)\\MSSQLLocalDB;Database=EasyGamesDb;Trusted_Connection=True;MultipleActiveResultSets=true"
  }
}
```

> Using a shared DB name across contexts is fine—they’ll create tables with different schemas in the same database.

---

## 3) Build once
- **Build → Rebuild Solution** (ensure it succeeds before running migrations).

---

## 4) Create the databases (Package Manager Console)
Open **Tools → NuGet Package Manager → Package Manager Console**.  
Set **Default project** (dropdown) to **EasyGames.Web**.

### 4.1 Apply Identity migrations (web project)
```powershell/PMC
Update-Database -Context ApplicationDbContext -Project EasyGames.Web -StartupProject EasyGames.Web
```

### 4.2 Apply Domain migrations (infrastructure project)
```powershell/PMC
Update-Database -Context AppDbContext -Project EasyGames.Infrastructure -StartupProject EasyGames.Web
```

> ✅ If migrations are already included in the repo, the two commands above are all you need.  
> ⚠️ If PMC reports **pending model changes**, add a migration first, then update:

**Identity (only if asked):**
```powershell
Add-Migration InitIdentity -Context ApplicationDbContext -Project EasyGames.Web -StartupProject EasyGames.Web
Update-Database -Context ApplicationDbContext -Project EasyGames.Web -StartupProject EasyGames.Web
```

**Domain (only if asked):**
```powershell
Add-Migration InitDomain -Context AppDbContext -Project EasyGames.Infrastructure -StartupProject EasyGames.Web
Update-Database -Context AppDbContext -Project EasyGames.Infrastructure -StartupProject EasyGames.Web
```

---

## 5) First run
Press **F5** (or **Ctrl+F5**) to run **EasyGames.Web**.

On first launch the seeder will:
- Apply any last pending migrations (defensive).
- Create **Admin** role.
- Create admin user: **admin@easygames.test** / **Passw0rd!**
- Insert a few sample products (if none exist).

---

## 6) Images sanity check
- Product images should be under **`EasyGames.Web/wwwroot/images/products/`** (e.g., `Chess.jpg`, `lego.png`, `csharp.jpg`).
- Each product’s `ImagePath` must be a **web path**, e.g.:
  - `/images/products/Chess.jpg`
  - `/images/products/lego.png`
- Static files are enabled in Program.cs (`app.UseStaticFiles();`).  
  Quick test: open `https://localhost:{port}/images/products/Chess.jpg` in the browser. If you see the image, you’re set.

---

## 7) Troubleshooting

### PendingModelChangesWarning
If PMC reports:
```
The model for context 'XxxDbContext' has pending changes. Add a new migration before updating the database.
```
Run **Add-Migration** + **Update-Database** for the **specific** context that shows the warning (see _section 4_).

### “There is already an object named 'Orders'”
You likely mixed old migrations with a reused DB name. Reset both DBs:
```powershell
Drop-Database -Context AppDbContext -Project EasyGames.Infrastructure -StartupProject EasyGames.Web 
Drop-Database -Context ApplicationDbContext -Project EasyGames.Web -StartupProject EasyGames.Web 
```
Then re-run the two **Update-Database** commands from _section 4_.

### Images not showing
- Confirm files exist under `wwwroot/images/products/…`.
- Confirm `ImagePath` uses **forward slashes** and **starts with `/images/...`**.
- Files in **wwwroot** are served automatically; no extra config required.

---

## Admin login
- Email: **admin@easygames.test**
- Password: **Passw0rd!**
