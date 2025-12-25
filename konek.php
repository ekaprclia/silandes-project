<?php
date_default_timezone_set('Asia/Jakarta');

$hostname = 'localhost';
$username = 'root';
$password = '';
$database = 'silandes-project';

$konek = mysqli_connect($hostname, $username, $password, $database);

if (!$konek) {
    die("Koneksi ke database gagal: " . mysqli_connect_error());
}

$url_index = "http://localhost/silandes-project/";
?>

