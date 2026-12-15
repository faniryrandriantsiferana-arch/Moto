<?php
namespace App\Models;

use PDO;

/** Accès à la table versement_minimum : tout le SQL est ici. */
class VersementMinimumModel
{
    public function __construct(private PDO $db) {}

    public function findAll(): array
    {
        return $this->db->query('SELECT * FROM versement_minimum ORDER BY date_effet')->fetchAll();
    }

    public function find(int $id): ?array
    {
        $st = $this->db->prepare('SELECT * FROM versement_minimum WHERE id = ?');
        $st->execute([$id]);
        return $st->fetch() ?: null;
    }
}
