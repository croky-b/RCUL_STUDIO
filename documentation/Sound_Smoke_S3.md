# RCUL Sound & Smoke S3

**Français** · [English](Sound_Smoke_S3.en.md)

**Module de simulation sonore et de gestion de fumée pour le modélisme radiocommandé.**

Sound & Smoke S3 est une carte électronique basée sur un ESP32-S3, développée principalement pour le modélisme naval fonctionnel. Son objectif est de reproduire l'environnement sonore d'un modèle réel en synchronisant les sons et les effets visuels avec les commandes du modéliste.

## 🔊 Simulation des moteurs

- Gestion d'un ou de deux moteurs indépendants.
- Simulation des phases de démarrage, de ralenti, d'accélération, de décélération et d'arrêt.
- Adaptation du son au régime moteur.
- Mode classique avec variation de la hauteur sonore en fonction du régime.
- Mode **MultiRPM**, utilisant des échantillons correspondant à plusieurs régimes et des transitions progressives entre ceux-ci.
- Prise en charge de différentes motorisations à travers les banques sonores : diesel, essence, turbo diesel, etc.

## 🎵 Effets sonores

- Cornes de brume et klaxons.
- Sirènes et alarmes.
- Bruits mécaniques, sons d'accessoires et sons d'ambiance.
- Sons personnalisables déclenchés depuis la radiocommande.
- Lecture simultanée de plusieurs effets.
- Gestion du volume et de la répartition stéréo.

Les banques sonores sont personnalisables, ce qui permet d'adapter l'environnement sonore à chaque maquette.

## 💨 Gestion de la fumée

- Pilotage de générateurs de fumée compatibles avec la carte.
- Variation de la commande de fumée en fonction du régime moteur.
- Synchronisation des effets de fumée avec les phases de fonctionnement du moteur.

Les caractéristiques électriques et le raccordement des générateurs dépendent de la révision du PCB et du matériel utilisé.

## 📡 Communication et intégration RCUL

Sound & Smoke S3 peut fonctionner de manière autonome ou être intégré à un ensemble de cartes RCUL.

- Réception des commandes de la radiocommande via les modes compatibles.
- Prise en charge des commandes du protocole RCUL.
- Communication sans fil entre cartes via ESP-NOW.
- Interaction avec les cartes Light & Servo et Mini Light & Servo.
- Commande depuis une interface BURC compatible.
- Possibilité de synchroniser les animations lumineuses avec les événements sonores via les autres cartes RCUL.

## ⚙️ Configuration avec RCUL Studio

Les paramètres sont accessibles depuis **RCUL Studio**, sans avoir à modifier ni à recompiler le firmware.

La suite permet notamment de :

- Configurer les commandes radio et RCUL.
- Régler les moteurs, les effets sonores et la fumée.
- Préparer et personnaliser les banques audio.
- Sauvegarder et restaurer les configurations.
- Installer et mettre à jour le firmware directement par USB.

## Un système évolutif

Sound & Smoke S3 est développé dans le cadre de l'écosystème RCUL, avec une architecture modulaire permettant d'enrichir progressivement ses fonctionnalités. Il s'adresse aussi bien aux petites maquettes qu'aux modèles complexes, tels que les remorqueurs, les péniches, les navires de travail ou les vedettes équipées de plusieurs motorisations.

## Fiche de raccordement

- **[Sound & Smoke S3 — PDF A4, PCB V1.1](Sound_Smoke_S3/sound_A4.pdf)** : connecteurs, cavaliers et alimentations, sans oublier les raccordements audio et les périphériques.
- [Extension SX1509 — 16 sorties](SX1509/README.md).

## Liens utiles

- [Fichiers de fabrication de Sound & Smoke S3](../fabrication/Sound_Smoke_S3/)
- [Télécharger RCUL Studio](https://github.com/croky-b/RCUL_STUDIO/releases/latest)
- [Installation initiale et mises à jour des firmwares](https://github.com/croky-b/RCUL_STUDIO_UPDATE)
- [Documentation RCUL](README.md)

Le protocole **RC Universal Link (RCUL)** — *Radio Controlled Universal Link* — a été créé par [Philippe Loussouarn (RC-NAVY)](http://p.loussouarn.free.fr/). Voir la [présentation du système BURC/RCUL sur Modelisme.com](https://www.modelisme.com/forum/threads/boitier-universel-rc.214196/).
