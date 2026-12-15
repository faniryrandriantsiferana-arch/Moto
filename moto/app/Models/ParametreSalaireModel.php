<?php
namespace App\Models;

use PDO;

/** Accès à la table parametre_salaire : tout le SQL est ici. */
class ParametreSalaireModel
{
    public function __construct(private PDO $db) {}

    public function findAll(): array
    {
        return $this->db->query('SELECT * FROM parametre_salaire ORDER BY date_effet')->fetchAll();
    }

    public function find(int $id): ?array
    {
        $st = $this->db->prepare('SELECT * FROM parametre_salaire WHERE id = ?');
        $st->execute([$id]);
        return $st->fetch() ?: null;
    }
}
