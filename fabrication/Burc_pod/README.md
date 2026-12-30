# BURC POD — carte d'extension POD360

**Français** · [English](README.en.md)

**Révision du PCB : v1.0**

Cette carte optionnelle permet au BURC V2 de gérer jusqu'à deux commandes POD360, chacune équipée d'un capteur d'angle magnétique AS5600 et d'un potentiomètre de gaz.

## Fichiers de fabrication

- [BURC POD v1.0 — archive ZIP](./Burc_pod_v1.0.zip)

## Vue du PCB

![PCB BURC POD v1.0 — face composants](./BURC_POD_v1.0.png)

## Composants à installer

| Quantité | Composant | Emplacement / fonction |
| ---: | --- | --- |
| 1 | Module TCA9548A | Empreinte de gauche : multiplexeur I²C pour les capteurs AS5600 |
| 1 | Module ADS1115 | Empreinte de droite : conversion des signaux analogiques des potentiomètres |
| 2 | Connecteurs 5 broches | POD_1 et POD_2, à gauche |
| 1 | Connecteur 4 broches | Liaison I²C et alimentation vers l'écran BURC, à droite |

Respecter l'orientation des modules et les repères des broches avant de les souder.

## Raccordements

### Vers les commandes POD360

Les connecteurs POD_1 et POD_2 ont le même brochage, de haut en bas dans la vue du PCB.

| Broche | Signal |
| ---: | --- |
| 1 | VCC (3,3 V) |
| 2 | GND |
| 3 | SDA |
| 4 | SCL |
| 5 | ANA — signal analogique du potentiomètre |

### Vers l'écran BURC V2

| Connecteur à droite du PCB | Écran BURC V2 |
| --- | --- |
| VCC | 3,3 V |
| GND | GND |
| SDA | GPIO19 |
| SCL | GPIO20 |

> [!IMPORTANT]
> Alimenter la carte BURC POD en **3,3 V**, conformément au raccordement prévu sur l'écran BURC V2.

## Montage dans le boîtier

![Montage de la carte BURC POD et raccordements](../../impression-3d/BURC/Boitier/montage-carte-option-pod360.png)

Le PCB se fixe sur les quatre plots intérieurs de l'extension optionnelle du boîtier BURC. Les deux connecteurs POD s'encastrent dans les encoches latérales prévues à cet effet.

## Documentation associée

- [BURC V2 — écran et raccordements](../BURC_V2/)
- [Boîtier BURC — option POD360](../../impression-3d/BURC/Boitier/#option-pod360--carte-de-gestion-des-as5600)
- [Commande POD360 — AS5600 et pièces imprimées](../../impression-3d/BURC/POD360/)
- [Extension POD360 pour TX16S](../../impression-3d/BURC/Extension%20pod360%20TX16S/)
