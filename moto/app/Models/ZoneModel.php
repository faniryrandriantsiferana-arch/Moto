<?php
namespace App\Models;

use PDO;

/** Accès à la table zone : tout le SQL est ici. */
class ZoneModel
{
    public function __construct(private PDO $db) {}

    public function findAll(): array
    {
        return $this->db->query('SELECT * FROM zone ORDER BY nom')->fetchAll();
    }

    public function find(int $id): ?array
    {
        $st = $this->db->prepare('SELECT * FROM zone WHERE id = ?');
        $st->execute([$id]);
        return $st->fetch() ?: null;
    }
}
