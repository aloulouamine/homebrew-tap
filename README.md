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

Le cask suit automatiquement les nouvelles versions de Veltipa, avec une vérification chaque jour. GitHub suspend cette vérification après 60 jours sans activité dans ce dépôt : pour la relancer, ouvrez [Update Veltipa](https://github.com/aloulouamine/homebrew-tap/actions/workflows/update-veltipa.yml), cliquez sur **Enable workflow** si le bouton apparaît, puis sur **Run workflow**.

Désinstaller, en gardant l'historique :

```bash
brew uninstall --cask veltipa
```

Avec `--zap`, l'historique, les images et les réglages sont aussi mis à la corbeille.
