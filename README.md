# Homebrew : applications d'aloulouamine

## Veltipa

[Veltipa](https://github.com/aloulouamine/veltipa) est un historique du presse-papiers chiffré pour Mac (macOS 13 ou plus récent).

```bash
brew install --cask aloulouamine/tap/veltipa
```

Veltipa n'est pas encore notarisée par Apple : au premier lancement, macOS la bloque. Ouvrez **Réglages Système → Confidentialité et sécurité**, puis cliquez sur **Ouvrir quand même**.

Mettre à jour :

```bash
brew upgrade --cask veltipa
```

Désinstaller, en gardant l'historique :

```bash
brew uninstall --cask veltipa
```

Avec `--zap`, l'historique, les images et les réglages sont aussi mis à la corbeille.
