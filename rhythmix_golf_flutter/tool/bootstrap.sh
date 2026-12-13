#!/usr/bin/env bash
# Prépare le projet Flutter : génère les dossiers android/ et ios/ (sans
# écraser lib/ ni pubspec.yaml), crée le plugin natif local, y copie le code
# Kotlin / Swift de native/, puis règle le nom, les permissions et le son en
# arrière-plan. À lancer une fois après un clone (le CI le fait tout seul).
set -euo pipefail
cd "$(dirname "$0")/.."
ORG=com.rhythmix

# 1. Plugin natif local (décodage vidéo)
if [ ! -f packages/rhythmix_native/pubspec.yaml ]; then
  flutter create --template=plugin --platforms=android,ios --org "$ORG" \
    --project-name rhythmix_native packages/rhythmix_native
  rm -rf packages/rhythmix_native/example packages/rhythmix_native/test \
         packages/rhythmix_native/android/src/test
fi
# Le plugin généré exige le Dart de la machine qui l'a créé (ex. ^3.14.0) :
# on l'aligne sur l'application pour qu'il marche avec un Flutter un peu plus ancien.
sed -i.bak -E "s|^  sdk: .*|  sdk: '>=3.5.0 <4.0.0'|" packages/rhythmix_native/pubspec.yaml
rm -f packages/rhythmix_native/pubspec.yaml.bak
KT=$(find packages/rhythmix_native/android -name 'RhythmixNativePlugin.kt' | head -n 1)
SW=$(find packages/rhythmix_native/ios -name 'RhythmixNativePlugin.swift' | head -n 1)
if [ -z "$KT" ] || [ -z "$SW" ]; then
  echo "Fichiers du plugin introuvables (RhythmixNativePlugin.kt / .swift)" >&2
  exit 1
fi
cp native/android/RhythmixNativePlugin.kt "$KT"
cp native/ios/RhythmixNativePlugin.swift "$SW"
echo "Plugin natif : $KT et $SW"

# 2. Dossiers android/ et ios/ de l'application
if [ ! -d android ] || [ ! -d ios ]; then
  flutter create --platforms=android,ios --org "$ORG" --project-name rhythmix_golf .
  rm -f test/widget_test.dart
fi

# 3. Nom affiché, langues, permissions caméra / micro / photos, son en arrière-plan
python3 - <<'PY'
import plistlib, re, pathlib

plist = pathlib.Path('ios/Runner/Info.plist')
with plist.open('rb') as f:
    d = plistlib.load(f)
d['CFBundleDisplayName'] = 'Rhythmix Golf'
d['CFBundleName'] = 'Rhythmix Golf'
# Langues de l'app (lib/l10n/*.arb) : sans cette liste, iOS ne transmet pas
# les langues autres que l'anglais à Flutter et l'app reste en anglais.
d['CFBundleLocalizations'] = ['en', 'es', 'fr', 'de', 'ja']
d['CFBundleDevelopmentRegion'] = 'en'
# Autorisations : texte par défaut en anglais (langue de repli de l'App Store).
d['NSCameraUsageDescription'] = 'Rhythmix Golf records your swing to measure your tempo.'
d['NSMicrophoneUsageDescription'] = 'The video sound is used to detect the moment the ball is struck.'
d['NSPhotoLibraryUsageDescription'] = 'Rhythmix Golf opens the videos of your swing so it can analyze them.'
modes = d.get('UIBackgroundModes', [])
if 'audio' not in modes:
    modes.append('audio')
d['UIBackgroundModes'] = modes
# Pas de chiffrement propriétaire : évite la question « conformité export » à chaque build TestFlight
d['ITSAppUsesNonExemptEncryption'] = False
with plist.open('wb') as f:
    plistlib.dump(d, f)

man = pathlib.Path('android/app/src/main/AndroidManifest.xml')
s = man.read_text()
s = re.sub(r'android:label="[^"]*"', 'android:label="Rhythmix Golf"', s, count=1)
man.write_text(s)
print('Info.plist et AndroidManifest.xml mis à jour')
PY

# iPhone uniquement : sans ça, l'App Store exige des captures iPad et teste
# l'app sur iPad. Sur iPad, elle reste installable en mode iPhone agrandi.
# À ne pas changer une fois l'app publiée : Apple interdit de retirer l'iPad.
sed -i.bak -E 's/TARGETED_DEVICE_FAMILY = "?1,2"?;/TARGETED_DEVICE_FAMILY = 1;/' ios/Runner.xcodeproj/project.pbxproj
rm -f ios/Runner.xcodeproj/project.pbxproj.bak

flutter pub get
# 4. Icônes de l'application (assets/icon.png) pour Android et iOS
dart run flutter_launcher_icons
# 5. Écran de démarrage (assets/logo_full.png)
dart run flutter_native_splash:create
echo "Projet prêt. Android : flutter build apk --release · iOS (Mac) : flutter run --release"
