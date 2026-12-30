# BURC enclosure

[Français](README.md) · **English**

## Exploded view

![Exploded view of the BURC enclosure](./vue-eclatee.png)

The three parts are shown in stacking order.

## Printed parts list

![BURC enclosure parts list](./nomenclature-pieces.png)

| Item | STL file | Overall dimensions X × Y × Z (mm) |
| --- | --- | --- |
| 1 | [Part 1 (STL)](boitier1.stl) | 19.6 × 131.7 × 85.3 |
| 2 | [Part 2 (STL)](boitier2.stl) | 10.0 × 131.7 × 85.3 |
| 3 | [Part 3 (STL)](boitier3.stl) | 5.0 × 131.7 × 85.3 |

## Assembly

- Identify parts 1, 2 and 3 using the parts list.
- Arrange the three layers in the order shown in the exploded view and check hole alignment before fastening.
- The rear of part 1 has two attachment points for the mount.

## POD360 option — AS5600 management board

This additional part houses the expansion board managing the AS5600 sensors used by the POD360 controls. It is **optional** and fits between parts 1 and 2 of the standard enclosure.

**Assembly order:** P1 → POD360 option → P2 → P3.

### Exploded view with the POD360 option

![Exploded view of the BURC enclosure with the POD360 option](./vue-eclatee-option-pod360.png)

### Parts list with the POD360 option

![BURC enclosure parts list with the POD360 option](./nomenclature-option-pod360.png)

| Additional part | STL file | Overall dimensions X × Y × Z (mm) |
| --- | --- | --- |
| POD360 option | [Option Pod 360 (STL)](Option%20Pod%20360.stl) | 8.3 × 131.7 × 85.3 |

All three parts of the standard enclosure are retained. The circuit board and fasteners are not shown in the mechanical views above.

### AS5600 management board assembly

![BURC POD360 board assembly and connection to the BURC screen](./montage-carte-option-pod360.png)

The board mounts on the four internal standoffs of the module. The two POD connectors fit into the side recesses of the enclosure.

The connector on the right is connected to the BURC screen: **SDA → GPIO 19** and **SCL → GPIO 20**.

## Components and fasteners
