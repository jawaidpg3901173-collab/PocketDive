# <img src="docs/icon.svg" width="40" height="40" align="absmiddle" alt=""> PocketDive

An experimental, open-source port of OpenAI's Skydive to Android.

**[⬇️ Download PocketDive (APK)](https://github.com/jawaidpg3901173-collab/PocketDive/releases/latest/download/pocketdive.apk)** · [All releases](https://github.com/jawaidpg3901173-collab/PocketDive/releases)

PocketDive requires access to OpenAI’s Skydive, which is currently available to **ChatGPT Pro** users in supported regions outside the EU, Switzerland and the UK. See the [OpenAI announcement](https://openai.com/index/meet-skydive/) for full eligibility criteria.

You’ll also need an ARM64 phone running **Android 13 or later**.

## Install

1. On your phone, open the [download link](https://github.com/jawaidpg3901173-collab/PocketDive/releases/latest/download/pocketdive.apk) and open `pocketdive.apk`. If Android asks, allow installs from your browser or chat app.
2. If **Google Play Protect** says **App blocked to protect your device**, it is blocking every app from outside the Play Store that asks for Accessibility access. To install anyway:
   1. Open the **Play Store**, tap your profile picture, then **Play Protect → ⚙️**.
   2. Turn off **Scan apps with Play Protect**.
   3. Open `pocketdive.apk` again and tap **Install**.
   4. Turn **Scan apps with Play Protect** back on.

   Or install from a computer over USB with `adb install pocketdive.apk`, which Play Protect does not block.
3. If **PocketDive Controls** is greyed out in Accessibility, Android has restricted it:
   1. Tap **PocketDive Controls** once and dismiss the message.
   2. Go to **Settings → Apps → PocketDive**, tap **⋮**, then **Allow restricted settings**, and confirm.

## How to use

1. Open PocketDive.
2. Sign in with ChatGPT.
3. Tap **Enable app access**, then turn on [**PocketDive Controls**](docs/controls.jpg) in Android’s Accessibility settings.
4. Tap **Start**.

On Samsung Galaxy, go to **Accessibility → Installed apps → PocketDive Controls** and turn on the top switch.

To launch from Quick Settings, open the **•••** menu, choose **Add to Quick Settings**, and confirm. Tap the PocketDive tile to start a session. When it shows **Active**, tap it again to stop sharing.

To add a home screen widget, open the **•••** menu and choose [**Add Widget to Home**](docs/widget.png). Tap Axi in the widget to start a session. The widget stays empty until the session ends and Axi returns.

During a session, PocketDive shares your screen and microphone audio with OpenAI. Return to PocketDive and tap **Stop** to end sharing. Sessions end automatically after 10 minutes.

## Develop

Use JDK 21, Android SDK 37, Build Tools 37.0.0 or 36.0.0, and Node 24+. Set `JAVA_HOME` and `ANDROID_HOME`.

For a debug build, run `./gradlew assembleDebug` and install `app/build/outputs/apk/debug/app-debug.apk`.
Look for **PocketDive Dev** and **PocketDive Controls (Dev)** when testing alongside the release app.

```sh
./gradlew testDebugUnitTest lintRelease
node --test tests/*.test.mjs
./gradlew connectedDebugAndroidTest  # Set ANDROID_SERIAL first
```

The [device benchmark](docs/benchmark.md) runs locally without a ChatGPT account.

## Release

Bump `versionCode` and `versionName` in `app/build.gradle.kts`. The first time, run `./scripts/new-key.sh` to create `release.p12` (alias `pocketdive`) and its one-line `password` file in `POCKETDIVE_KEY_DIR` (default `~/.local/share/pocketdive`). Back up that folder: every update must be signed with the same key.

Run `./scripts/release.sh` to test, sign, and verify. Attach `pocketdive.apk` and `pocketdive.apk.sha256` from `app/build/outputs/apk/release/` to a GitHub Release. Keep the file name `pocketdive.apk` so the download link keeps working.

---

[MIT License](LICENSE). Made by Axiroid. For any questions, reach me at [saadbinjawaid@gmail.com](mailto:saadbinjawaid@gmail.com). Not affiliated with OpenAI.
