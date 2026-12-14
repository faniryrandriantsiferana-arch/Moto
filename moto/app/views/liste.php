<?php ob_start(); ?>
<h1>Liste des étudiants</h1>
<?php $content = ob_get_clean(); include __DIR__ . '/layout.php'; ?>
