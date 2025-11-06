<!DOCTYPE html>
<html>
<head>
    <title>Users - LaverUserSystem Demo</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-light bg-light mb-4">
        <div class="container">
            <a class="navbar-brand" href="simple-demo.php">LaverUserSystem</a>
            <div class="navbar-nav ms-auto">
                <a class="nav-link" href="simple-demo.php">Users</a>
                <a class="nav-link" href="simple-demo.php?action=create">Create User</a>
            </div>
        </div>
    </nav>

    <div class="container">
        <div class="d-flex justify-content-between align-items-center mb-3">
            <h1>User Management</h1>
            <a href="simple-demo.php?action=create" class="btn btn-primary">Create User</a>
        </div>

        <div class="alert alert-info">
            <strong>Demo Mode:</strong> This is a simplified demo of the Laravel User Management System. 
            For full functionality, run <code>composer install</code> and the Laravel commands.
        </div>

        <table class="table table-striped">
            <thead>
                <tr>
                    <th>#</th>
                    <th>Name</th>
                    <th>Email</th>
                    <th>Role</th>
                    <th>Status</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <?php foreach($demo->getUsers() as $user): ?>
                <tr>
                    <td><?= $user['id'] ?></td>
                    <td><a href="simple-demo.php?action=show&id=<?= $user['id'] ?>"><?= htmlspecialchars($user['name']) ?></a></td>
                    <td><?= htmlspecialchars($user['email']) ?></td>
                    <td>
                        <span class="badge bg-<?= $user['role'] === 'admin' ? 'danger' : 'secondary' ?>">
                            <?= $user['role'] ?>
                        </span>
                    </td>
                    <td>
                        <span class="badge bg-<?= $user['active'] ? 'success' : 'warning' ?>">
                            <?= $user['active'] ? 'Active' : 'Inactive' ?>
                        </span>
                    </td>
                    <td>
                        <a href="simple-demo.php?action=show&id=<?= $user['id'] ?>" class="btn btn-sm btn-info">View</a>
                        <a href="#" class="btn btn-sm btn-secondary">Edit</a>
                    </td>
                </tr>
                <?php endforeach; ?>
            </tbody>
        </table>

        <div class="mt-4">
            <h4>Laravel Files Created:</h4>
            <div class="row">
                <div class="col-md-6">
                    <ul class="list-group">
                        <li class="list-group-item">✅ User Model</li>
                        <li class="list-group-item">✅ UserController</li>
                        <li class="list-group-item">✅ Migration Files</li>
                        <li class="list-group-item">✅ Database Seeder</li>
                    </ul>
                </div>
                <div class="col-md-6">
                    <ul class="list-group">
                        <li class="list-group-item">✅ Blade Templates</li>
                        <li class="list-group-item">✅ Routes Configuration</li>
                        <li class="list-group-item">✅ Bootstrap Configuration</li>
                        <li class="list-group-item">✅ Environment Setup</li>
                    </ul>
                </div>
            </div>
        </div>
    </div>
</body>
</html>