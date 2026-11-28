# Minutes of Meetings (MoM) – Admin Panel

A web-based admin panel for managing organisational meetings and their minutes: departments, staff, meeting types, venues, meetings, and who attended each meeting. It includes a dashboard with summary cards and charts, searchable and paginated lists, photo upload for staff, and Excel export for every module.

Built with **ASP.NET Core MVC (.NET 10)** and **SQL Server**, using ADO.NET with stored procedures for all data access.

---

## Features

- **Login and logout** with a session-based user (default admin account included in the SQL script)
- **Dashboard** with summary counts, recent meetings and ApexCharts charts of meetings and staff distribution
- **Department management**
- **Meeting type management**
- **Meeting venue management**
- **Staff management** with department, contact details and profile photo upload
- **Meeting management**: date, venue, type, department, description and agenda/document path
- **Meeting members (attendance)**: link staff to a meeting and mark them present or absent, with remarks
- **Search, page-size selector and pagination** on every list screen
- **Export to Excel (.xlsx)** from every list screen, using ClosedXML
- Delete confirmation prompts and success/error messages
- Responsive Bootstrap admin layout

---

## Tech Stack

| Layer | Technology |
| ----- | ---------- |
| Framework | ASP.NET Core MVC, .NET 10 |
| Language | C# |
| Database | SQL Server / SQL Server Express |
| Data access | ADO.NET (`Microsoft.Data.SqlClient` 6.1.4) with stored procedures |
| Excel export | ClosedXML 0.105.0 |
| Authentication | Session-based |
| Frontend | Razor views, Bootstrap admin template, ApexCharts, Bootstrap Icons, Boxicons |

---

## Project Structure

```
MOM-ADMIN/
├── Controllers/             # Login, Home (dashboard), Department, MeetingType,
│                            # MeetingVenue, StaffMember, Meeting, MeetingMember
├── Models/                  # Entity and login models with validation attributes
├── Views/                   # Razor views (List and AddEdit screens per module)
├── wwwroot/
│   ├── assets/              # Template CSS, JS, images and vendor libraries
│   └── uploads/staff/       # Uploaded staff photos
├── TABLES,SP.sql            # Tables and stored procedures (including MOM_User)
├── MOM_User.sql             # MOM_User table, admin seed and login procedures only
├── datainsert.sql           # Sample data
├── Program.cs               # App startup, session and routing
├── appsettings.json         # Connection string
└── Minutes_Of_Meetings.slnx # Solution file
```

---

## Database Design

Seven tables:

| Table | Purpose |
| ----- | ------- |
| `MOM_Department` | Departments |
| `MOM_MeetingType` | Types of meetings, with remarks |
| `MOM_MeetingVenue` | Venues |
| `MOM_Staff` | Staff members (belong to a department, optional photo) |
| `MOM_Meetings` | Meetings (date, venue, type, department, description, document path) |
| `MOM_MeetingMember` | Attendance: which staff attended which meeting, present/absent, remarks |
| `MOM_User` | Application login users |

Relationships:

- `MOM_Staff` → `MOM_Department`
- `MOM_Meetings` → `MOM_MeetingVenue`, `MOM_MeetingType`, `MOM_Department`
- `MOM_MeetingMember` → `MOM_Meetings`, `MOM_Staff`

Unique constraints: department name, meeting type name, venue name, staff email address, user name, user email, and the (`MeetingID`, `StaffID`) pair so a person cannot be added twice to the same meeting.

Stored procedures follow the pattern `PR_MOM_<Table>_Insert`, `_Update`, `_Delete`, `_SelectAll` (with an optional `@SearchText`) and `_SelectByPK`. Login uses `PR_MOM_User_SelectForLogin`.

---

## Prerequisites

- [.NET 10 SDK](https://dotnet.microsoft.com/download)
- SQL Server or SQL Server Express
- SQL Server Management Studio (SSMS) or Azure Data Studio
- Visual Studio 2022+ or VS Code

NuGet packages (ClosedXML and Microsoft.Data.SqlClient) are restored automatically on build.

---

## Getting Started

### 1. Create the database

In SSMS, create an empty database named **`MOM`**.

### 2. Create the tables and stored procedures

Open `TABLES,SP.sql` and run it against the `MOM` database. Read these notes first, because the script is written to be run in pieces:

- Six procedures use `ALTER PROCEDURE` (`SelectAll` for MeetingType, MeetingVenue, Meetings, Staff and MeetingMember, plus `PR_MOM_Department_Delete`). On a new database, change them to `CREATE PROCEDURE`.
- `CREATE PROCEDURE` must be the first statement in a batch, so add a `GO` line between procedures (or run them one at a time).
- Skip the cleanup block (`TRUNCATE`, `DELETE FROM` and `DBCC CHECKIDENT`). It only resets data.
- The script already creates `MOM_User`, seeds the admin account and creates the login procedures. Run `MOM_User.sql` **only** if you are not using that section, never both.

### 3. Load sample data (optional)

Run `datainsert.sql`. It adds sample departments, meeting types, venues, staff, meetings and attendance records.

### 4. Set the connection string

The project ships with `Server=DESKTOP-IUHMVRL\SQLEXPRESS`, which will not exist on your machine.

1. Update `ConnectionStrings:DefaultConnection` in `appsettings.json`:

   ```json
   "ConnectionStrings": {
     "DefaultConnection": "Server=YOUR_SERVER\\SQLEXPRESS;Database=MOM;Trusted_Connection=True;TrustServerCertificate=True;"
   }
   ```

2. **Also update the controllers.** Only `LoginController` reads `appsettings.json`. The other seven controllers contain the same connection string as a literal (38 places). Use Find and Replace in Files (Visual Studio: `Ctrl+Shift+H`) to replace `DESKTOP-IUHMVRL\\SQLEXPRESS` with your server name.

### 5. Run the application

```bash
dotnet restore
dotnet run
```

Open `http://localhost:5184`. For HTTPS use `dotnet run --launch-profile https` and open `https://localhost:7125`.

The app opens on the login page.

### Default login

| Field | Value |
| ----- | ----- |
| Username or email | `admin` or `admin@example.com` |
| Password | `Admin@123` |

Change this password before sharing or deploying the project.

---

## Using the Application

1. **Set up the masters first:** Departments, Meeting Types and Meeting Venues.
2. **Add staff** under a department, with an optional photo.
3. **Schedule a meeting** by choosing a date, venue, type and department.
4. **Record attendance** in Meeting Members by selecting the meeting and the staff member, then marking present or absent.
5. Use the **search box**, **entries per page** selector and pagination on any list, and the **Export** button to download it as Excel.

---

## Known Limitations and Security Notes

This is an academic project. Before any real deployment:

- **Pages are not protected by login.** The session is set at login, but only the login page checks it. Other pages can be opened directly by URL without logging in. Add an authorization filter or a session check on every controller.
- **Passwords are stored and compared in plain text** in `MOM_User`. Use hashing (for example BCrypt or ASP.NET Core `PasswordHasher`).
- **The connection string is hard-coded** in seven controllers instead of being read from configuration.
- **Meeting cancellation is not saved.** The form and table have cancellation fields (`IsCancelled`, date and reason), but the save procedures do not store them.
- **No registration page.** A user model and register procedures exist, but there is no register screen. Add users with SQL for now.
- **Agenda/document path is a text field.** There is no file upload for meeting documents.
- **Staff photo upload has no file type or size check.**
- **Deleting a department also deletes its meetings and staff** (see `PR_MOM_Department_Delete`), unless database constraints block it.

---

## Author

Bhaumik – B.Tech CSE, Darshan Institute of Engineering & Technology
