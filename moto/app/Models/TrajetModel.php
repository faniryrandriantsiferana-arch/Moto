<?php
namespace App\Models;

use PDO;

/** Accès à la table trajet : tout le SQL est ici. */
class TrajetModel
{
    public function __construct(private PDO $db) {}

    public function findAll(): array
    {
        return $this->db->query('SELECT * FROM trajet ORDER BY id')->fetchAll();
    }

    public function find(int $id): ?array
    {
        $st = $this->db->prepare('SELECT * FROM trajet WHERE id = ?');
        $st->execute([$id]);
        return $st->fetch() ?: null;
    }
}
