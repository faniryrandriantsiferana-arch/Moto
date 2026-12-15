<?php ob_start(); ?>
<h1>Test de la base</h1>
<p><a href="/">&larr; Retour</a></p>

<h2>find(1) sur moto</h2>
<?php if ($motoUn === null): ?>
  <p style="color:#b00">Aucune moto avec l'id 1</p>
<?php else: ?>
  <p>Moto n°<?= $motoUn['id'] ?> : <?= htmlspecialchars($motoUn['immatriculation']) ?></p>
<?php endif; ?>

<?php foreach ($tables as $nom => $lignes): ?>
  <h2><?= htmlspecialchars($nom) ?> (<?= count($lignes) ?> lignes)</h2>
  <?php if (empty($lignes)): ?>
    <p style="color:#b00">Table vide</p>
  <?php else: ?>
    <table>
      <tr>
        <?php foreach (array_keys($lignes[0]) as $colonne): ?>
          <th><?= htmlspecialchars($colonne) ?></th>
        <?php endforeach; ?>
      </tr>
      <?php foreach ($lignes as $ligne): ?>
        <tr>
          <?php foreach ($ligne as $valeur): ?>
            <td><?= htmlspecialchars((string) $valeur) ?></td>
          <?php endforeach; ?>
        </tr>
      <?php endforeach; ?>
    </table>
  <?php endif; ?>
<?php endforeach; ?>
<?php $content = ob_get_clean(); include __DIR__ . '/layout.php'; ?>
