# Saffron & Spoon

A restaurant ordering system built with **ASP.NET Web Forms (C#)** and **SQL Server**.

Saffron & Spoon is the Open-Ended Lab (OEL) project for the **Advanced Programming Lab** course, BSCS Semester 4, at the **National University of Modern Languages (NUML), Rawalpindi Campus**.

## Features

- **User authentication** — sign-up and sign-in with session management and cookies
- **Dashboard** — personalised landing page after login
- **Dynamic menu catalog** — dishes loaded from the database with prices
- **Cart** — add items, adjust quantities, and see live totals
- **Order placement** — checkout with an order confirmation page
- **Master page layout** — consistent site-wide design with `Site1.Master`
- **SQL Server database** — users, menu items, and orders stored in `SaffronSpoonDB`

## Tech Stack

| Layer | Technology |
|---|---|
| Frontend | ASP.NET Web Forms, Bootstrap, jQuery |
| Backend | C# (.NET Framework) |
| Database | SQL Server (LocalDB), ADO.NET |
| IDE | Visual Studio |

## Team

- Farhan Ali
- Shaheer Shahnawaz
- Hassaan Ahmad
- Zainab Bano

**Instructor:** Tayyab Hussain

## Getting Started

### Prerequisites

- Visual Studio (with ASP.NET and web development workload)
- SQL Server LocalDB (installed with Visual Studio)

### Setup

1. **Create the database** — open SQL Server Management Studio, connect to `(localdb)\MSSQLLocalDB`, and run the script in [`Database_Creation.txt`](Database_Creation.txt). This creates the `SaffronSpoonDB` database and its tables.
2. **Open the solution** — open `ProjectFolder_AP.sln` in Visual Studio.
3. **Restore NuGet packages** — right-click the solution and choose *Restore NuGet Packages*.
4. **Run** — press `F5`. The app starts on the home page; create an account from **Sign Up**, then sign in to browse the menu and place an order.

> **Note:** menu and logo images live under `ProjectFolder_AP/Images/`. If an image is missing, add your own file with the same name in that folder.

## Project Structure

```
Saffron-Spoon/
├── ProjectFolder_AP.sln          # Visual Studio solution
├── Database_Creation.txt         # SQL script to create SaffronSpoonDB
└── ProjectFolder_AP/             # ASP.NET Web Forms project
    ├── Default.aspx              # Home page
    ├── Signup.aspx               # User registration
    ├── Login.aspx                # User sign-in
    ├── Dashboard.aspx            # Post-login dashboard
    ├── Menu.aspx                 # Menu catalog
    ├── Cart.aspx                 # Shopping cart
    ├── OrderConfirmation.aspx    # Order confirmation
    ├── Site1.Master              # Master page layout
    ├── Content/                  # Stylesheets
    ├── Scripts/                  # JavaScript
    └── Web.config                # App + database configuration
```
