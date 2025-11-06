<?php
// Check if this is a request for the user demo
if (isset($_GET['demo']) && $_GET['demo'] === 'users') {
    include 'simple-demo.php';
    exit;
}
?>
<!DOCTYPE html>
<html>
<head>
    <title>LaverUserSystem - Demo</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-light bg-light mb-4">
        <div class="container">
            <a class="navbar-brand" href="#">LaverUserSystem</a>
        </div>
    </nav>
    
    <div class="container">
        <h1>Laravel User Management System</h1>
        <div class="alert alert-info">
            <h4>Setup Required</h4>
            <p>To run the full Laravel application, please run these commands:</p>
            <pre><code>composer install
php artisan key:generate
php artisan migrate
php artisan db:seed
php artisan serve</code></pre>
        </div>
        
        <div class="card">
            <div class="card-header">
                <h3>Project Features</h3>
            </div>
            <div class="card-body">
                <ul class="list-group list-group-flush">
                    <li class="list-group-item">✅ User CRUD Operations (Create, Read, Update, Delete)</li>
                    <li class="list-group-item">✅ User Authentication Ready</li>
                    <li class="list-group-item">✅ MySQL Database Integration</li>
                    <li class="list-group-item">✅ Bootstrap 5 Responsive UI</li>
                    <li class="list-group-item">✅ Form Validation</li>
                    <li class="list-group-item">✅ Password Hashing</li>
                    <li class="list-group-item">✅ Sample Data Seeding</li>
                    <li class="list-group-item">✅ Pagination Support</li>
                </ul>
            </div>
        </div>
        
        <div class="mt-4">
            <div class="d-flex gap-3 mb-3">
                <a href="?demo=users" class="btn btn-success">🚀 Try Live Demo</a>
                <a href="project-overview.html" class="btn btn-info">📋 View Project Details</a>
            </div>
            
            <h4>Files Created:</h4>
            <ul>
                <li><strong>Models:</strong> app/Models/User.php</li>
                <li><strong>Controllers:</strong> app/Http/Controllers/UserController.php</li>
                <li><strong>Views:</strong> resources/views/users/ (index, create, edit, show)</li>
                <li><strong>Routes:</strong> routes/web.php</li>
                <li><strong>Migration:</strong> database/migrations/create_users_table.php</li>
                <li><strong>Seeder:</strong> database/seeders/DatabaseSeeder.php</li>
            </ul>
        </div>
    </div>
</body>
</html>