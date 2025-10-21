# Shop Management & POS System Setup Guide

This guide explains how to set up the new Shop Management and Point of Sale (POS) system features that have been added to the EasyGames application.

## Features Added

### 1. **Shop Management (Admin Portal)**
- Create, edit, and delete physical shop locations
- Assign shop managers to specific locations
- View shop inventory levels
- Manage shop status (active/inactive)

### 2. **Shop Manager Dashboard**
- View shop statistics and inventory levels
- Manage shop-specific inventory
- Add products from master inventory to shop stock
- Update inventory quantities
- Low stock and out-of-stock alerts

### 3. **Point of Sale (POS) System**
- Process in-store sales
- Customer lookup by phone number
- Automatic discount calculation based on membership tier
- Inventory warnings (doesn't block sales)
- Sales history and receipt generation
- Support for walk-in customers without accounts

### 4. **Membership Tiers**
- **Bronze**: 0% discount (default)
- **Silver**: 5% discount (≥$500 total purchases)
- **Gold**: 10% discount (≥$2,000 total purchases)
- **Platinum**: 15% discount (≥$5,000 total purchases)

## Database Migration

### Option 1: Automatic Migration (Recommended if starting fresh)

If you're setting up a new database or can recreate it:

```powershell
# From the project root directory
cd EasyGames.Web

# Drop and recreate the database (WARNING: This deletes all data!)
dotnet ef database drop --context AppDbContext --project ..\EasyGames.Infrastructure\EasyGames.Infrastructure.csproj --startup-project . --force

# Apply all migrations
dotnet ef database update --context AppDbContext --project ..\EasyGames.Infrastructure\EasyGames.Infrastructure.csproj --startup-project .
```

### Option 2: Manual Migration (If you have existing data)

If you already have a running database with data you want to keep, you can apply the SQL script manually:

1. **Using Package Manager Console in Visual Studio**:
   ```powershell
   # Set default project to EasyGames.Infrastructure
   # Then run:
   Update-Database -Context AppDbContext -Project EasyGames.Infrastructure -StartupProject EasyGames.Web
   ```

2. **Or use SQL Server Management Studio**:
   - Open the generated `migration_script.sql` file (if created)
   - Or manually run the SQL commands from the migration file
   - Execute only the parts that create new tables (Shops, ShopInventories, Sales, SaleItems)

### Option 3: Run the application (it will attempt to apply migrations on startup)

The application is configured to attempt migrations on first run through the seeder.

## User Roles

Three new roles have been added:

1. **Admin** (existing) - Can manage shops, products, and users
2. **ShopManager** (new) - Can manage their assigned shop's inventory
3. **ShopStaff** (new) - Can access POS system for sales

### Creating Shop Managers and Staff

1. **Log in as Admin** (admin@easygames.test / Passw0rd!)

2. **Create shops**:
   - Navigate to **Admin → Manage Shops**
   - Click "Create New Shop"
   - Fill in shop details
   - Optionally assign a manager during creation

3. **Assign roles to users**:
   - Navigate to **Admin → Manage Users**
   - For shop managers: Create or select a user, then assign "ShopManager" role
   - For shop staff: Create or select a user, then assign "ShopStaff" role
   - Assign the user as a manager to a specific shop in the Shops management page

## Usage Guide

### For Admins

**Managing Shops**:
1. Go to **Admin → Manage Shops**
2. Create new shops with name, address, contact info
3. Assign managers to shops
4. View and manage inventory for each shop

### For Shop Managers

**Dashboard**:
1. Log in with shop manager credentials
2. Navigate to **Shop Manager → Dashboard**
3. View statistics: total products, low stock alerts, inventory value

**Managing Inventory**:
1. Go to **Shop Manager → Inventory**
2. Add products from master inventory to your shop
3. Update quantities as needed
4. Remove products no longer stocked

### For Shop Staff (and Managers)

**Using the POS System**:

1. **Access POS**:
   - Click **POS** in the navigation
   - Select your shop location

2. **Customer Lookup** (Optional):
   - Enter customer's phone number
   - System displays membership tier and discount percentage
   - If not found, you can still complete the sale

3. **Add Items to Cart**:
   - Click "Add to Cart" on products
   - Quantities can be adjusted in cart
   - System shows stock warnings but doesn't prevent sale

4. **Complete Sale**:
   - Review cart totals (with any applicable discounts)
   - Optionally enter customer name
   - Click "Complete Sale"
   - Print receipt if needed

5. **View Sales History**:
   - Click "Sales History" to view past transactions
   - View individual receipts

## System Requirements

The POS system requires:
- Products in the master inventory (managed by Admin)
- Shop locations created (by Admin)
- Shop inventory stocked (by Shop Manager)
- Staff assigned to shops (ShopManager or ShopStaff roles)

## Key Features Behavior

### Inventory Management
- **Shop inventory is separate from master inventory**
- Shop managers can only add products that exist in master inventory
- Inventory updates are tracked with timestamps
- Low stock warnings appear when quantity < 5

### POS Sales Processing
- **Stock warnings don't block sales** (as per requirements)
- Negative inventory is allowed for real-world discrepancies
- Discounts are automatically calculated based on membership tier
- Walk-in customers without accounts can make purchases
- All sales are recorded for tracking and reporting

### Membership Tier Progression
- Tiers automatically upgrade based on lifetime purchases
- Discounts apply immediately during POS transactions
- Purchase history is maintained per customer

## Testing the System

### Quick Test Workflow:

1. **As Admin**:
   - Create a shop: "Main Street Store"
   - Create a user and assign ShopManager role
   - Assign the user as manager of "Main Street Store"

2. **As Shop Manager**:
   - Log in with manager credentials
   - Go to Inventory
   - Add some products from master inventory

3. **As Shop Staff** (or Manager):
   - Go to POS
   - Select the shop
   - Test customer lookup with a phone number
   - Add items to cart
   - Complete a test sale

## Troubleshooting

### "No Shop Assigned" Error
- Admin must assign the ShopManager user to a specific shop
- Go to Admin → Manage Shops → Edit → Select the manager

### Products Not Showing in Shop Inventory
- Products must first exist in master inventory (Admin → Manage Products)
- Shop Manager must add them to shop inventory

### POS Not Accessible
- User must have ShopStaff, ShopManager, or Admin role
- Shop must have inventory items

### Migration Errors
- If migration fails due to existing tables, the old migrations weren't tracked
- Use Option 2 (manual migration) or recreate the database

## Navigation

- **Admin**: Admin dropdown → Manage Shops
- **Shop Manager**: Shop Manager dropdown → Dashboard / Inventory  
- **POS**: POS link in main navigation (for staff/managers)

## Security Notes

- Shop Managers can only manage their assigned shop
- Shop Staff can access POS for any active shop
- Customer phone numbers are used for lookup but not required
- All sales are logged with staff member ID for accountability

---

For additional support or questions, please refer to the main README.md or contact the development team.

