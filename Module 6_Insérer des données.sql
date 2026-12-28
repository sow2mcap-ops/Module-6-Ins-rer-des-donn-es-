-- =====================================================
-- MODULE 6 : INSERER DES DONNEES
-- EXEMPLE : GESTION D'UNE EXPLOITATION AGRICOLE
-- =====================================================
--  CREATION DE LA TABLE DES PROPRIETAIRES
CREATE TABLE proprietaires (
    id INT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    telephone VARCHAR(20) UNIQUE
);
--  CREATION DE LA TABLE DES PARCELLES
CREATE TABLE parcelles (
    id INT PRIMARY KEY,
    numero VARCHAR(30) NOT NULL UNIQUE,
    superficie DECIMAL(10,2) NOT NULL CHECK (superficie > 0),
    culture VARCHAR(50) NOT NULL,
    rendement DECIMAL(10,2),
    campagne INT,
    proprietaire_id INT NOT NULL,
    -- Cle etrangere reliant les parcelles aux proprietaires
    FOREIGN KEY (proprietaire_id)
    REFERENCES proprietaires(id)
);

--  INSERTION SIMPLE
-- Ajouter un seul proprietaire dans la table proprietaires
INSERT INTO proprietaires (id, nom, telephone)
VALUES (1, 'Penda Sow', '771234567');

--  INSERTION MULTIPLE
-- Ajouter trois parcelles agricoles en une seule commande
INSERT INTO parcelles
(id, numero, superficie, culture, rendement, campagne, proprietaire_id)
VALUES
(1, 'PARC-001', 5.00, 'Mais', 3.50, 2026, 1),
(2, 'PARC-002', 8.00, 'Riz', 6.00, 2026, 1),
(3, 'PARC-003', 4.00, 'Arachide', 2.00, 2026, 1);
--  UTILISATION DE NULL
-- Ajouter une parcelle de tomate dont le rendement est inconnu
INSERT INTO parcelles
(id, numero, superficie, culture, rendement, campagne, proprietaire_id)
VALUES
(4, 'PARC-004', 2.00, 'Tomate', NULL, 2026, 1);
--  AFFICHER TOUS LES PROPRIETAIRES
SELECT * FROM proprietaires;
--  AFFICHER TOUTES LES PARCELLES
SELECT * FROM parcelles;
--  RECHERCHER LES PARCELLES DONT LE RENDEMENT EST INCONNU
SELECT *
FROM parcelles
WHERE rendement IS NULL;
-- =====================================================
-- FIN DE MODULE 
-- =====================================================
