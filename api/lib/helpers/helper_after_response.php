<?php
declare(strict_types=1);

if (!function_exists('after_response')) {
    /**
     * Runs $task after the response has reached the client. Used for slow outbound work,
     * such as sending an email, whose duration would otherwise tell the caller which
     * branch was taken (account exists or not). Under PHP-FPM the task runs after
     * fastcgi_finish_request(); elsewhere (CLI, tests) it runs at once.
     */
    function after_response(callable $task): void
    {
        if (PHP_SAPI !== 'fpm-fcgi' || !function_exists('fastcgi_finish_request')) {
            $task();
            return;
        }
        register_shutdown_function(static function () use ($task): void {
            @fastcgi_finish_request();
            try {
                $task();
            } catch (Throwable $error) {
                error_log('after_response task failed: ' . get_class($error));
            }
        });
    }
}
