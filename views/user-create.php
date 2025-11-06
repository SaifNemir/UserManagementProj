<!DOCTYPE html>
<html>
<head>
    <title>Create User - LaverUserSystem</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-light bg-light mb-4">
        <div class="container">
            <a class="navbar-brand" href="simple-demo.php">LaverUserSystem</a>
        </div>
    </nav>

    <div class="container">
        <h1>Create New User</h1>
        
        <div class="row">
            <div class="col-md-8">
                <form method="POST" action="simple-demo.php?action=store">
                    <div class="mb-3">
                        <label class="form-label">Name *</label>
                        <input type="text" name="name" class="form-control" required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Email *</label>
                        <input type="email" name="email" class="form-control" required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Role</label>
                        <select name="role" class="form-control">
                            <option value="user">User</option>
                            <option value="admin">Admin</option>
                        </select>
                    </div>

                    <div class="form-check mb-3">
                        <input class="form-check-input" type="checkbox" name="active" id="active" checked>
                        <label class="form-check-label" for="active">
                            Active User
                        </label>
                    </div>

                    <div class="mb-3">
                        <button type="submit" class="btn btn-primary">Create User</button>
                        <a href="simple-demo.php" class="btn btn-secondary">Cancel</a>
                    </div>
                </form>
            </div>
            <div class="col-md-4">
                <div class="alert alert-info">
                    <h5>Demo Note</h5>
                    <p>This is a demonstration form. In the full Laravel application, this would:</p>
                    <ul>
                        <li>Validate input data</li>
                        <li>Hash the password</li>
                        <li>Save to MySQL database</li>
                        <li>Handle validation errors</li>
                        <li>Send confirmation emails</li>
                    </ul>
                </div>
            </div>
        </div>
    </div>
</body>
</html>