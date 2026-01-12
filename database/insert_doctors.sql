-- Script pour insérer tous les médecins dans la table doctors
-- avec la spécialité "Médecine Générale" pour les généralistes

USE hospital_management;

-- MÉDECINS GÉNÉRALISTES RÉSIDENTS
INSERT INTO doctors (id, name, specialty, status) VALUES
(UUID(), 'MOUNGA MBASSI Merveille', 'Médecine Générale', 'disponible'),
(UUID(), 'MANSIR ELLA Michele', 'Médecine Générale', 'disponible'),
(UUID(), 'MAZAMBA Loic Thystère', 'Médecine Générale', 'disponible'),
(UUID(), 'SALOM RODRIGUEZ Yanet', 'Médecine Générale', 'disponible'),
(UUID(), 'ONDOUA Fernandez', 'Médecine Générale', 'disponible'),
(UUID(), 'MOUNIEVI KOUANGA Negg', 'Médecine Générale', 'disponible'),
(UUID(), 'OBAME ASSOUMOU Victor Cédric', 'Médecine Générale', 'disponible'),
(UUID(), 'KAMDEU Audrey Emilie', 'Médecine Générale', 'disponible'),
(UUID(), 'BIKANGA Bev', 'Médecine Générale', 'disponible'),
(UUID(), 'SOUOP Régis', 'Médecine Générale', 'disponible'),
(UUID(), 'KOULSOUM Mohamadou', 'Médecine Générale', 'disponible'),
(UUID(), 'ANGA KABA KITABA', 'Médecine Générale', 'disponible'),
(UUID(), 'MANFOUMBI Abi-Lenz', 'Médecine Générale', 'disponible'),
(UUID(), 'MBOULA Pauline', 'Médecine Générale', 'disponible'),
(UUID(), 'NGAWOMA Lozi Gaelle', 'Médecine Générale', 'disponible'),
(UUID(), 'NTSAME ANOUZOGO ABIAGA Elodie', 'Médecine Générale', 'disponible'),
(UUID(), 'NGUIAKAM Princesse', 'Médecine Générale', 'disponible'),
(UUID(), 'NGUIA NGUIA Camille', 'Médecine Générale', 'disponible'),
(UUID(), 'ONGOUTA MAFIA Grâce Chérille', 'Médecine Générale', 'disponible'),
(UUID(), 'PAMO LATELA Ornella Maeva', 'Médecine Générale', 'disponible'),
(UUID(), 'Dr Sarah', 'Médecine Générale', 'disponible'),
(UUID(), 'Dr Jérémie', 'Médecine Générale', 'disponible'),
(UUID(), 'Dr Princesse', 'Médecine Générale', 'disponible'),
(UUID(), 'Dr NGUIA-NGUIA JULIE', 'Médecine Générale', 'disponible')
ON DUPLICATE KEY UPDATE specialty='Médecine Générale';

-- PÉDIATRES
INSERT INTO doctors (id, name, specialty, status) VALUES
(UUID(), 'RAMAROJAONA Serge', 'Pédiatre', 'disponible'),
(UUID(), 'MOUSSA Ousmane', 'Pédiatre', 'disponible'),
(UUID(), 'ALOLI Nathalie Pauline', 'Pédiatre', 'disponible'),
(UUID(), 'LOUMOUAMOU Yéni', 'Pédiatre', 'disponible'),
(UUID(), 'NGOGHE Valérie', 'Pédiatre', 'disponible'),
(UUID(), 'Dr BUSSUGHU Itu', 'Pédiatre', 'disponible')
ON DUPLICATE KEY UPDATE name=name;

-- ANESTHÉSISTES-RÉANIMATEURS
INSERT INTO doctors (id, name, specialty, status) VALUES
(UUID(), 'AKEWA Maruis', 'Anesthésiste-Réanimateur', 'disponible'),
(UUID(), 'SANMA Farid', 'Anesthésiste-Réanimateur', 'disponible')
ON DUPLICATE KEY UPDATE name=name;

-- GASTRO-ENTÉROLOGUES
INSERT INTO doctors (id, name, specialty, status) VALUES
(UUID(), 'Pr ITOUDI BIGNOUMBA Emery', 'Gastro-Entérologue', 'disponible'),
(UUID(), 'DJIEUKAM TOKO Danielle', 'Gastro-Entérologue', 'disponible'),
(UUID(), 'NGOMA SOUAMY Marielle', 'Gastro-Entérologue', 'disponible')
ON DUPLICATE KEY UPDATE name=name;

-- CARDIOLOGUES
INSERT INTO doctors (id, name, specialty, status) VALUES
(UUID(), 'Pr HOUENASSI Martin', 'Cardiologue', 'disponible'),
(UUID(), 'BABONGUI Latifa', 'Cardiologue', 'disponible'),
(UUID(), 'YEKINI Carole', 'Cardiologue', 'disponible'),
(UUID(), 'MELO TECHE Ghislaine', 'Cardiologue', 'disponible')
ON DUPLICATE KEY UPDATE name=name;

