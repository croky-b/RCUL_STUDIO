# Boîtier BURC

**Français** · [English](README.en.md)

## Vue éclatée

![Vue éclatée du boîtier BURC](./vue-eclatee.png)

Les trois pièces sont représentées dans leur ordre d'empilement.

## Nomenclature des pièces imprimées

![Nomenclature des pièces du boîtier BURC](./nomenclature-pieces.png)

| Repère | Fichier STL | Encombrement X × Y × Z (mm) |
| --- | --- | --- |
| 1 | [Pièce 1 (STL)](boitier1.stl) | 19,6 × 131,7 × 85,3 |
| 2 | [Pièce 2 (STL)](boitier2.stl) | 10,0 × 131,7 × 85,3 |
| 3 | [Pièce 3 (STL)](boitier3.stl) | 5,0 × 131,7 × 85,3 |

## Montage

- Repérer les pièces 1, 2 et 3 à l'aide de la nomenclature.
- Présenter les trois couches dans l'ordre indiqué par la vue éclatée et vérifier l'alignement des perçages avant fixation.
- Le dos de la pièce 1 comporte deux points de liaison pour le support.

## Option POD360 — carte de gestion des AS5600

Cette pièce additionnelle permet de loger la carte d'extension de gestion des capteurs AS5600 utilisés par les POD360. Elle est **optionnelle** et vient s'intercaler entre les pièces 1 et 2 du boîtier standard.

**Ordre de montage :** P1 → Option POD360 → P2 → P3.

### Vue éclatée avec l'option POD360

![Vue éclatée du boîtier BURC avec l'option POD360](./vue-eclatee-option-pod360.png)

### Nomenclature avec l'option POD360

![Nomenclature du boîtier BURC avec l'option POD360](./nomenclature-option-pod360.png)

| Pièce supplémentaire | Fichier STL | Encombrement X × Y × Z (mm) |
| --- | --- | --- |
| Option POD360 | [Option Pod 360 (STL)](Option%20Pod%20360.stl) | 8,3 × 131,7 × 85,3 |

Les trois pièces du boîtier standard sont conservées. La carte électronique et la visserie ne sont pas représentées dans les vues mécaniques ci-dessus.

### Montage de la carte de gestion des AS5600

![Montage de la carte BURC POD360 et raccordement à l'écran BURC](./montage-carte-option-pod360.png)

La carte se fixe sur les quatre plots intérieurs du module. Les deux connecteurs POD s'encastrent dans les encoches latérales du boîtier.

Le connecteur de droite est raccordé à l'écran BURC : **SDA → GPIO 19** et **SCL → GPIO 20**.

## Composants et visserie


