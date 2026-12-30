# Waveshare Servo Driver with ESP32 — intégration RCUL

**Français** · [English](Waveshare.en.md)

La carte **Waveshare Servo Driver with ESP32** (référence fabricant 21593) est un contrôleur de servomoteurs à bus série basé sur un ESP32. Il s’agit d'une carte du commerce fabriquée par Waveshare, intégrée à l’écosystème RCUL grâce à un firmware dédié et à la communication **ESP-NOW**.

## Fonctionnement dans RCUL

La carte reçoit les commandes transmises sans fil par un module RCUL compatible, puis pilote les servomoteurs à bus série qui y sont raccordés.

```text
Radiocommande → module RCUL compatible → ESP-NOW → carte Waveshare → servomoteurs série
```

Elle permet ainsi de déporter le pilotage des servomoteurs pour des mécanismes et des animations de maquettes, sans devoir raccorder un câble de signal radio entre les deux cartes. Une alimentation adaptée aux servomoteurs reste nécessaire.

## Matériel

- Microcontrôleur ESP32.
- Interface de commande des servomoteurs à bus série (UART).
- Connecteur USB Type-C pour la programmation.
- Le matériel Waveshare accepte les gammes de servomoteurs SC et ST avec les firmwares appropriés du fabricant. La compatibilité de chaque modèle avec le firmware RCUL doit être vérifiée.

Consulter la [documentation officielle Waveshare](https://docs.waveshare.com/Servo_Driver_with_ESP32) pour identifier les connecteurs, les caractéristiques électriques et les précautions de raccordement.

## Firmware RCUL

Le [catalogue des firmwares RCUL](https://github.com/croky-b/RCUL_STUDIO_UPDATE/blob/main/catalogue.rcul.json) répertorie la cible `WAVESHARE_SERVO` (variante `WAVESHARE_SERVO_ESP32`), version **0.5.4**, dans le **canal de test**.

- [Accéder aux firmwares et procédures RCUL](https://github.com/croky-b/RCUL_STUDIO_UPDATE)
- [Télécharger RCUL Studio](https://github.com/croky-b/RCUL_STUDIO/releases/latest)

Le firmware RCUL est distinct du firmware d’origine de Waveshare. La compatibilité matérielle et la procédure d'installation initiale doivent être vérifiées avant toute programmation.

## Fabrication

Cette carte est un produit Waveshare, et non un PCB développé pour RCUL. La documentation du matériel relève du fabricant ; aucun fichier de fabrication RCUL n'est nécessaire pour cette carte.

- [Documentation officielle Waveshare](https://docs.waveshare.com/Servo_Driver_with_ESP32)
- [Documentation RCUL](README.md)
