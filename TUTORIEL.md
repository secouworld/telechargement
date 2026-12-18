# Tutoriel : télécharger et contrôler un fichier avant de l’ouvrir

Ce dépôt fournit un petit vérificateur SHA-256 pour les téléchargements
autorisés. Il ne télécharge, n’installe et n’exécute aucun fichier. Un hash
conforme indique que le fichier correspond à la valeur de référence choisie;
il ne prouve pas à lui seul que le fichier est sûr.

**Coût :** outils gratuits intégrés à Windows; WinGet est inclus dans Windows
récent.  
**Vérification des liens et licence :** 2026-12-18.

## 1. Identifier le bon logiciel

1. Rechercher d’abord le site officiel de l’éditeur ou du projet. Éviter les
   boutons publicitaires et les sites miroirs non validés.
2. Vérifier le nom du produit, l’éditeur, le système, l’architecture et les
   conditions de gratuité/licence. « Gratuit à télécharger » ne signifie pas
   toujours « gratuit à utiliser ».
3. Si vous choisissez WinGet, utiliser `winget search "<nom>"`, puis
   `winget show --id <identifiant> --exact` pour examiner l’éditeur, la
   source, la version et les détails disponibles. Les métadonnées peuvent
   être incomplètes : confirmer aussi sur la page officielle du projet.
4. N’installer qu’après avoir contrôlé l’identifiant exact et les conditions.
   Exemple de forme, à remplacer après vérification :  
   `winget install --id <identifiant> --exact`
5. Lire les accords et les invites de l’installateur. Ne pas ajouter
   `--silent`, `--force` ou `--ignore-security-hash` pour contourner les
   contrôles.

WinGet et ses métadonnées ne garantissent pas qu’un logiciel soit gratuit,
sans publicité ou adapté à votre besoin; vérifiez ces points auprès de
l’éditeur.

## 2. Vérifier une somme SHA-256 publiée par le projet

1. Télécharger le fichier depuis la page officielle et conserver son chemin.
2. Sur une page officielle distincte ou la documentation authentique du
   projet, relever la somme **SHA-256** de la même version et du même fichier.
   Ne pas recopier une valeur depuis un site miroir inconnu.
3. Dans PowerShell, depuis ce dépôt, lancer :

   ```powershell
   .\scripts\Test-DownloadHash.ps1 `
     -Path "C:\Users\Vous\Downloads\outil.exe" `
     -ExpectedSha256 "COLLER_ICI_LES_64_CARACTERES_HEXADECIMAUX"
   ```

4. Continuer seulement si `Match` vaut `True`. En cas de somme invalide ou
   différente, le script affiche une erreur et retourne un code d’échec :
   ne pas ouvrir le fichier; vérifier la version et retélécharger depuis la
   source officielle.
5. Si le projet publie une signature numérique, vérifier aussi l’éditeur et
   l’état de signature selon sa documentation. Une somme et une signature
   valides ne dispensent pas de vérifier la source, la licence et le contenu.

Pour contrôler rapidement un fichier sans le script :

```powershell
Get-FileHash -LiteralPath "C:\Users\Vous\Downloads\outil.exe" -Algorithm SHA256
```

Le hash de référence doit être obtenu par un canal digne de confiance. Si
le site ou le compte éditeur est compromis, la somme publiée peut l’être
aussi. L’outil ne détecte pas les malwares.

## Sources officielles

- [Microsoft : utiliser WinGet](https://learn.microsoft.com/en-us/windows/package-manager/winget/) — disponibilité et fonctionnement, consulté le 2026-12-18.
- [Microsoft : rechercher des paquets](https://learn.microsoft.com/en-us/windows/package-manager/winget/search) — `winget search`, consulté le 2026-12-18.
- [Microsoft : afficher les détails d’un paquet](https://learn.microsoft.com/en-us/windows/package-manager/winget/show) — `winget show`, consulté le 2026-12-18.
- [Microsoft : installer un paquet](https://learn.microsoft.com/en-us/windows/package-manager/winget/install) — options de sécurité et d’installation, consulté le 2026-12-18.
- [aria2](https://github.com/aria2/aria2) — référence open source complémentaire, licence GPL-2.0 contrôlée le 2026-12-18. Le dépôt ne lance pas aria2 et son usage ne change pas les conditions de la source téléchargée.
