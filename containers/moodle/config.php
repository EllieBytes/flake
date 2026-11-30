<?php

unset($CFG);
global $CFG;
$CFG = new stdClass();

$CFG->dboptions = [
    "dbpersist" => false,
    "dbsocket" => false,
    "dbcollation" => "utf8mb4_unicode_ci",
];

if (getenv("MOODLE_REVERSE_PROXY") === "true") {
    $CFG->reverseproxy = true;
}

if (getenv("MOODLE_DEBUG") === "true") {
    @error_reporting(E_ALL | E_STRICT);
    @ini_set("display_errors", "1");
    $CFG->debug = E_ALL | E_STRICT;
    $CFG->debugdisplay = 1;
}

require_once __DIR__ . "/lib/setup.php";
