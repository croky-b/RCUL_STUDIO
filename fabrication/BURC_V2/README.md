# BURC V2

**Français** · [English](README.en.md)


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

## Raccordement simplifié à la RadioMaster TX16S par la baie JR

Ce montage permet d'envisager un BURC enfichable dans la baie JR de la TX16S, sans câble AUX1. Il utilise uniquement trois connexions : **VBAT, GND et S.PORT**.

### Alimentation et signal

| Baie JR de la TX16S | Interface / BURC V2 |
| --- | --- |
| VBAT | Entrée IN+ du régulateur abaisseur MP1584 |
| GND | IN− et OUT− du MP1584, GND du BURC (masse commune) |
| S.PORT | GPIO17 (sortie SBUS du BURC, entrée d'écolage de la TX16S) |
| Sortie OUT+ du MP1584 | +5 V sur la pastille gauche de D3 du BURC |

> [!IMPORTANT]
> La tension VBAT de la baie JR ne doit pas être raccordée directement au BURC. Régler et mesurer la sortie du MP1584 à **5 V** avant de brancher l'écran. Ne pas relier les deux pastilles de D3. Vérifier également la tension disponible en charge et les niveaux logiques du signal S.PORT.

### Configuration EdgeTX et BURC

| Paramètre | Réglage |
| --- | --- |
| Module RF interne TX16S | Selon le récepteur utilisé |
| Module RF externe TX16S | OFF |
| Mode d'écolage EdgeTX | Master / SBUS Module |
| Entrée radio BURC | Aucune (`radio.input = none`) |
| Sortie radio BURC | SBUS inversé — signal SBUS au repos bas, à vérifier à l'oscilloscope |

Dans ce mode, EdgeTX active l'alimentation de la baie lorsque l'interface d'écolage est initialisée, malgré le module RF externe désactivé. Ce comportement est présent dans le code des versions [EdgeTX 2.10.0](https://github.com/EdgeTX/edgetx/blob/v2.10.0/radio/src/trainer.cpp#L179-L205) et [EdgeTX 2.11.4](https://github.com/EdgeTX/edgetx/blob/v2.11.4/radio/src/trainer.cpp#L176-L209). Voir également le [manuel EdgeTX — Trainer](https://manual.edgetx.org/color-radios/model-settings/model-setup/trainer).

Configurer les voies d'écolage dans les mixages du modèle EdgeTX pour reprendre uniquement les voies de commandes BURC nécessaires, et vérifier leur fonctionnement dans le moniteur de voies.

### GPIO18 : entrée SBUS optionnelle

L'entrée GPIO18 (TX16S vers BURC) n'est pas nécessaire pour les boutons, curseurs, commandes Xany/Sextet, POD360 tactiles ou POD360 physiques en mode manuel avec AS5600 et ADS1115. Elle est nécessaire si le BURC doit récupérer les axes du joystick de la radio ou une voie radio utilisée comme source de puissance des POD.

Avec le montage à trois connexions, laisser GPIO18 non connecté, désactiver l'entrée radio et **ne pas utiliser les modes POD dépendant des voies radio entrantes**.

> [!NOTE]
> **État de validation :** compatibilité du mode d'écolage et activation de l'alimentation vérifiées dans le code EdgeTX. Le montage complet reste à tester sur TX16S MK1 et MK2 avec le BURC alimenté par le MP1584. Effectuer les premiers essais sans propulsion ni actionneurs connectés.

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

Voir aussi la [page de fabrication BURC POD](../Burc_pod/).

Voir le [montage mécanique de l'option POD360](../../impression-3d/BURC/Boitier/#option-pod360--carte-de-gestion-des-as5600).

## Impression 3D

- [Boîtier et support TX16S pour BURC](../../impression-3d/BURC/)
