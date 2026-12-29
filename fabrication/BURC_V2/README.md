# BURC V2

Ce dossier rassemble la documentation de fabrication des révisions matérielles de BURC V2.

**État : aucun pack de fabrication PCB complet publié pour le moment.**

Les prochaines publications préciseront la révision du PCB, les fichiers nécessaires et la compatibilité du firmware. Pour la programmation, consulter la [procédure d'installation RCUL](https://github.com/croky-b/RCUL_STUDIO_UPDATE).

## Écran tactile utilisé

| Caractéristique | Référence |
| --- | --- |
| Fabricant | VIEWE |
| Modèle | `UEDX80480043E-WB-A` |
| Référence du kit écran | `PLCM-UEDX80480043E-WB-A` |
| Microcontrôleur | ESP32-S3 |
| Écran | TFT IPS tactile capacitif, 4,3 pouces |
| Résolution | **800 × 480 pixels** |

- [Fiche produit du fabricant VIEWE](https://viewedisplay.com/product/esp32-4-3-inch-800x480-rgb-ips-tft-display-touch-screen-arduino-lvgl/)
- [Boutique VIEWE sur AliExpress](https://www.aliexpress.com/store/1103793083)

Cet écran est proposé sur AliExpress. Rechercher la référence **UEDX80480043E-WB-A** ou celle du kit **PLCM-UEDX80480043E-WB-A**.

> [!WARNING]
> Il existe également une version 4,3 pouces en **480 × 272 pixels**. Ne pas choisir cette version : le BURC V2 utilise l'écran **800 × 480 pixels**. La référence imprimée sur le PCB peut être identique sur les deux versions ; vérifier impérativement la résolution de l'écran et la variante choisie avant de commander.

## Raccordements de l'écran BURC

![Raccordements de l'écran BURC V2](./raccordements-ecran-burc.png)

| Fonction | Point de raccordement |
| --- | --- |
| CPPM/SBUS Output | GPIO17 (connecteur J2) |
| SBUS Input | GPIO18, broche 11 du module ESP32-S3 |
| SDA vers option POD360 | GPIO19 (J2) |
| SCL vers option POD360 | GPIO20 (J2) |
| Alimentation option POD360 | 3,3 V et GND (J2) |
| Alimentation écran BURC | +5 V sur la pastille gauche de D3 et GND |

Le raccordement +5 V indiqué correspond au montage BURC V2 ; souder le fil sur la pastille gauche de D3, sans relier les deux pastilles de la diode.

## Option POD360 — carte de gestion des AS5600

![Montage de la carte d'extension POD360 et raccordements](../../impression-3d/BURC/Boitier/montage-carte-option-pod360.png)

L'extension optionnelle permet de gérer les deux POD360. Elle utilise un multiplexeur I²C TCA9548A et un convertisseur analogique-numérique ADS1115.

| Carte d'extension POD360 | Écran BURC |
| --- | --- |
| VCC | 3,3 V |
| GND | GND |
| SDA | GPIO19 |
| SCL | GPIO20 |

Les deux connecteurs POD possèdent chacun les cinq signaux dans l'ordre **VCC, GND, SDA, SCL, ANA**, de haut en bas sur le schéma.

Voir le [montage mécanique de l'option POD360](../../impression-3d/BURC/Boitier/#option-pod360--carte-de-gestion-des-as5600).

## Impression 3D

- [Boîtier et support TX16S pour BURC](../../impression-3d/BURC/)
