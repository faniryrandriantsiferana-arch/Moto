<?php
namespace App\Models;

use PDO;

/** Accès à la table panne : tout le SQL est ici. */
class PanneModel
{
    public function __construct(private PDO $db) {}

    public function findAll(): array
    {
        return $this->db->query('SELECT * FROM panne ORDER BY date_debut')->fetchAll();
    }

    public function find(int $id): ?array
    {
        $st = $this->db->prepare('SELECT * FROM panne WHERE id = ?');
        $st->execute([$id]);
        return $st->fetch() ?: null;
    }
}
