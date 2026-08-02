# Retro Viseur

Plugin [DankMaterialShell](https://github.com/AvengeMedia/DankMaterialShell) : un rétroviseur pour ton bureau.

Un clic sur l'icône caméra dans la DankBar ouvre un petit popup avec le flux de ta webcam en direct — comme un rétroviseur, pour voir ce qui se passe derrière toi.

*A rear-view mirror for your desktop: click the camera icon in the DankBar to open a small popup showing your live webcam feed.*

![Retro Viseur](screenshot.png)

## Fonctionnalités

- 📷 Flux caméra en direct dans un popup compact (16:9)
- 🪞 Effet miroir (image inversée horizontalement, comme un vrai rétroviseur)
- 🔍 Double-clic sur l'image : zoom ×2 sur la zone cliquée, re-double-clic pour revenir
- ⤢ Bouton dans le coin bas-droit pour agrandir le popup (×1.5), re-clic pour revenir à la taille normale
- 🔄 Changement de caméra au survol si plusieurs webcams sont connectées
- 📐 Largeur du popup réglable dans les paramètres (200–560 px)
- 🔌 La caméra n'est active que lorsque le popup est ouvert (pas de capture en arrière-plan)

## Prérequis

- DankMaterialShell
- `qt6-multimedia` + `qt6-multimedia-ffmpeg` (backend caméra Qt)
- Une webcam (`/dev/video*`)

## Installation

```bash
git clone https://github.com/elopin42/dank-retro-viseur \
    ~/.config/DankMaterialShell/plugins/RetroViseur
```

Puis : Settings → Plugins → Scan for Plugins → activer **Retro Viseur** → l'ajouter à la DankBar (Settings → DankBar → Add widget).

## Utilisation

- **Clic** sur l'icône caméra : ouvre/ferme le rétroviseur
- **Raccourci clavier** : le plugin expose un toggle IPC — `dms ipc call retroViseur toggle` — à binder dans ton compositeur :

  ```kdl
  // niri (config.kdl, dans un bloc binds {})
  Mod+Shift+C hotkey-overlay-title="Retro Viseur" { spawn "dms" "ipc" "call" "retroViseur" "toggle"; }
  ```

  ```conf
  # hyprland
  bind = SUPER SHIFT, C, exec, dms ipc call retroViseur toggle
  ```
- **Double-clic** sur l'image : zoom sur la zone cliquée ; re-double-clic : dézoom
- **Survol du popup** : affiche les boutons (inverser l'image, changer de caméra, agrandir/réduire le popup)
- **Échap** : ferme le popup

## Paramètres

| Paramètre | Description | Défaut |
|---|---|---|
| Largeur du popup | Taille du rétroviseur en pixels | 300 |
| Effet miroir | Inverse l'image horizontalement | activé |