-- GYNÉCOLOGUES-OBSTÉTRICIENS
INSERT INTO doctors (id, name, specialty, status) VALUES
(UUID(), 'MAIGA Fatoumata', 'Gynécologue-Obstétricien', 'disponible'),
(UUID(), 'CHITOU EPSE SANMA Bilkis', 'Gynécologue-Obstétricien', 'disponible'),
(UUID(), 'SANON Adama', 'Gynécologue-Obstétricien', 'disponible'),
(UUID(), 'SONON Aurele', 'Gynécologue-Obstétricien', 'disponible')
ON DUPLICATE KEY UPDATE name=name;

-- UROLOGUES
INSERT INTO doctors (id, name, specialty, status) VALUES
(UUID(), 'Pr NDANG NGOU Stevy', 'Urologue', 'disponible'),
(UUID(), 'LEMBANGOYE Paul', 'Urologue', 'disponible'),
(UUID(), 'IBABA Josaphat', 'Urologue', 'disponible')
ON DUPLICATE KEY UPDATE name=name;

-- RADIOLOGUES
INSERT INTO doctors (id, name, specialty, status) VALUES
(UUID(), 'BOLO Gaëtan', 'Radiologue', 'disponible')
ON DUPLICATE KEY UPDATE name=name;

-- NEUROLOGUES
INSERT INTO doctors (id, name, specialty, status) VALUES
(UUID(), 'NDAO ETENO Mael', 'Neurologue', 'disponible'),
(UUID(), 'SAPHOU DAMON Michel', 'Neurologue', 'disponible')
ON DUPLICATE KEY UPDATE name=name;

-- OPHTALMOLOGUES
INSERT INTO doctors (id, name, specialty, status) VALUES
(UUID(), 'MEKYNA EPSE MAPANGOU Cinthya', 'Ophtalmologue', 'disponible'),
(UUID(), 'APEDO Wilfried', 'Ophtalmologue', 'disponible')
ON DUPLICATE KEY UPDATE name=name;

-- RHUMATOLOGUES
INSERT INTO doctors (id, name, specialty, status) VALUES
(UUID(), 'EFEMBA Diane Kristel', 'Rhumatologue', 'disponible')
ON DUPLICATE KEY UPDATE name=name;

-- DENTISTES
INSERT INTO doctors (id, name, specialty, status) VALUES
(UUID(), 'GERMANY NEE ABBOUD Muriel', 'Dentiste', 'disponible'),
(UUID(), 'MBOUMBA OVENGA Sergine', 'Dentiste', 'disponible')
ON DUPLICATE KEY UPDATE name=name;

-- ENDOCRINOLOGUES
INSERT INTO doctors (id, name, specialty, status) VALUES
(UUID(), 'ZIZA NGAILA Nesta Patricia', 'Endocrinologue', 'disponible'),
(UUID(), 'ANGUEZOMO Glwadis', 'Endocrinologue', 'disponible')
ON DUPLICATE KEY UPDATE name=name;

-- DERMATOLOGUES
INSERT INTO doctors (id, name, specialty, status) VALUES
(UUID(), 'BELLA SAFIOU Nouratou', 'Dermatologue', 'disponible'),
(UUID(), 'SADIBI Liz Carmen', 'Dermatologue', 'disponible')
ON DUPLICATE KEY UPDATE name=name;

-- PNEUMOLOGUES
INSERT INTO doctors (id, name, specialty, status) VALUES
(UUID(), 'IBINGA Linda', 'Pneumologue', 'disponible')
ON DUPLICATE KEY UPDATE name=name;

-- NÉPHROLOGUES
INSERT INTO doctors (id, name, specialty, status) VALUES
(UUID(), 'AKAGHAH ADEMBA Angélique', 'Néphrologue', 'disponible'),
(UUID(), 'SAFOU DAMON Michel-Arnaud', 'Néphrologue', 'disponible'),
(UUID(), 'NDAO ETENO Mael', 'Néphrologue', 'disponible')
ON DUPLICATE KEY UPDATE name=name;

-- ORL
INSERT INTO doctors (id, name, specialty, status) VALUES
(UUID(), 'MANFOUMBI NGOMA Brice Albert', 'ORL', 'disponible'),
(UUID(), 'NZAMBA Christelle', 'ORL', 'disponible')
ON DUPLICATE KEY UPDATE name=name;

-- CHIRURGIENS
INSERT INTO doctors (id, name, specialty, status) VALUES
(UUID(), 'Pr OWONO BOUENGOU Placide', 'Chirurgien Viscéral', 'disponible'),
(UUID(), 'OLLENDE Crépin', 'Chirurgien', 'disponible')
ON DUPLICATE KEY UPDATE name=name;

-- Afficher le résultat
SELECT specialty, COUNT(*) as count 
FROM doctors 
GROUP BY specialty 
ORDER BY specialty;

