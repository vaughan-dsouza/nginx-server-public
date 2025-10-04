<?php
// Only handle requests through index.php
if (php_sapi_name() === 'cli-server') {
    $url  = parse_url($_SERVER["REQUEST_URI"], PHP_URL_PATH);
    $_GET['route'] = $url;
    require __DIR__ . '/index.php';
}
