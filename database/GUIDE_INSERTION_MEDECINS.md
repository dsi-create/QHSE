# Guide d'insertion des médecins dans la base de données

## Problème
Les médecins ne s'affichent pas dans l'annuaire car ils ne sont pas dans la base de données MySQL.

## Solution

### Option 1 : Via phpMyAdmin (Recommandé)

1. **Ouvrez phpMyAdmin** : http://localhost/phpmyadmin
2. **Sélectionnez la base de données** : `hospital_management`
3. **Allez dans l'onglet SQL**
4. **Copiez-collez le contenu** du fichier `database/insert_doctors.sql`
5. **Cliquez sur "Exécuter"**

### Option 2 : Via MySQL en ligne de commande

```bash
mysql -u root -p hospital_management < database/insert_doctors.sql
```

### Option 3 : Mise à jour des médecins existants

Si vous avez déjà des médecins dans la base avec "Médecin Généraliste", exécutez :

```sql
USE hospital_management;

UPDATE doctors 
SET specialty = 'Médecine Générale' 
WHERE specialty = 'Médecin Généraliste';
```

## Vérification

Après l'insertion, vérifiez que les médecins sont bien présents :

```sql
SELECT specialty, COUNT(*) as count 
FROM doctors 
GROUP BY specialty 
ORDER BY specialty;
```

Vous devriez voir "Médecine Générale" avec 20 médecins.

## Important

- Les médecins sont chargés depuis la base de données MySQL, pas depuis le fichier `src/lib/doctors.ts`
- Après l'insertion, rafraîchissez votre navigateur pour voir les changements
- L'application récupère les médecins toutes les 30 secondes automatiquement

