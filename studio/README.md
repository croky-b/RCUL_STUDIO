# RCUL Studio — installation

**Français** · [English](README.en.md)

La distribution complète de Studio est destinée aux [Releases GitHub](https://github.com/croky-b/RCUL_STUDIO/releases). La première archive de la suite 2.1 est disponible : **[Télécharger RCUL Studio 2.1 (ZIP, 88,2 Mo)](https://github.com/croky-b/RCUL_STUDIO/releases/download/V2.1/RCUL_Studio_Suite_2_1_distribution.zip)**. Pour les versions ultérieures, consulter la [dernière Release](https://github.com/croky-b/RCUL_STUDIO/releases/latest).

RCUL Studio 2.1 inclut :
- Cartes 0.134 ;
- Audio 1.2 ;
- Écrans 37.10 ;
- Console 2.4.1 ;
- convertisseur d'icônes et Wiki.

Sur Windows : extraire le ZIP entièrement, puis lancer `Ouvrir_RCUL_Studio.cmd` (Python 3 requis pour le lanceur local et les mises à jour intégrées). Utiliser Chrome ou Edge pour Web Serial. Le mode fichier via `Studio.html` permet d'ouvrir les applications HTML hors ligne, sans gestionnaire de mise à jour intégré.

## Passer à Studio 2.2.1 — mises à jour différentielles d'Écrans et ouverture directe

**[Télécharger le correctif Studio 2.2.1 (ZIP)](RCUL_Studio_2_2_mise_a_niveau.zip?raw=1)** — à appliquer après installation de la distribution 2.1, ou par-dessus Studio 2.2 déjà installé.

1. Fermer Studio et ses applications ouvertes.
2. Extraire le correctif à la racine du dossier `RCUL_Studio` existant, à côté de `Ouvrir_RCUL_Studio.cmd`, en acceptant de remplacer les fichiers du lanceur. Le dossier `Applications` et les projets ne sont pas remplacés.
3. Relancer Studio (version 2.2.1), puis cliquer sur **Mises à jour de Studio → Vérifier sur GitHub** et installer Écrans V37.11 si nécessaire.

### Deux raccourcis de lancement

- `Ouvrir_RCUL_Studio.cmd` : lance Studio et permet de choisir le navigateur.
- `Ouvrir_RCUL_Studio_Direct.cmd` : lance le même serveur local directement dans le navigateur mémorisé (ou le navigateur par défaut de Windows), sans sélecteur. Les mises à jour et la Console sont disponibles dans les deux modes.
- `Studio.html` : ouverture hors ligne en mode fichier, sans gestionnaire de mises à jour. Pour utiliser les mises à jour, lancer l'un des deux raccourcis (Python 3 requis).

Écrans utilise désormais son [catalogue de blocs différentiels](https://github.com/croky-b/RCUL_STUDIO_UPDATE/blob/main/studio/ecrans/catalogue.ecrans.json). Studio réutilise les blocs inchangés de la version déjà présente ; une installation complète reste possible avec ces mêmes blocs. Les empreintes SHA-256 sont vérifiées avant activation. Le HTML autonome reste utilisable hors connexion. Le passage de V37.10 à V37.11 réutilise 16 blocs sur 17 et télécharge 2,68 Mo.

Le [catalogue existant](https://github.com/croky-b/RCUL_STUDIO_UPDATE/blob/main/studio/catalogue.studio.json) de Cartes et Audio reste inchangé. Le correctif inclut également `Publier_Ecrans.py` pour préparer les prochaines versions.

Les firmwares sont indépendants des versions de Studio. Leur installation et leur mise à jour sont gérées depuis l'application Cartes.
