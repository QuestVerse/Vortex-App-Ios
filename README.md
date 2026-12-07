# Vortex — kit de compilation iOS

Ce projet enveloppe le site https://vortex-stream.base44.app/ dans une app iOS WKWebView. Le workflow GitHub Actions génère un vrai binaire iOS dans un fichier **vortex.ipa non signé** sur un runner macOS hébergé. Aucun Mac local n’est requis.

## Lancer la compilation

1. Décompresse ce dossier sur ton ordinateur.
2. Pour utiliser gratuitement les runners macOS standard, crée un dépôt GitHub public. Attention : l’URL et le code source seront visibles publiquement. N’utilise pas d’adresse confidentielle. GitHub facture l’usage des runners standard dans les dépôts privés selon le quota de ton compte.
3. Ajoute tous ces fichiers dans le dépôt et pousse-les sur la branche principale.
4. Ouvre l’onglet **Actions** du dépôt et active les workflows si GitHub te le demande.
5. Sélectionne **Build unsigned IPA**, puis clique sur **Run workflow**.
6. Une fois le workflow terminé, ouvre son résultat et télécharge l’artefact **unsigned-ipa**. Le fichier .ipa est à l’intérieur.

## À propos de la signature

L’IPA produit est une application iOS compilée mais **non signée**. iOS ne permet pas son installation habituelle sur un iPhone tant que l’app n’a pas été signée avec un certificat et un profil de provisioning compatibles. Le compte Apple Developer et la signature ne sont pas fournis par ce kit.

## Personnalisation

- URL : Sources/GeneratedConfig.swift
- Nom affiché et Bundle ID : project.yml
- Workflow cloud : .github/workflows/build-ipa.yml

Ce kit est généré localement dans ton navigateur. Il n’envoie pas l’URL à ce site. Quand tu lances le workflow, GitHub reçoit le projet et son URL. Vérifie que tu as le droit d’intégrer ce site dans une app.

Tarification des runners : https://docs.github.com/en/billing/managing-billing-for-github-actions/about-billing-for-github-actions
