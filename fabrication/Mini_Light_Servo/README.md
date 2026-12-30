# Mini Light & Servo

**Français** · [English](README.en.md)

## Vue du PCB assemblé

![Mini Light & Servo équipé de l'ESP32-S3 Super Mini](Mini_Light_Servo_ESP32S3_face.png)

## Configuration des cavaliers JP1 et JP2

Le réglage des cavaliers dépend du module ESP32 installé.

> [!IMPORTANT]
> Pour l'**ESP32-S3 Super Mini**, relier les pastilles **2–3 sur JP1 et JP2** avant la mise sous tension. Ne pas fermer simultanément les deux ponts d'un même cavalier.

| Cavalier | Signal | Chemin S3 | Chemin C3 |
| --- | --- | --- | --- |
| JP2 | S1 | **2–3** | 1–2 |
| JP1 | S2 | **2–3** | 1–2 |

![Configuration des cavaliers JP1 et JP2 pour ESP32-S3](Mini_Light_Servo_JP1_JP2.png)

*Les pontages sont représentés électriquement : se repérer aux numéros des pastilles sur le PCB, car les orientations des deux cavaliers diffèrent.*

## Montage des connecteurs — vue de côté

![Montage des connecteurs : signal, positif et GND](Mini_Light_Servo_Montage_connecteurs.png)

- **Signal :** utiliser une queue de résistance coudée, formée et soudée.
- **Positif :** sur le dessus du PCB.
- **GND :** sur le dessous du PCB.

Respecter l'ordre des trois broches : **signal / positif / GND**.

## Documentation et raccordement

- [Mini Light & Servo — PDF A4 (2 pages)](../../documentation/Mini_Light_Servo/mini_A4.pdf)
- [Extension SX1509 — 16 sorties](../../documentation/SX1509/README.md)

## Fichiers de fabrication

Ce dossier est réservé aux fichiers de fabrication des révisions matérielles de Mini Light & Servo.



Pour la programmation, consulter la [procédure d'installation RCUL](https://github.com/croky-b/RCUL_STUDIO_UPDATE).
