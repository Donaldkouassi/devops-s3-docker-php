<?php
$release = trim(file_get_contents(__DIR__ . '/release.txt'));
$title = 'Mon application PHP conteneurisée avec Apache';
$title .= $release === '1.1.0' ? ' (livraison 1.1.0)' : ' (test bind mount)';
?>
<!doctype html><html lang="fr"><meta charset="utf-8"><title>TP Docker PHP</title>
<style>body{font:1rem/1.5 Arial;margin:3rem}code{background:#eee;padding:.2rem}</style>
<h1><?= htmlspecialchars($title) ?></h1>
<p>Version applicative : <strong><?= htmlspecialchars(getenv('APP_VERSION') ?: $release) ?></strong></p>
<p>Conteneur : <code><?= htmlspecialchars(gethostname()) ?></code></p>
<p>Date du serveur : <?= gmdate('Y-m-d H:i:s') ?> UTC</p>
<p>Version PHP : <?= PHP_VERSION ?></p>
<a href="/info.php">Informations sur l’application</a></html>
