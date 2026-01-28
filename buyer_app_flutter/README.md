# B2B Buyer – Flutter

B2B buyer app with login, product listing (with search), and product detail.

## Features

- **Login** – Email/password sign-in (any values accepted for demo)
- **Product listing** – List of products with search by name, SKU, or category
- **Product detail** – View product details (SKU, price, min order, category)

## Prerequisites

- [Flutter SDK](https://flutter.dev/docs/get-started/install) installed

## Run

From this directory:

```bash
# Generate platform folders (android, ios, etc.) if missing
flutter create .

# Install dependencies
flutter pub get

# Run on connected device or emulator
flutter run
```

## Project structure

- `lib/main.dart` – App entry, theme, auth-aware home, route for product detail
- `lib/providers/auth_provider.dart` – Auth state (Provider)
- `lib/data/products.dart` – Product model and mock list
- `lib/screens/login_screen.dart` – Login
- `lib/screens/product_listing_screen.dart` – Listing + search
- `lib/screens/product_detail_screen.dart` – Product detail

---

## Flutter not seeing my Android phone

If `flutter devices` doesn’t list your phone, work through these on **Windows**:

### 1. Enable USB debugging on the phone

1. Open **Settings → About phone**.
2. Tap **Build number** 7 times until you see “You are now a developer”.
3. Go back to **Settings → Developer options**.
4. Turn **USB debugging** on.
5. (Optional) Turn **Install via USB** / **USB debugging (Security settings)** on if your OEM has it.

### 2. Connect and authorize the PC

1. Use a **data-capable** USB cable (not charge-only).
2. Connect the phone. When prompted on the phone, choose **File transfer / MTP** (or “Transfer files”), not “Charging only”.
3. On the phone, **allow** “Allow USB debugging?” and check “Always allow from this computer” if you want.
4. Unplug and plug back in once if it still doesn’t show up.

### 3. Install or fix the Android SDK (Flutter uses this to see devices)

Run:

```bash
flutter doctor -v
```

- If **Android toolchain** is missing or has errors:
  - Install [Android Studio](https://developer.android.com/studio) (or at least the [command-line tools](https://developer.android.com/studio#command-tools)).
  - In Android Studio: **More Actions → SDK Manager → SDK Tools** → enable **Android SDK Platform-Tools** (and a recent **Android SDK Platform**, e.g. 34).
- Accept licenses:

  ```bash
  flutter doctor --android-licenses
  ```

- Ensure Flutter can find the SDK. Set **ANDROID_HOME** (or **ANDROID_SDK_ROOT**) to your SDK folder, e.g.:
  - Default with Android Studio: `C:\Users\<YourUser>\AppData\Local\Android\Sdk`
  - Add to PATH: `%ANDROID_HOME%\platform-tools` so `adb` works.

### 4. Check that the phone is visible to ADB

In a **new** terminal (so PATH is updated):

```bash
adb devices
```

You should see your device. If it’s **unauthorized**, unlock the phone and look for the “Allow USB debugging?” dialog again.

### 5. Install OEM USB drivers (Windows only)

If the device still doesn’t appear in `adb devices`:

- **Samsung**: [Samsung USB Driver](https://developer.samsung.com/android-usb-driver)
- **Google Pixel**: usually works with [Google USB Driver](https://developer.android.com/studio/run/win-usb) from SDK Manager.
- **Others**: install the manufacturer’s “USB driver for development” or “PC sync” driver from their support site.

Then unplug the phone, reboot the PC if needed, plug the phone back in, and run `adb devices` again.

### 6. Verify in Flutter

```bash
flutter devices
```

Your phone should be listed. Then:

```bash
flutter run
```
