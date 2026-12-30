# Light & Servo

**Français** · [English](README.en.md)

## Vue du PCB assemblé

![Illustration du PCB Light & Servo avec les modules ESP32 D1 MINI et SX1509](Light_Servo_PCB.png)

*Illustration reconstituée du PCB assemblé. Pour le brochage, se référer à la documentation de raccordement.*

## Modules nécessaires

- **ESP32 D1 MINI** : carte de développement à base d'ESP32-WROOM-32. Choisir la version ESP32 et non la D1 MINI à base d'ESP8266. Vérifier la compatibilité du brochage avec le PCB.
- **SX1509 Breakout** : module d'extension de 16 entrées/sorties via I²C.

## Documentation et raccordement

- [Light & Servo — PDF A4 (3 pages)](../../documentation/Light_Servo/ls_A4.pdf)

> [!IMPORTANT]
> **Correction du marquage des prises L — révision 1.1B.** Le tableau de correspondance de la section 6 de la fiche A4 concerne l'ancien marquage du PCB. Sur la révision **1.1B**, le marquage a été corrigé : le numéro de la prise L correspond directement au numéro de sortie SX1509 dans RCUL Studio (L1 = sortie 1, …, L16 = sortie 16). Ne pas appliquer l'ancien tableau de conversion à cette révision.

![PCB Light & Servo révision 1.1B avec le marquage L1 à L16 corrigé](Light_Servo_PCB_1.1B.png)

*Révision 1.1B — nouveau marquage des prises L.*

## Fichiers de fabrication

Ce dossier est réservé aux fichiers de fabrication des révisions matérielles de Light & Servo.

Pour la programmation, consulter la [procédure d'installation RCUL](https://github.com/croky-b/RCUL_STUDIO_UPDATE).
