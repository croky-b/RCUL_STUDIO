# RCUL Studio — installation

[Français](README.md) · **English**

The complete Studio distribution is provided through [GitHub Releases](https://github.com/croky-b/RCUL_STUDIO/releases). The first 2.1 suite archive is available: **[Download RCUL Studio 2.1 (ZIP, 88.2 MB)](https://github.com/croky-b/RCUL_STUDIO/releases/download/V2.1/RCUL_Studio_Suite_2_1_distribution.zip)**. For later versions, see the [latest release](https://github.com/croky-b/RCUL_STUDIO/releases/latest).

RCUL Studio 2.1 includes:
- Cartes (Boards) 0.134;
- Audio 1.2;
- Écrans (Screens) 37.10;
- Console 2.4.1;
- icon converter and Wiki.

On Windows: extract the complete ZIP, then run `Ouvrir_RCUL_Studio.cmd` (Python 3 is required for the local launcher and integrated updates). Use Chrome or Edge for Web Serial. File mode via `Studio.html` lets you open the HTML applications offline, without the integrated update manager.

## Upgrade to Studio 2.2.1 — differential Screens updates and direct launch

**[Download the Studio 2.2.1 patch (ZIP)](RCUL_Studio_2_2_mise_a_niveau.zip?raw=1)** — apply after installing the 2.1 distribution, or over an existing Studio 2.2 installation.

1. Close Studio and its open applications.
2. Extract the patch to the existing `RCUL_Studio` folder, alongside `Ouvrir_RCUL_Studio.cmd`, and allow replacement of the launcher files. The `Applications` folder and projects are not replaced.
3. Restart Studio (version 2.2.1), then choose **Mises à jour de Studio → Vérifier sur GitHub** (Studio updates → Check GitHub) and install Screens V37.11 if needed.

### Two launch shortcuts

- `Ouvrir_RCUL_Studio.cmd`: starts Studio and lets you choose the browser.
- `Ouvrir_RCUL_Studio_Direct.cmd`: starts the same local server directly in the saved browser (or the default Windows browser), without the browser selector. Updates and Console are available in both modes.
- `Studio.html`: offline file mode, without the update manager. To use integrated updates, use either launcher shortcut (Python 3 required).

Screens now uses its [differential block catalogue](https://github.com/croky-b/RCUL_STUDIO_UPDATE/blob/main/studio/ecrans/catalogue.ecrans.json). Studio reuses unchanged blocks from the version already installed; a full installation is also possible using the same blocks. SHA-256 hashes are verified before activation. The standalone HTML remains usable offline. The update from V37.10 to V37.11 reuses 16 of 17 blocks and downloads 2.68 MB.

The existing [Cartes and Audio catalogue](https://github.com/croky-b/RCUL_STUDIO_UPDATE/blob/main/studio/catalogue.studio.json) is unchanged. The patch also includes `Publier_Ecrans.py` to prepare future Screens versions.

Firmware is independent of Studio versions. Firmware installation and updates are managed from the Cartes application.
