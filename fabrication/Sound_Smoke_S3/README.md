# Sound & Smoke S3

**Français** · [English](README.en.md)

**Carte de simulation sonore et de gestion de fumée pour le modélisme radiocommandé, basée sur un ESP32-S3.**

## Vues du PCB assemblé

**Vue avant**

![Vue avant du PCB Sound & Smoke S3](Sound_Smoke_S3_PCB.png)

**Vue arrière — module Mini560**

![Vue arrière du PCB Sound & Smoke S3 avec le Mini560](Sound_Smoke_S3_PCB_arriere.png)

## Carte de développement ESP32-S3

**Référence : ESP32-S3-N16R8 MINI** — carte de développement au format compact avec :

- **16 Mo de mémoire flash**.
- **8 Mo de PSRAM**.
- Connecteur USB Type-C.
- Wi-Fi 2,4 GHz.
- Bluetooth 5 Low Energy (BLE).

Choisir précisément la version **N16R8 (16 Mo / 8 Mo)** prévue pour le projet Sound & Smoke S3 et vérifier que le brochage correspond à l'empreinte du PCB.

## Préparation du module PCM5102A (DAC)

> [!IMPORTANT]
> **Avant de souder le module PCM5102A sur le PCB Sound & Smoke S3, vérifier et configurer impérativement ses cavaliers de soudure.**
>
> - Fermer le cavalier **SCK** pour relier SCK à la masse (GND).
> - Configurer les quatre ponts au dos du module selon le schéma ci-dessous.
> - Ne pas relier simultanément les deux positions H et L d'un même pont.

![Préparation du DAC PCM5102A : cavalier SCK et quatre ponts de configuration](PCM5102A_configuration.svg)

*Schéma de principe : le jaune indique la position à souder. Respecter les repères H et L présents sur le module.*

| Pont | Position | Fonction |
| --- | :---: | --- |
| SCK | GND | Horloge maître externe non utilisée |
| H2L (DEMP) | **L** | Désaccentuation désactivée |
| H1L (FLT) | **L** | Filtre à latence normale |
| H4L (FMT) | **L** | Format audio I²S |
| H3L (XSMT) | **H** | Sortie audio activée (mute désactivé) |

Vérifier ces réglages hors tension avant la première mise en service : une mauvaise configuration du DAC peut empêcher la restitution correcte du son.

Photos de référence : [MakerGuides — PCM5102A et ESP32](https://www.makerguides.com/fr/playing-audio-with-esp32-and-pcm5102-fr/). Fonctions des broches : [fiche technique Texas Instruments PCM5102A](https://www.ti.com/lit/ds/symlink/pcm5102a.pdf).

## Fonctionnalités principales

- Simulation sonore d'un ou de deux moteurs, en mode classique ou MultiRPM.
- Gestion des effets sonores, alarmes, cornes de brume et sons personnalisés.
- Gestion du volume et de la répartition stéréo.
- Pilotage de générateurs de fumée compatibles.
- Configuration et mise à jour par RCUL Studio.

**[Découvrir toutes les fonctionnalités de Sound & Smoke S3](../../documentation/Sound_Smoke_S3.md)**

## Documentation et raccordement

- [Schéma électrique — PCB V1.1 (PDF)](sound_v1.1.pdf)
- [Sound & Smoke S3 — PCB V1.1, PDF A4 (2 pages)](../../documentation/Sound_Smoke_S3/sound_A4.pdf)
- [Extension SX1509 — 16 sorties](../../documentation/SX1509/README.md)

## Fichiers de fabrication

Ce dossier est réservé aux fichiers de fabrication des révisions matérielles de Sound & Smoke S3.

## Liens utiles

- [Télécharger RCUL Studio](https://github.com/croky-b/RCUL_STUDIO/releases/latest)
- [Présentation et documentation de Sound & Smoke S3](../../documentation/Sound_Smoke_S3.md)
