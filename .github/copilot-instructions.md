# Copilot Instructions for LaverUserSystem

## Project Overview
This is a Laravel 11 user management system with a dual-mode architecture:
- **Laravel mode**: Full framework with Eloquent models, migrations, and Blade views (`app/`, `routes/web.php`)  
- **Standalone mode**: Simple PHP demo accessible via custom router (`router.php`, `simple-demo.php`)

## Architecture Patterns

### Dual Entry Points
- **Laravel development**: Use `php artisan serve` or VS Code task "Start PHP Server"
- **Standalone demo**: Access via `router.php` with custom routing to `simple-demo.php`
- Root route `/` redirects to `/users` for user listing

### User Data Structure
Users have 5 core fields: `name`, `email`, `password`, `role`, `active` (boolean).
- Passwords are **always** hashed via `Hash::make()` 
- Email uniqueness enforced with `unique:users,email,{id}` pattern for updates
- `active` boolean determines user status (checkbox handling in forms)

### Form Handling Conventions
- Use `$request->has('active')` for checkbox boolean conversion (unchecked = false)
- Password updates: empty password = keep existing, otherwise hash new value
- Validation uses `confirmed` rule for password confirmation fields

## Key Workflows

### Development Setup (Windows-optimized)
1. `composer install` 
2. Copy `.env.example` to `.env`, configure MySQL credentials
3. `php artisan key:generate`
4. `php artisan migrate && php artisan db:seed`
5. Use VS Code task "Start PHP Server" or `php artisan serve`

### Database Seeding Pattern
Default admin user: `admin@example.com` / `password` (always seed this for testing).
Use `UserFactory::count(10)->create()` for additional sample users.

## File Organization

### Controllers (`app/Http/Controllers/UserController.php`)
Standard Laravel resource controller with password hashing logic.
Key pattern: conditional password hashing in `update()` method.

### Views (`resources/views/users/`)
- `index.blade.php`: Paginated table with inline delete forms
- Bootstrap 5 styling with `@extends('layouts.app')`
- Use `route()` helper for all internal links

### Standalone Mode (`simple-demo.php`)
Self-contained user management with hardcoded data array.
Routing via `$_GET['action']` parameter (list, show, create, store).

## Integration Points

### Database Layer
- Single migration: `2025_11_06_create_users_table.php`
- Model uses `$fillable`, `$hidden`, and `$casts` for `active` boolean
- No soft deletes implemented (hard delete via `destroy()`)

### Authentication Ready
Project scaffolded for Laravel Breeze integration but no auth middleware active.
Role field exists but no role-based authorization implemented.

## Development Commands

### VS Code Tasks (Windows cmd.exe)
- "Start PHP Server": Background task using `php -S localhost:8000 router.php`
- "Laravel Setup (Full)": Runs complete setup via `setup-laravel.bat`
- "Install Composer Dependencies": Standard `composer install`

### Artisan Commands
- Migration: `php artisan migrate`
- Seeding: `php artisan db:seed` (creates admin user + 10 sample users)
- Server: `php artisan serve` (Laravel mode only)

## Testing Strategy
Feature tests recommended for:
- CRUD operations with validation scenarios
- Password hashing/update logic
- Email uniqueness constraints
- Role assignment patterns

Refer to `notes.txt` for detailed edge cases and business logic specifications.