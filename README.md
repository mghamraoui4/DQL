# Exercice SQL : interrogation de données (DQL)

## Objectif
Répondre à 9 questions sur une base de commandes avec des requêtes `SELECT`.

## Modèle relationnel
Source : https://i.imgur.com/Am5S7XF.png

- **Customer** (<ins>Customer_id</ins>, customer_Name, customer_Tel)
- **Product** (<ins>Product_id</ins>, product_name, category, Price)
- **Orders** (<ins>#Customer_id, #Product_id</ins>, OrderDate, quantity, total_amount)

## Utilisation
Prérequis : MySQL 8 ou MariaDB, avec les trois tables déjà créées et remplies.

```bash
mysql -u <utilisateur> -p <base> < requetes.sql
```

## Contenu de `requetes.sql`
| N° | Question | Notions |
|----|----------|---------|
| 1 | Tous les clients | `SELECT *` |
| 2 | Produits entre 5000 et 10000 | `BETWEEN` |
| 3 | Produits par prix décroissant | `ORDER BY` |
| 4a | Statistiques des commandes | `COUNT`, `AVG`, `MAX`, `MIN` |
| 4b | Commandes par produit | `GROUP BY` |
| 5 | Clients avec plus de 2 commandes | `HAVING` |
| 6 | Commandes par mois en 2020 | `MONTH`, filtre de dates |
| 7 | Détail de chaque commande | `JOIN` |
| 8 | Commandes d'il y a trois mois | fonctions de date |
| 9 | Clients sans commande | `NOT EXISTS` |

## Choix d'interprétation
- **Question 4 :** l'énoncé réunit deux demandes, traitées en 4a et 4b.
- **Question 6 :** les mois sans commande n'apparaissent pas.
- **Question 8 :** il s'agit du mois calendaire situé trois mois avant le mois courant. Pour les trois derniers mois glissants : `WHERE OrderDate >= CURDATE() - INTERVAL 3 MONTH`.

## Limite du modèle
La clé primaire `(Customer_id, Product_id)` empêche un client de commander deux fois le même produit. Une clé `Order_id` corrigerait ce point.
