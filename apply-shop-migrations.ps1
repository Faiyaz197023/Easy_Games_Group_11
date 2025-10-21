# PowerShell script to apply shop management migrations
# Run this from the project root directory

Write-Host "Shop Management & POS Migration Script" -ForegroundColor Cyan
Write-Host "=======================================" -ForegroundColor Cyan
Write-Host ""

$choice = Read-Host "Choose an option:
1. Apply migrations to existing database (preserves data)
2. Drop and recreate database (WARNING: deletes all data)
3. Generate SQL script only
Enter your choice (1-3)"

Set-Location EasyGames.Web

switch ($choice) {
    "1" {
        Write-Host "Applying migrations to existing database..." -ForegroundColor Yellow
        dotnet ef database update --context AppDbContext --project ..\EasyGames.Infrastructure\EasyGames.Infrastructure.csproj --startup-project .
        if ($LASTEXITCODE -eq 0) {
            Write-Host "Migrations applied successfully!" -ForegroundColor Green
        } else {
            Write-Host "Migration failed. You may need to manually update the __EFMigrationsHistory table." -ForegroundColor Red
            Write-Host "See SHOP_MANAGEMENT_SETUP.md for manual migration instructions." -ForegroundColor Yellow
        }
    }
    "2" {
        $confirm = Read-Host "WARNING: This will delete all existing data! Type 'YES' to confirm"
        if ($confirm -eq "YES") {
            Write-Host "Dropping database..." -ForegroundColor Yellow
            dotnet ef database drop --context AppDbContext --project ..\EasyGames.Infrastructure\EasyGames.Infrastructure.csproj --startup-project . --force
            
            Write-Host "Creating fresh database with all migrations..." -ForegroundColor Yellow
            dotnet ef database update --context AppDbContext --project ..\EasyGames.Infrastructure\EasyGames.Infrastructure.csproj --startup-project .
            
            Write-Host "Database recreated successfully!" -ForegroundColor Green
        } else {
            Write-Host "Operation cancelled." -ForegroundColor Yellow
        }
    }
    "3" {
        Write-Host "Generating SQL migration script..." -ForegroundColor Yellow
        dotnet ef migrations script --context AppDbContext --project ..\EasyGames.Infrastructure\EasyGames.Infrastructure.csproj --startup-project . --output ..\shop_migrations.sql
        Write-Host "SQL script generated: shop_migrations.sql" -ForegroundColor Green
        Write-Host "You can review and manually execute this script in SQL Server Management Studio." -ForegroundColor Cyan
    }
    default {
        Write-Host "Invalid choice. Exiting." -ForegroundColor Red
    }
}

Set-Location ..
Write-Host ""
Write-Host "Done! See SHOP_MANAGEMENT_SETUP.md for usage instructions." -ForegroundColor Cyan

