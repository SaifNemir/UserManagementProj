<?php
require_once __DIR__ . '/vendor/autoload.php';

// Simple demo of user management system
class SimpleUserDemo {
    private $users = [
        ['id' => 1, 'name' => 'Admin User', 'email' => 'admin@example.com', 'role' => 'admin', 'active' => true],
        ['id' => 2, 'name' => 'John Doe', 'email' => 'john@example.com', 'role' => 'user', 'active' => true],
        ['id' => 3, 'name' => 'Jane Smith', 'email' => 'jane@example.com', 'role' => 'user', 'active' => false],
        ['id' => 4, 'name' => 'Bob Wilson', 'email' => 'bob@example.com', 'role' => 'user', 'active' => true],
    ];
    
    public function index() {
        $action = $_GET['action'] ?? 'list';
        $id = $_GET['id'] ?? null;
        
        switch($action) {
            case 'show':
                return $this->show($id);
            case 'create':
                return $this->createForm();
            case 'store':
                return $this->store();
            default:
                return $this->listUsers();
        }
    }
    
    private function listUsers() {
        ob_start();
        include __DIR__ . '/views/user-list.php';
        return ob_get_clean();
    }
    
    private function show($id) {
        $user = array_values(array_filter($this->users, function($u) use ($id) {
            return $u['id'] == $id;
        }))[0] ?? null;
        
        if (!$user) {
            return $this->listUsers();
        }
        
        ob_start();
        include __DIR__ . '/views/user-show.php';
        return ob_get_clean();
    }
    
    private function createForm() {
        ob_start();
        include __DIR__ . '/views/user-create.php';
        return ob_get_clean();
    }
    
    private function store() {
        // This is just a demo - in real Laravel this would save to database
        $newUser = [
            'id' => count($this->users) + 1,
            'name' => $_POST['name'] ?? '',
            'email' => $_POST['email'] ?? '',
            'role' => $_POST['role'] ?? 'user',
            'active' => isset($_POST['active'])
        ];
        
        $this->users[] = $newUser;
        
        // Redirect to list (in demo, just show message)
        return $this->listUsers();
    }
    
    public function getUsers() {
        return $this->users;
    }
}

$demo = new SimpleUserDemo();
echo $demo->index();
?>