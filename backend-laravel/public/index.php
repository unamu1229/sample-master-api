<?php

define('LARAVEL_START', microtime(true));

// Register the Composer autoloader...
require __DIR__.'/../vendor/autoload.php';

// Bootstrap Laravel and handle the request...
(require_once __DIR__.'/../bootstrap/app.php')
    ->make(Illuminate\Contracts\Http\Kernel::class)
    ->handle(
        $request = Illuminate\Http\Request::capture()
    )
    ->send();
