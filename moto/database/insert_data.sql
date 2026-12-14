-- moto
INSERT INTO moto (id, immatriculation) VALUES (1, '1234 TAB');
INSERT INTO moto (id, immatriculation) VALUES (2, '5678 TBA');
INSERT INTO moto (id, immatriculation) VALUES (3, '9012 TBC');
INSERT INTO moto (id, immatriculation) VALUES (4, '3456 TBD');

-- livreur
INSERT INTO livreur (id, nom) VALUES (1, 'Rakoto');
INSERT INTO livreur (id, nom) VALUES (2, 'Rabe');
INSERT INTO livreur (id, nom) VALUES (3, 'Randria');
INSERT INTO livreur (id, nom) VALUES (4, 'Rasoa');

-- depot
INSERT INTO depot (id, nom) VALUES (1, 'Andraharo');
INSERT INTO depot (id, nom) VALUES (2, 'Anosy');

-- zone
INSERT INTO zone (id, nom) VALUES (1, 'Analakely');
INSERT INTO zone (id, nom) VALUES (2, 'Ivandry');
INSERT INTO zone (id, nom) VALUES (3, 'Ankorondrano');
INSERT INTO zone (id, nom) VALUES (4, 'Itaosy');

-- trajet
INSERT INTO trajet (id, depot_id, zone_id, distance_km) VALUES (1, 1, 1, 12);
INSERT INTO trajet (id, depot_id, zone_id, distance_km) VALUES (2, 1, 2, 9);
INSERT INTO trajet (id, depot_id, zone_id, distance_km) VALUES (3, 1, 3, 6);
INSERT INTO trajet (id, depot_id, zone_id, distance_km) VALUES (4, 1, 4, 18);
INSERT INTO trajet (id, depot_id, zone_id, distance_km) VALUES (5, 2, 1, 5);
INSERT INTO trajet (id, depot_id, zone_id, distance_km) VALUES (6, 2, 2, 14);
INSERT INTO trajet (id, depot_id, zone_id, distance_km) VALUES (7, 2, 3, 10);
INSERT INTO trajet (id, depot_id, zone_id, distance_km) VALUES (8, 2, 4, 16);

