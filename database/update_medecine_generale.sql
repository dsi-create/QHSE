-- Script pour mettre à jour la spécialité "Médecin Généraliste" en "Médecine Générale"
-- dans la table doctors

USE hospital_management;

-- Mettre à jour tous les médecins avec la spécialité "Médecin Généraliste" vers "Médecine Générale"
UPDATE doctors 
SET specialty = 'Médecine Générale' 
WHERE specialty = 'Médecin Généraliste';

-- Afficher le résultat
SELECT 
    id,
    name,
    specialty,
    status
FROM doctors 
WHERE specialty = 'Médecine Générale'
ORDER BY name;

