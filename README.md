# ROTARY MED — Crew Planner V1.1
Prototype à données fictives uniquement. Ne pas utiliser pour des données militaires réelles sans validation institutionnelle. Pas de mode hors ligne, pas de journal d'audit ni de validation opérationnelle. Vue annuelle par mois (nombre de journées-personnes affectées), vue mensuelle détaillée, export CSV. Un code par personne et par jour. Chaque membre modifie ses propres activités.

## Installation
1. Créer un projet sur https://supabase.com/dashboard (région européenne si disponible). Dans SQL Editor, exécuter schema.sql une seule fois.
2. Dans Authentication > Providers / Sign In, désactiver les inscriptions publiques. Dans Authentication > Users, créer deux comptes fictifs avec mots de passe distincts et confirmation e-mail si nécessaire. Copier leurs UUID.
3. Dans SQL Editor, créer leurs profils en remplaçant les UUID :
```sql
insert into public.profiles(id,display_name,role) values
('UUID-ADMIN','Responsable test','admin'),
('UUID-MEMBRE','Infirmier test','member');
```
4. Dans les paramètres API du projet, copier Project URL et la clé publishable (ou anon legacy) dans config.js. Ne jamais utiliser service_role ou une clé secrète.
5. Créer un dépôt GitHub nommé rotary-med-planner. Importer les fichiers extraits du ZIP à la racine via Add file > Upload files. Aucun compte réel, mot de passe ou planning dans le dépôt. GitHub Pages gratuit peut nécessiter un dépôt public.
6. Settings > Pages > Deploy from a branch > main > / (root) > Save. Ouvrir l'adresse fournie par GitHub.
7. Sur iPhone : Safari > Partager > Sur l'écran d'accueil. Sur Android : Chrome > Ajouter à l'écran d'accueil / Installer si proposé.

## Tests avant utilisation
Ouvrir deux navigateurs avec les deux comptes. Modifier une disponibilité avec le membre et vérifier la mise à jour chez le responsable. Vérifier que le membre ne peut modifier ni un autre profil ni les activités d’un autre membre (y compris via API). Tester une période sur deux mois, export CSV, reconnexion, compte sans profil, accès sans connexion. Tester les limites de l'offre Supabase et la reconnexion temps réel. Le prototype n'a pas été testé contre un projet Supabase réel. Le responsable crée les profils via SQL ; aucune interface de gestion des comptes dans cette V1.1. La couverture affichée est indicative, pas une mesure de capacité opérationnelle.

## Équipe
Créer quatre comptes fictifs pour les tests. Après autorisation institutionnelle uniquement, saisir les noms et callsigns communiqués dans display_name via SQL Editor, sans les publier sur GitHub. Ne pas renseigner de motif médical.

Cette version utilise un nouveau schéma : ne pas exécuter sur une base V1 existante sans migration préalable.
