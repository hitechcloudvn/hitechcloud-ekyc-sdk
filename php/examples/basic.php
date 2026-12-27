<?php

// Example: credentials come from HITECHCLOUD_EKYC_KEY / HITECHCLOUD_EKYC_SECRET.
// Run from the repository root after `composer install`: php php/examples/basic.php

declare(strict_types=1);

require __DIR__ . '/../../vendor/autoload.php';

use HiTechCloud\Ekyc\EkycClient;
use HiTechCloud\Ekyc\Exception\ApiError;

$client = new EkycClient();

try {
    $result = $client->usage->getUsage();
    echo json_encode($result, JSON_PRETTY_PRINT | JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES), PHP_EOL;
} catch (ApiError $error) {
    fwrite(STDERR, sprintf("HTTP %d %s: %s\n", $error->status, $error->errorCode ?? '', $error->getMessage()));
    exit(1);
}
