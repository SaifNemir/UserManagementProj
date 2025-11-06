<!DOCTYPE html>
<html>
<head>
    <title>User Details - LaverUserSystem</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-light bg-light mb-4">
        <div class="container">
            <a class="navbar-brand" href="simple-demo.php">LaverUserSystem</a>
        </div>
    </nav>

    <div class="container">
        <h1>User Details</h1>
        
        <div class="card">
            <div class="card-header">
                <h3><?= htmlspecialchars($user['name']) ?></h3>
            </div>
            <div class="card-body">
                <dl class="row">
                    <dt class="col-sm-3">ID:</dt>
                    <dd class="col-sm-9"><?= $user['id'] ?></dd>
                    
                    <dt class="col-sm-3">Name:</dt>
                    <dd class="col-sm-9"><?= htmlspecialchars($user['name']) ?></dd>
                    
                    <dt class="col-sm-3">Email:</dt>
                    <dd class="col-sm-9"><?= htmlspecialchars($user['email']) ?></dd>
                    
                    <dt class="col-sm-3">Role:</dt>
                    <dd class="col-sm-9">
                        <span class="badge bg-<?= $user['role'] === 'admin' ? 'danger' : 'secondary' ?>">
                            <?= $user['role'] ?>
                        </span>
                    </dd>
                    
                    <dt class="col-sm-3">Status:</dt>
                    <dd class="col-sm-9">
                        <span class="badge bg-<?= $user['active'] ? 'success' : 'warning' ?>">
                            <?= $user['active'] ? 'Active' : 'Inactive' ?>
                        </span>
                    </dd>
                </dl>
            </div>
        </div>
        
        <div class="mt-3">
            <a href="simple-demo.php" class="btn btn-secondary">← Back to Users</a>
            <a href="#" class="btn btn-primary">Edit User</a>
        </div>
    </div>
</body>
</html>