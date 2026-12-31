<p align="center">
  <img src="assets/RCUL_Original.jpg" alt="Logo RCUL" width="170">
</p>

<h1 align="center">RCUL Studio</h1>

<p align="center"><strong>Français</strong> · <a href="README.en.md">English</a></p>

<p align="center"><strong>Un écosystème de configuration et de gestion des fonctions de vos modèles réduits radiocommandés.</strong></p>

<p align="center"><a href="https://github.com/croky-b/RCUL_STUDIO/releases/latest"><img src="https://img.shields.io/badge/T%C3%A9l%C3%A9charger-RCUL%20Studio-1f883d?style=for-the-badge&logo=github&logoColor=white" alt="Télécharger RCUL Studio"></a></p>

> **Crédits :** le protocole **RC Universal Link (RCUL)** — *Radio Controlled Universal Link* (Lien Radio Commandé Universel) — a été créé par **[Philippe Loussouarn (RC-NAVY)](http://p.loussouarn.free.fr/)**. RCUL Studio s'inscrit dans la continuité de ce protocole et de son écosystème de modélisme radiocommandé.

RCUL Studio accompagne un système modulaire conçu notamment pour le modélisme naval fonctionnel : éclairage, servomoteurs, propulsion, séquences, simulation sonore, fumée et commandes à l'écran.

La suite RCUL Studio permet de configurer, programmer et entretenir les cartes compatibles depuis un ordinateur, sans avoir à compiler leur firmware.

## Télécharger et commencer

- **[Télécharger RCUL Studio 2.1 (ZIP, 88,2 Mo)](https://github.com/croky-b/RCUL_STUDIO/releases/download/V2.1/RCUL_Studio_Suite_2_1_distribution.zip)** — distribution complète.
- **[Correctif RCUL Studio 2.2.2 (ZIP)](studio/RCUL_Studio_2_2_2_mise_a_niveau.zip?raw=1)** — mises à jour différentielles de Cartes, Audio et Écrans, avec ouverture directe et mises à jour intégrées. [Installation du correctif](studio/README.md).
- **[Dernière version publiée](https://github.com/croky-b/RCUL_STUDIO/releases/latest)** — accès aux téléchargements de la version la plus récente.
- **[Firmwares et procédure de première installation](https://github.com/croky-b/RCUL_STUDIO_UPDATE)** — installation initiale sur une carte ESP32 et mises à jour ultérieures.
- **[Documentation](documentation/README.md)** — guides et liens utiles.

La suite **RCUL Studio 2.1** comprend un gestionnaire de mises à jour des applications indépendant du gestionnaire de firmwares. La distribution complète 2.1 est disponible dans les Releases de ce dépôt.

## Les applications

| Application | Fonction principale |
| --- | --- |
| **Cartes** | Configurer les cartes RCUL, les voies radio, les servos, les effets lumineux, les séquences et les réseaux compatibles. Installer et mettre à jour les firmwares par USB. |
| **Audio** | Créer et préparer les sons de moteurs et les effets audio, les éditer et les exporter pour les cartes Sound & Smoke. |
| **Écrans** | Concevoir les pages et commandes de l'interface BURC. |
| **Console** | Communiquer avec les cartes via USB et envoyer des commandes de configuration. |
| **Wiki** | Consulter la documentation intégrée à la suite. |

## Les modules RCUL

RCUL est conçu comme un ensemble de modules indépendants ou associés selon le modèle. Les rôles et les modes de liaison dépendent du matériel et de sa configuration.

| Module | Fonctions | Fabrication |
| --- | --- | --- |
| **Light & Servo** | Éclairage, servomoteurs, fonctions auxiliaires et séquences. | [Dossier](fabrication/Light_Servo/) |
| **Mini Light & Servo** | Module compact de gestion des fonctions et servomoteurs. | [Dossier](fabrication/Mini_Light_Servo/) |
| **[Sound & Smoke S3](documentation/Sound_Smoke_S3.md)** | Simulation de moteurs, effets sonores et gestion de la fumée. | [Dossier](fabrication/Sound_Smoke_S3/) |
| **BURC V2** | Interface de commande tactile pour le modèle radiocommandé. | [Dossier](fabrication/BURC_V2/) |
| **[Extension SX1509](documentation/SX1509/README.md)** | Extension de 16 sorties I²C pour Mini L&S et Sound & Smoke. | [Dossier](fabrication/SX1509/) |
| **[Waveshare Servo Driver with ESP32](documentation/Waveshare.md)** | Module de pilotage déporté de servomoteurs série, intégré à RCUL via ESP-NOW. | Matériel Waveshare |

Les fichiers de fabrication seront ajoutés progressivement, par carte et par révision matérielle. Un dossier présent ne signifie pas encore qu'une version de PCB est disponible pour fabrication.

## Historique et crédits

- **[Philippe Loussouarn (RC-NAVY)](http://p.loussouarn.free.fr/)** : créateur du protocole RCUL.
- **[Boîtier Universel RC — Modelisme.com](https://www.modelisme.com/forum/threads/boitier-universel-rc.214196/)** : discussion de référence présentant le système BURC/RCUL, avec les explications de RC-NAVY.
- **[pierrotm777](https://github.com/pierrotm777)** : contribution majeure à la conception des PCB de l'écosystème RCUL.
- **[ESP32-BURC-Screen](https://github.com/pierrotm777/ESP32-BURC-Screen)** : dépôt historique de l'écran BURC, avec présentation du projet d'origine et de ses contributeurs.

Merci à RC-NAVY et aux contributeurs de l'écosystème RCUL.

## Fichiers et documentation

- [Fabrication des cartes électroniques](fabrication/README.md) : archives Gerber, perçages, nomenclatures et informations de montage lorsqu'elles sont publiées.
- [Impression 3D](impression-3d/README.md) : pièces et accessoires mécaniques compatibles, lorsqu'ils seront disponibles.
- [Documentation](documentation/README.md) : installation, utilisation et fiches de raccordement.
- [Studio](studio/README.md) : installation de la suite et mises à jour.
- [Exemples](exemples/README.md) : tutoriel PORTO pas à pas.
- [Audio Sound & Smoke](audio/Sound_Smoke_S3/) : packs audio et préparation de la carte SD.

## Installation et mises à jour

1. Télécharger l'archive complète de Studio depuis la [dernière Release](https://github.com/croky-b/RCUL_STUDIO/releases/latest).
2. Extraire entièrement l'archive dans un dossier accessible en écriture.
3. Sur Windows, lancer `Ouvrir_RCUL_Studio.cmd` avec Python 3 installé. Après application du correctif 2.2.2, `Ouvrir_RCUL_Studio_Direct.cmd` permet également d'ouvrir Studio avec les mises à jour, sans choix du navigateur. Privilégier Chrome ou Edge pour les fonctions USB.
4. Dans **Studio Cartes**, installer le firmware approprié pour une nouvelle carte, puis la configurer.
5. Pour les évolutions futures, utiliser **Mises à jour de Studio** dans l'accueil ou **Mises à jour** dans Cartes pour les firmwares.

Les applications déjà installées restent utilisables localement. Une connexion Internet est nécessaire pour récupérer les mises à jour et les téléchargements.

## À propos de la distribution

Les firmwares RCUL sont distribués sous forme de packs compilés. Les sources du firmware et du décodeur ne font pas partie de cette distribution publique.

Les fichiers matériels sont identifiés par référence et révision. Toujours vérifier la concordance entre le matériel, les fichiers de fabrication et le firmware avant assemblage et programmation.

## Deux dépôts complémentaires

| Dépôt | Rôle |
| --- | --- |
| **RCUL_STUDIO** (ici) | Page d'accueil publique, distributions de Studio, documentation et fichiers de fabrication. |
| [RCUL_STUDIO_UPDATE](https://github.com/croky-b/RCUL_STUDIO_UPDATE) | Catalogue des applications et firmwares, téléchargements et mises à jour techniques. |
