<?php
$route  = $_GET['route'] ?? '/';

switch ($route) {
    case '/hello':
        echo 'Hello World';
        break;
    case '/time':
        echo 'Server Time:  '. date('Y-m-d H:i:s');
        break;
    default:
        http_response_code(404);
        echo 'vaughan 404 Not Found';
}

