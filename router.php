<?php
// PHP Router for LaverUserSystem Demo

$uri = $_SERVER['REQUEST_URI'];
$path = parse_url($uri, PHP_URL_PATH);
$query = parse_url($uri, PHP_URL_QUERY);

// Handle different routes
switch ($path) {
    case '/':
        // Check if demo parameter is requested
        if (isset($_GET['demo']) && $_GET['demo'] === 'users') {
            include 'simple-demo.php';
            exit;
        }
        // Default to demo.php
        include 'demo.php';
        break;
        
    case '/simple-demo.php':
    case '/demo':
    case '/users':
        include 'simple-demo.php';
        break;
        
    case '/project-overview.html':
    case '/overview':
        include 'project-overview.html';
        break;
        
    case '/index.html':
        include 'index.html';
        break;
        
    default:
        // Check if file exists
        $file = ltrim($path, '/');
        if (file_exists($file) && is_file($file)) {
            return false; // Let PHP serve the file
        }
        
        // 404 - redirect to main page
        header('Location: /');
        exit;
}
?>