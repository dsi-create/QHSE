-- Script pour ajouter les nouveaux médecins à la base de données
-- Médecine Générale : Dr Sarah, Dr Jérémie, Dr Princesse, Dr NGUIA-NGUIA JULIE
-- Pédiatre : Dr BUSSUGHU Itu

USE hospital_management;

-- NOUVEAUX MÉDECINS GÉNÉRALISTES
INSERT INTO doctors (id, name, specialty, status) VALUES
(UUID(), 'Dr Sarah', 'Médecine Générale', 'disponible'),
(UUID(), 'Dr Jérémie', 'Médecine Générale', 'disponible'),
(UUID(), 'Dr Princesse', 'Médecine Générale', 'disponible'),
(UUID(), 'Dr NGUIA-NGUIA JULIE', 'Médecine Générale', 'disponible')
ON DUPLICATE KEY UPDATE name=name;

-- NOUVEAU PÉDIATRE
INSERT INTO doctors (id, name, specialty, status) VALUES
(UUID(), 'Dr BUSSUGHU Itu', 'Pédiatre', 'disponible')
ON DUPLICATE KEY UPDATE name=name;

-- Vérification
SELECT specialty, COUNT(*) as count 
FROM doctors 
WHERE specialty IN ('Médecine Générale', 'Pédiatre')
GROUP BY specialty 
ORDER BY specialty;