-- tournee
INSERT INTO tournee (id, moto_id, livreur_id, trajet_id, date_debut, date_fin, recette, carburant) VALUES (1, 1, 1, 1, '2026-11-02 08:00', '2026-11-02 09:30', 25000, 4000);
INSERT INTO tournee (id, moto_id, livreur_id, trajet_id, date_debut, date_fin, recette, carburant) VALUES (2, 1, 1, 2, '2026-11-02 10:00', '2026-11-02 11:00', 20000, 3000);
INSERT INTO tournee (id, moto_id, livreur_id, trajet_id, date_debut, date_fin, recette, carburant) VALUES (3, 2, 2, 5, '2026-11-02 08:15', '2026-11-02 09:00', 15000, 2000);
INSERT INTO tournee (id, moto_id, livreur_id, trajet_id, date_debut, date_fin, recette, carburant) VALUES (4, 2, 2, 7, '2026-11-02 09:30', '2026-11-02 10:45', 18000, 3500);
INSERT INTO tournee (id, moto_id, livreur_id, trajet_id, date_debut, date_fin, recette, carburant) VALUES (5, 2, 1, 6, '2026-11-03 08:00', '2026-11-03 09:45', 30000, 4500);
INSERT INTO tournee (id, moto_id, livreur_id, trajet_id, date_debut, date_fin, recette, carburant) VALUES (6, 3, 3, 4, '2026-11-03 09:00', '2026-11-03 11:00', 42000, 6000);
INSERT INTO tournee (id, moto_id, livreur_id, trajet_id, date_debut, date_fin, recette, carburant) VALUES (7, 4, 4, 3, '2026-11-16 07:30', '2026-11-16 08:15', 22000, 2000);
INSERT INTO tournee (id, moto_id, livreur_id, trajet_id, date_debut, date_fin, recette, carburant) VALUES (8, 4, 4, 8, '2026-11-16 09:00', '2026-11-16 10:45', 35000, 5500);
INSERT INTO tournee (id, moto_id, livreur_id, trajet_id, date_debut, date_fin, recette, carburant) VALUES (9, 1, 2, 1, '2026-11-16 08:00', '2026-11-16 09:15', 28000, 4000);
INSERT INTO tournee (id, moto_id, livreur_id, trajet_id, date_debut, date_fin, recette, carburant) VALUES (10, 1, 1, 4, '2026-11-30 08:00', '2026-11-30 10:00', 48000, 6000);
INSERT INTO tournee (id, moto_id, livreur_id, trajet_id, date_debut, date_fin, recette, carburant) VALUES (11, 4, 4, 5, '2026-11-30 08:30', '2026-11-30 09:10', 16000, 1800);
INSERT INTO tournee (id, moto_id, livreur_id, trajet_id, date_debut, date_fin, recette, carburant) VALUES (12, 1, 3, 2, '2026-12-01 08:00', '2026-12-01 09:00', 24000, 3000);
INSERT INTO tournee (id, moto_id, livreur_id, trajet_id, date_debut, date_fin, recette, carburant) VALUES (13, 1, 3, 6, '2026-12-01 09:30', '2026-12-01 11:00', 27000, 4500);
INSERT INTO tournee (id, moto_id, livreur_id, trajet_id, date_debut, date_fin, recette, carburant) VALUES (14, 2, 2, 3, '2026-12-01 08:00', '2026-12-01 08:45', 19000, 2000);
INSERT INTO tournee (id, moto_id, livreur_id, trajet_id, date_debut, date_fin, recette, carburant) VALUES (15, 3, 3, 1, '2026-12-07 08:00', '2026-12-07 09:30', 26000, 4000);
INSERT INTO tournee (id, moto_id, livreur_id, trajet_id, date_debut, date_fin, recette, carburant) VALUES (16, 3, 3, 7, '2026-12-07 10:00', '2026-12-07 11:15', 21000, 3500);
INSERT INTO tournee (id, moto_id, livreur_id, trajet_id, date_debut, date_fin, recette, carburant) VALUES (17, 4, 1, 8, '2026-12-07 13:00', '2026-12-07 15:00', 50000, 5500);
INSERT INTO tournee (id, moto_id, livreur_id, trajet_id, date_debut, date_fin, recette, carburant) VALUES (18, 1, 4, 3, '2026-12-14 08:00', '2026-12-14 08:45', 17000, 2000);

-- panne
INSERT INTO panne (id, moto_id, date_debut, date_fin) VALUES (1, 4, '2026-11-09', '2026-11-11');
INSERT INTO panne (id, moto_id, date_debut, date_fin) VALUES (2, 3, '2026-11-28', '2026-12-03');
INSERT INTO panne (id, moto_id, date_debut, date_fin) VALUES (3, 2, '2026-12-12', NULL);

-- versement_minimum
INSERT INTO versement_minimum (id, moto_id, date_effet, montant) VALUES (1, 1, '2026-01-01', 40000);
INSERT INTO versement_minimum (id, moto_id, date_effet, montant) VALUES (2, 2, '2026-01-01', 40000);
INSERT INTO versement_minimum (id, moto_id, date_effet, montant) VALUES (3, 3, '2026-01-01', 35000);
INSERT INTO versement_minimum (id, moto_id, date_effet, montant) VALUES (4, 4, '2026-01-01', 45000);
INSERT INTO versement_minimum (id, moto_id, date_effet, montant) VALUES (5, 1, '2026-12-01', 45000);

-- parametre_salaire
INSERT INTO parametre_salaire (id, date_effet, taux_haut, taux_bas) VALUES (1, '2026-01-01', 0.25, 0.08);
INSERT INTO parametre_salaire (id, date_effet, taux_haut, taux_bas) VALUES (2, '2026-12-01', 0.3, 0.1);