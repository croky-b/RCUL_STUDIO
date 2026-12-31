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

## Passer à Studio 2.2.2 — mises à jour différentielles des trois applications

**[Télécharger le correctif Studio 2.2.2 (ZIP)](RCUL_Studio_2_2_2_mise_a_niveau.zip?raw=1)** — à appliquer après installation de la distribution 2.1, ou par-dessus Studio 2.2 ou 2.2.1 déjà installé.

1. Fermer Studio et ses applications ouvertes.
2. Extraire le correctif à la racine du dossier `RCUL_Studio` existant, à côté de `Ouvrir_RCUL_Studio.cmd`, en acceptant de remplacer les fichiers du lanceur. Le dossier `Applications` et les projets ne sont pas remplacés.
3. Relancer Studio (version 2.2.2), puis cliquer sur **Mises à jour de Studio → Vérifier sur GitHub** et installer Audio 1.3, Cartes 0.138 ou Écrans V37.13 selon les mises à jour proposées.

### Deux raccourcis de lancement

- `Ouvrir_RCUL_Studio.cmd` : lance Studio et permet de choisir le navigateur.
- `Ouvrir_RCUL_Studio_Direct.cmd` : lance le même serveur local directement dans le navigateur mémorisé (ou le navigateur par défaut de Windows), sans sélecteur. Les mises à jour et la Console sont disponibles dans les deux modes.
- `Studio.html` : ouverture hors ligne en mode fichier, sans gestionnaire de mises à jour. Pour utiliser les mises à jour, lancer l'un des deux raccourcis (Python 3 requis).

**Cartes, Audio et Écrans** acceptent désormais un transport par blocs. Studio réutilise automatiquement les blocs inchangés de la version déjà présente ; une installation complète reste possible avec ces mêmes blocs. Les empreintes SHA-256 sont vérifiées avant activation. Le HTML autonome reste utilisable hors connexion. Sur Audio 1.2 → 1.3, 7 blocs sur 9 sont réutilisés et seulement 3,70 Mo sont téléchargés (essai local).

Catalogues [Audio](https://github.com/croky-b/RCUL_STUDIO_UPDATE/blob/main/studio/audio/catalogue.audio.json), [Écrans](https://github.com/croky-b/RCUL_STUDIO_UPDATE/blob/main/studio/ecrans/catalogue.ecrans.json) et [catalogue classique](https://github.com/croky-b/RCUL_STUDIO_UPDATE/blob/main/studio/catalogue.studio.json). Cartes utilise actuellement le catalogue classique ; les prochaines versions peuvent aussi être publiées par blocs. Le correctif inclut `Publier_Application.py` pour préparer les trois applications.

Les firmwares sont indépendants des versions de Studio. Leur installation et leur mise à jour sont gérées depuis l'application Cartes.
