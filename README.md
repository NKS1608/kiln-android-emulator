<p align="center">
  <img src="assets/kiln-icon.png" width="160" alt="Kiln">
</p>

<h1 align="center">Kiln</h1>

<p align="center">An Android emulator for Macs with Apple Silicon, made for apps and games.</p>

<p align="center"><code>0.3.4</code> · macOS 14 or later · Apple Silicon (M1 and later) · English and Português (Brasil)</p>

<p align="center"><a href="https://github.com/NKS1608/kiln-android-emulator/releases/tag/v0.3.4"><b>Download Kiln 0.3.4</b></a> · <a href="https://ko-fi.com/nks1608">Support Kiln</a></p>

---

<p align="center">
  <img src="assets/android-home.png" width="300" alt="Android 16 running in Kiln">
</p>

Kiln runs Android 16 in a window on your Mac. Android 12L and Android TV are optional downloads. Each instance behaves like a separate phone, with its own apps, settings
and device identity, and you can run several at once. Graphics run on your Mac's GPU, and games can be played with the
keyboard, the mouse or a game controller.

## Features

### Android

- Android 16, built by the Kiln project and included in the app. A new instance starts in about half a minute and
  opens directly on the home screen.
- Android 12L (LineageOS 19.1) is a preview you download from the launcher when you want it: **New Instance with Another Android Version…**.
- Android TV (LineageOS 23.2 with the TV launcher) is a preview you download the same way. An instance of it is a TV: no SIM card,
  SMS or battery, and its models are real TVs.
- Video that apps play (H.264 and HEVC) is decoded by your Mac's video hardware, on Android 16 and on the 12L preview.
- Apps and games get OpenGL ES 3.1 and Vulkan, drawn by your Mac's GPU.
- Install `.apk`, `.xapk`, `.apkm` and `.apks` files from the toolbar, or drop them on the window. Split APKs are
  combined for you.
- Android's Download, Documents, Movies, DCIM and Music folders are kept on your Mac, inside the instance: a photo
  taken in Android is in Finder at once (**Android Folders** in the toolbar), and a file you put there is in Android.
  Other files dropped on the window go to Download.
- Root, for each instance that needs it (instance settings > **Advanced** > **Root**, or Device > **Root** in the player), with
  **KernelSU** or **Magisk**. Kiln downloads what the method needs when you turn it on. KernelSU is the default.
- Google apps are not included, but can be added with **Install Zip** (see [About the Android image](#about-the-android-image)).

### Games

- Key mapping per game. Place taps, joysticks and swipes on the screen, then assign keys to them. Key combinations
  such as ⇧Q or ⌃1 work, and several keys can be held at once. Kiln switches to a game's mapping when that game comes
  to the front.
- Two joysticks in one mapping, and a key that makes a joystick walk or run (how far the stick goes).
- Several schemes for one game, for example on foot and in a vehicle. Switch with **F1** to **F9** or **⌘1** to
  **⌘9** (scheme 1 is F1 or ⌘1, scheme 2 is F2 or ⌘2, and so on) while the mapping is on. **⌘0** turns the mapping on and
  off, like F10 and ⌃⌥.
- Camera control with the mouse, for games where you look around by dragging a thumb on the screen.
- Gyroscope aiming: in games that aim by tilting the phone, moving the mouse turns it. You can choose a key or mouse
  button (including the side buttons) to hold while aiming, and keep the mouse camera for the rest of the time.
- A key of your choice frees the mouse pointer while a mapping is on, to click the game's menus. Hold ⌥ (or another
  modifier) to free it only while held.
- Repeated taps: hold a key and the screen is tapped again and again, up to 30 times a second.
- MOBA skills: hold a key, aim with the mouse from your hero, and let go to cast.
- Zoom and scroll at a point you choose, with the mouse wheel, also while the mouse controls the camera.
- Key hints over the game show which key does what, with an opacity you choose (View > Key Hints).
- Share a game's mapping as a file with **Export…** and **Import…** in the mapping editor.
- A mouse and keyboard mode for games that support them directly, such as Minecraft.
- Game controllers connected to your Mac appear in Android as a standard gamepad.
- Controllers mapped to touches, for games without controller support: buttons, triggers and the directional pad can
  tap, a stick can drive a joystick, and the other stick can turn the camera. Pick them in the mapping editor.
- Anti-aliasing in games, as on a phone: games such as PUBG Mobile at HD quality draw it correctly.
- Refresh rates up to 180 Hz (180 Hz is experimental: the frame rate may drop). The screen's rate follows what is shown, as
  on phones with adaptive displays: a still screen slows down and a game gets the rate it runs at.
- Macros: record what you do with the mouse and the keyboard in the player and play it back (the **Macros** menu).
- A graphics backend for OpenGL ES games, per instance (instance settings > **Graphics backend**): **Vulkan** (the default) or **Metal**
  (experimental). It changes how OpenGL ES calls reach your Mac's GPU; apps that use Vulkan directly are not affected.
- Upscaling in the player: **MetalFX** or **FSR 1.0** enlarge the picture to the window with sharper detail, so an instance
  can run at a lower resolution (there is a 900p option) and still look good on a larger window.
- A performance overlay (⌥⌘F): the frame rate and frame time, and in its full form a frame-time graph, 1% and 0.1% lows,
  the Mac's GPU and the processes' load, and the Android's own CPU and memory.

### Instances

- Choose from 16 phone models, including the Samsung Galaxy S24 Ultra, Pixel 9 Pro, OnePlus 12 and ROG Phone 8.
  Android reports the chosen phone's model and system details to apps.
- Each instance has its own SIM card (39 operators in 15 countries, or none), phone number, IMEI, serial number and
  Wi-Fi network, and you can change the operator, the number and the IMEI. Its battery charges and drains like a real
  one.
- A proxy for each instance: SOCKS5 or HTTP CONNECT, with a login if the proxy asks for one.
- Receive SMS from a number or a name (Device > **Receive SMS…** in the player), for sign-up codes and tests.
- GPS at a place you choose, or along a route you import in the player (a GPX file or a list of coordinates), on
  foot, by bicycle, by car or at the times recorded in the file.
- Choose which GPU games see (Adreno 740, Adreno 650 or Mali-G68), and set CPU and memory with the Low, Medium or High
  preset.
- Each instance has its own window and Dock icon color. Closing the window can leave Android running: the instance
  stays in the Dock, and clicking it brings the window back.

### For developers

- A shell inside Android, one click from the launcher, with a full terminal.
- adb, turned on per instance and reachable only from your Mac.
- **Error Report** collects an instance's logs, a screenshot and a short screen recording in one zip file.
- `kilnctl`, a command-line tool for everything the launcher does.

## Install

1. Download `Kiln-0.3.4.dmg` from the [release page](https://github.com/NKS1608/kiln-android-emulator/releases/tag/v0.3.4)
   and open it.
2. Drag **Kiln** to **Applications**.
3. Kiln is not notarized by Apple yet, so macOS asks for confirmation the first time. Right-click Kiln, choose
   **Open**, and confirm. You can also allow it in System Settings > Privacy & Security.
4. In the launcher, click **+** to create an instance, then **Start**.

A new instance uses about 3 GB on your Mac and grows as you install apps. The storage size you choose is what Android
reports; your Mac only stores what is actually written, and space Android frees is returned to your Mac. With the Low preset, plan on 4 GB of memory for each running
instance.

### Updating from an earlier version

Quit your instances, then replace Kiln in Applications. The first time you start an instance made with an earlier version, Kiln
updates its Android to the one it carries, keeps its apps, data and accounts, and deletes the old system once the new one has
started. **Go Back to Previous System** restores the old one until then. An instance that is running is not touched.

The first time a game opens after an update, it may take longer to load once.

Kiln can also look for new versions itself, if you allow it (it asks once, and **Settings** has the switch). It reads a
small signed file from the latest release here on GitHub, at most once a day, and sends nothing about you. Nothing is
downloaded or installed until you click **Update**, and Kiln asks you to close running instances first. When a new
version has the same Android as yours, only the app is downloaded (about 30 MB) and your Android stays as it is.

## About the Android image

The Android 12L preview is LineageOS 19.1, built the same way and signed with the same keys. Root (KernelSU) works on it, and its camera and audio have had less testing than Android 16's.

The included Android is LineageOS 23.2 (Android 16), built from source by the Kiln project and signed with Kiln's own
keys. Thanks to jqssun's [android-lineage-qemu](https://github.com/jqssun/android-lineage-qemu), whose images earlier
versions of Kiln used.

Google apps may not be redistributed, so Kiln does not include them. To use apps that need Google Play services,
download a GApps package for Android 16 (arm64), such as [MindTheGapps](https://github.com/MindTheGapps) or
[NikGApps](https://nikgapps.com) Core, and install it with **Install Zip**, ideally before the instance's first start.
Kiln is tested with both.

Some apps are left out of the image on purpose: music player, recorder, calculator, clock, calendar, contacts,
messaging and the setup wizard. Always-on display, hotspot, tethering and casting are also not included.

## Using Kiln

| Task | How |
| --- | --- |
| Create an instance | **+** in the launcher, then choose the phone, screen and performance in its settings (tabs **General**, **Device**, **Network**, **Advanced**; **Save** applies them at the next start, except a few that apply at once while it runs) |
| Update an instance's Android | **Update Android** in the launcher, with the instance stopped |
| Back, Home, Recents | Toolbar buttons. Middle click is Home |
| Long press | Right click |
| Volume | **−** and **+** in the toolbar |
| Install an app | **Install APK** in the toolbar, or drop it on the window |
| Copy a file into Android | Drop it on the window: it goes to Download |
| Open Android's folders on the Mac | **Android Folders** in the player's toolbar or the launcher |
| Root (KernelSU or Magisk) | Instance settings > **Advanced** > **Root**, or Device > **Root** in the player |
| Change the Wi-Fi name, access point, MAC or home network | Instance settings > **Network** |
| Enlarge the picture with an upscaler | Instance settings > **Device** > **Upscaling**, or View > **Upscaling** while it runs |
| Choose the picture Android's camera shows without a webcam | Instance settings > **General** > Camera > **Still image** |
| Show the performance overlay | View > **Performance HUD** (⌥⌘F): off, compact, full |
| Send what you do in one instance to the others | View > **Mirror Input to Other Instances** (⌥⌘M) |
| Send an instance's network through a proxy | Instance settings > **Network** > **Proxy**. Paste `socks5://host:port:user:password` into **Host** |
| Change the Mac's speakers or microphone while it runs | Device > **Sound Output** or **Microphone Input** in the player |
| Receive an SMS | Device > **Receive SMS…** in the player |
| Install a flashable zip, such as GApps | **Install Zip** in the launcher, with the instance stopped |
| Open the recovery | **Recovery** in the launcher, with the instance stopped |
| Run a GSI instead of Kiln's Android | The arrow next to **+**, then **New Instance with a GSI…** |
| Set the storage size | Instance settings > **General** > **Storage**, before the first start |
| Set the SIM's country | Instance settings > **Network** > **SIM**. **New** generates another SIM |
| Map keys for a game | Open the game, then **Key Mapping** in the toolbar (⌘K) |
| Turn a game's mapping on or off | ⌃⌥ (Control+Option) or F10. A game opens with its mapping off |
| Use mouse and keyboard as on a PC | Key Mapping > **Mouse and keyboard mode**, then ⌃⌥ |
| Control a game's camera with the mouse | Key Mapping > **Mouse Area**, placed over the camera |
| Aim by tilting, in games that support it | Key Mapping > **Gyroscope**, then ⌃⌥ |
| Free the mouse pointer while mapping | Set a key under **Free pointer** in Key Mapping |
| Share a mapping | Key Mapping > **Export…** or **Import…** |
| Show the mapped keys on the game | View > **Key Hints** |
| Follow a GPS route | **Location** > **Import Coordinates…** in the player, with GPS location on |
| Keep an instance in another folder | **Move…** in the launcher |
| Mouse look (default mapping) | ` (backtick) |
| Full screen | The window's green button, or ⌃⌘F |
| Rotate the screen | **Rotate** in the toolbar (⌘R) |
| Open a shell in Android | **Shell** in the launcher, while the instance runs |
| Collect logs for a bug report | **Error Report** in the launcher |

`kilnctl` is at `/Applications/Kiln.app/Contents/Helpers/kilnctl`. Run it without arguments to see its commands.

## What's new in 0.3.4

- **Android updates by itself when an instance starts.** If Kiln has a newer Android than the one an instance runs, it updates the
  instance first and keeps its apps, data and accounts. When the new Android has started, the old system is deleted, and so is the
  shared base it used (about 2 GB for the Android 16). A newer Android reaches Kiln with a new version of the app or as a download
  from the update banner; getting the download is the only step you choose. **Go Back to Previous System** works until the
  new Android has started once. An instance you went back on is not updated again by itself.
- **The shared base of an Android build no longer takes a second copy.** A new instance leans on a read-only copy of the system
  disk, which is now a clone of the image's own disk (on the same APFS volume) and stays compressed: about 1 GB instead of 1.8 GB for
  the Android 16. Starting from it took the same time and CPU as before.
- **Android TV preview.** Download it from **New Instance with Another Android Version…**. Instances of it have no SIM card, SMS or
  battery, and the model list is real TVs.
- **Video is decoded on the Mac.** H.264 and HEVC go through your Mac's video hardware instead of the CPU of Android. On NIKKE's
  recruit screen the Android used 66.6% of a vCPU instead of 96.5%, and the Mac used 130% of a core in total instead of 153%.
- **Macros.** Record and play mouse and keyboard input in the player.
- **Metal as a graphics backend (experimental).** OpenGL ES games can run on Metal instead of Vulkan. Genshin Impact and NIKKE ran at
  60 fps on Metal in our tests. Vulkan stays the default.
- **Android 12L got a recovery.** **Install Zip** works as on the 16, `/data` is made at the size you choose, and there is no longer
  a Virtual SD Card in it. The 12L has one system slot now, as the 16.
- Fixed: the microphone stopped working after a while (issue #9). macOS stops an audio engine by itself when the input device
  changes (a Bluetooth headset, the default device, sleep); Kiln now opens the microphone again within about two seconds.
- Fixed: the radio (16) and Bluetooth (12L) services used a whole virtual CPU while no player window was open.
- Fixed: Bluetooth did not come back when the player's window opened after Android had started.
- Fixed: a long instance name or a deep folder could stop the instance from starting (a socket's path has a 103-byte limit on macOS).
- Fixed: a file the guest refuses to take now fails at once instead of hanging, and does not spoil the next transfer.
- The boot animation fills the screen with its dark background, with no black borders around it.
- The keys of an Android 16 instance's `/data` live on their own disk now, and the system disk is a thin layer on the shared base.
  Instances made before 0.3.4 move over the first time they start.
- A review of the graphics code that decodes what apps send fixed bounds on guest-sized replies, queues that could grow without
  limit, a short write on the renderer's socket and the owner of a graphics buffer.

The Android 16 build is new, and the Android 12L build is newer than the one of 0.3.3.

## What's new in 0.3.3

- Fixed: an instance with root did not start after **Update Android**. Its root kit still held the old Android's boot settings, so Android stopped at "vbmeta digest mismatch" and restarted without end. The root kit is now made again whenever the instance's Android changes.
- **Root with KernelSU is ready at the first start.** Kiln makes the root kit before Android starts and installs KernelSU's app once it is up, so turning root on no longer needs a restart. If the kernel cannot be downloaded (no connection), the instance starts without root and Kiln offers the old way, with the restart.
- **A window for updates.** When a newer Kiln or a newer Android image is out, a window shows what is new in it, once for each version. **Check for Updates…** shows it again, the sidebar's **What's New** link too, and **Update Android** on an instance now shows the latest release notes before it asks.

Android 16 and the Android 12L image are the same builds as in 0.3.2.3.

## What's new in 0.3.2.3

- **Root with KernelSU.** KernelSU is built into the Android kernel, so there is no boot image to patch and nothing to set up inside
  Android: turn on **Root** for the instance, let Kiln add it once Android is up, restart, then allow the apps you want in the KernelSU
  app's Superuser tab. It works on Android 16 and on the 12L preview. Kiln downloads the kernel (`Kiln-KernelSU-v3.3.2-2b7eda54.Image`,
  from the [kernelsu release](https://github.com/NKS1608/kiln-android-emulator/releases/tag/kernelsu), built from the source in this
  repository) and KernelSU's app from its author's page. New instances use KernelSU; instances that already had root on keep Magisk. Pick
  the method in **Advanced**, next to the root switch. `kilnctl root <instance> on [kernelsu|magisk]`.
- Fixed: root with Magisk did not give `su`. Magisk's daemon stops at boot until its app has run its "additional setup", which
  nothing did. Kiln now opens the app, taps through it and lets Android restart once, the first time an instance starts with Magisk. The
  instance's window must be open for it (`kilnctl start --headless` does not do it).

The Android is the same build as 0.3.2.1, so Kiln's own update downloads only the app (about 35 MB).

## What's new in 0.3.2.1

- The microphone can be turned on and off while Android runs: switch it in the instance settings and click **Save**. The setting no
  longer waits for a restart. An instance that was already running when you installed this version needs one restart first.
- The microphone's input device sits with the sound output in the settings, and Device > **Microphone Input** in the instance window
  switches it, as **Sound Output** does for the speakers.
- Fixed: turning the microphone off in the player left its connection to Android open, so turning it on again did not work.

The Android is the same build as 0.3.2, so Kiln's own update downloads only the app (about 35 MB).

## What's new in 0.3.2

- Proxy for an instance (Settings > Network > Proxy, or `kilnctl set <instance> proxy=...`). Kiln sends all of the instance's TCP traffic
  through a SOCKS5 or HTTP CONNECT proxy on your Mac or your network, with or without a login, whether or not the app reads Android's proxy
  setting. The proxy resolves names; neither Android nor your Mac does. UDP (other than DNS) and IPv6 are blocked while a proxy is set, and if
  the proxy stops answering the instance has no network instead of a direct one. Paste `socks5://host:port:user:password` (or `http://...`)
  into the Host field and Kiln fills the other fields. **Copy** and **Clear** are under them. This replaces the HTTP proxy setting of earlier
  versions. The proxy needs the instance's window open, so `kilnctl start --headless` has none.
- Android 12L (LineageOS 19.1) as an optional download, marked preview. It is not inside the app: **New Instance with Another Android
  Version…** downloads it (about 870 MB, checked against the release's signature) and creates an instance from it. **Update Android**
  works on it as on Android 16 and keeps the instance's data.
- A new Android 16 build. Both Androids are signed `user` builds with release keys and report Kiln's own hardware name. Open each
  existing instance and click **Update Android** to move it to the new build. Its data stays.
- The settings screen no longer locks while an instance runs. Sound output, microphone device, scroll direction, upscaling, minimum
  background use, Dock icon color and battery mode apply when you click **Save**. The other rows are greyed out, and a click on one says
  it applies at the next start. In the instance window, Device > **Sound Output** and **Microphone Input** switch the Mac's devices.
- Duplicate an instance (the launcher button, or `kilnctl duplicate`): a copy with its own adb port and phone identity.
- Installing a GSI asks for the storage size first (64 GB and up, which leaves room for the grown system). `kilnctl gsi-fit` makes a GSI's
  system disk smaller.
- The terminals in the launcher use a Rust agent in the guest, with four terminals and one agent lock across processes.
- Fixed: an input freeze; root (Magisk) on instances whose image is not the one inside the app; the camera channel reported a failed write
  once a second and now reports it once per episode.

Generic System Images from phone makers (One UI and similar) can fail to boot.

## What's new in 0.3.1

- **Two-finger scrolling on the trackpad follows your fingers and flings like a phone.** In 0.3.0 each movement became a short, fixed swipe, so a scroll
  went in steps and stopped dead. Now the touch in Android follows the gesture one to one and lifts when your fingers do, so Android scrolls
  and flings with its own physics. A mouse wheel scrolls as before, and **Invert scroll direction** (Settings, General) still turns either around.
  A gesture that goes past the edge of the screen lifts there and lets Android finish the scroll, and the pointer's own moves no longer pull the
  touch back to where the gesture began (a quick movement used to return to the start).
- No new Android: this version updates in place, and **Update Android** is not needed.

## What's new in 0.3.0

- **Settings in four tabs, with Save and Cancel.** **General** (performance, storage, camera, microphone, GPS), **Device** (the phone
  model, its screen and upscaling), **Network** (Wi-Fi and SIM) and **Advanced** (CPUs, memory, adb, root, exact screen size,
  refresh rate, VSync, the phone's strings and the GPU). Nothing is applied until you click **Save**; changes wait if you pick another
  instance in the list.
- **Root (Magisk) in Advanced.** Magisk is now v31.1. Root also works on instances whose Android was moved between builds.
- **Change the network.** The Wi-Fi name, the access point's address (BSSID), the Wi-Fi MAC address and the home network (192.168.N.x) can
  be set per instance, in **Network** or with `kilnctl set`. The MAC keeps the form `02:XX:XX:00:00:00`, the only one Android can use.
- **Upscalers.** **MetalFX** (Apple) and **FSR 1.0** (AMD), per instance, and changeable while it runs (View > Upscaling). They enlarge the
  picture when the window is larger than the instance's screen; they do nothing otherwise, and the overlay says so. A new **900p**
  resolution sits between 720p and 1080p.
- **Performance overlay** (⌥⌘F): compact (frame rate and frame time) or full (frame-time graph, 1% and 0.1% lows, stutters, frames the
  renderer made but the window never showed, GPU, CPU and memory on the Mac, and the Android's CPU and memory).
- **The camera works like a phone's.** Android now sees a camera with a phone's orientation, and Kiln turns the picture with Android's screen, so it
  shows upright in portrait and in landscape apps, and it has a phone's 12-megapixel 4:3 sensor (4000×3000): photos in 16:9, 3:2 or 1:1 are cut from it, as a phone's camera does. You can also **choose the picture** Android's camera shows when the webcam is not used
  (instance settings > **General** > Camera > **Still image**, also while Android runs): the whole picture is kept at the camera's own shape, over a blurred copy of itself.
- **Games start faster the first time.** On our test Mac with Genshin Impact, the shader step on a Vulkan profile went from about 15 minutes
  to under 2, and the game no longer seems frozen at the end of it; on an OpenGL ES profile that step went from minutes to seconds.
  Other games were not measured.
- **Full screen keeps the toolbar out of sight, not gone:** move the pointer to the top edge and it comes down.
- **Mirror input** (⌥⌘M): what you do in one instance's window is sent to the other running instances too.
- **VSync** is the new name of "Sync to display", and it is on by default (turn it off per instance if you prefer less delay). 180 Hz is marked experimental.
- **Kiln closes by itself** when it has no window and no instance is running; with an instance running it stays in the Dock as before.
- **Instance folders are private to your user.**
- **Download a GSI from the app.** The **+** menu has **New Instance with a Downloaded GSI**: Android 17 or Android 16 (AOSP, from
  Google). Kiln downloads it, checks its size and checksum, and installs it in a new instance. The Android disk is bigger now (an
  8 GB `super` partition), so a large GSI fits. A GSI from a phone maker (Samsung, Xiaomi) may not boot: it needs parts of the
  maker's own system that Kiln does not have.
- **A GSI presents the chosen phone.** Its model, brand, manufacturer, device name and build fingerprint are the ones of the instance's phone
  (a new GSI instance restarts once on its first start to apply them), and its default network is the Wi-Fi, not a wired connection.
- **Scrolling follows the device.** Two fingers on a trackpad scroll the way macOS's setting says (natural scrolling or not), and a mouse
  wheel scrolls the physical way, whichever macOS setting is on. **Invert scroll direction** (Settings, General) turns either around.
- **An HTTP proxy for Android** (Settings, Network): a host and a port, applied when the instance starts. Apps that use Android's system
  proxy go through it, such as browsers; apps that open their own connections, such as most games and VPNs, ignore it. `kilnctl set <instance> proxy host:port`, or `off`.
- **A new icon,** in Apple's Liquid Glass style. Each running instance's Dock icon has a small glowing cube in a colour of its own, chosen in
  Settings, General (**Dock icon colour**) or with `kilnctl set <instance> icon-color <colour>`; by default the colour comes from the instance's name.
- **A tidier launcher:** wider, aligned settings and a roomier instance list.
- **Holding the mouse is steadier.** The key that frees the pointer no longer works the wrong way round after Kiln loses the focus, and
  a mapping that holds the mouse brings the pointer into the window first, instead of leaving it where it was.
- **A key already used in a mapping offers a modifier.** Pressing Q for a second control suggests ⇧Q (or ⌃Q, ⌥Q) instead of refusing.
- **A leaner Android image:** the wallpaper picker, Device Diagnostics, Storage Manager and Lineage's backgrounds are gone (about 90 MB).
- This version has a new Android: use **Update Android** on your instances.

## What's new in 0.2.5

- **A screen lock (PIN, pattern or password) works, and keeps working after a restart.** Before, Android accepted the lock but could
  not check it afterwards, so the lock screen, Settings and anything asking for it failed. An instance that already has a lock set
  that way works again once it is opened in this version.
- **The Mac folders mount with a screen lock.** With a lock set, the Android folders on the Mac (Download, Documents, DCIM, Movies,
  Music) failed to mount at the next start and the launcher's listing was refused; they now mount as soon as you unlock.
- **The phone no longer says it is a PC.** The Android image stops declaring the desktop class it inherited from the virtual device.
- **The Android reports OpenGL ES 3.2 and the Android Extension Pack**, as a phone of this class does. The graphics engine itself is
  unchanged (see Known limitations).
- **A notice about Google apps** (**Google Apps** in the instance's toolbar): Kiln does not include them; it explains how to add a
  package of your choice with Install Zip, and links to the authors' pages.
- This version has a new Android: use **Update Android** on your instances.

## What's new in 0.2.4

- **A PIN or password can be set.** Before, Android accepted a screen lock but could not check it afterwards, so the lock
  screen, Settings and anything asking for your PIN failed. Instances that already have a PIN that could not be checked
  work again with this version once they are opened in it (no new Android needed).
- **A virtual fingerprint sensor.** Device > **Touch Fingerprint Sensor** (⌘⇧F) in the player touches the sensor: apps
  that ask for a fingerprint get one, and Settings can enroll it (set a PIN first). Any touch matches an enrolled
  finger, and apps that tie a key to the fingerprint (a biometric prompt with a crypto object) still fail.
- **The phone's build fingerprint can be chosen.** The identity screen of an instance has a **Build fingerprint**
  field (`brand/product/device:release/id/incremental:type/tags`, up to 91 characters), for when the one Kiln makes does
  not suit an app. Empty keeps the generated one.
- **Sync to display** (instance settings, off by default): the player shows each frame on the screen's refresh. No
  tearing, up to one frame more of delay. It evens out the frame times most on 144 Hz and faster screens.
- **A steadier picture on large screens.** On a 1440 x 2560 instance the player could show 45 to 50 frames a second while
  Android drew more; it now keeps up with the screen. In our tests with 144 and 180 Hz screens it kept up with them too.
- **The renderer frees what a closed app left behind** (its graphics contexts and surfaces) instead of keeping it until
  the instance stops.
- This version has a new Android: use **Update Android** on your instances.

## What's new in 0.2.3

- **Key mapping:** a second joystick, several schemes per game (F1 to F9 or ⌘1 to ⌘9), a walk/run key, controllers
  mapped to touches, the side mouse buttons as the gyroscope key, ⌘0 to turn the mapping on and off, and an editor that
  makes the key you are setting blink on the screen, so you do not have to guess the order of a joystick's four keys.
  **Clear All** no longer closes the editor when a control is selected.
- **Updates, if you want them:** Kiln can look for a new version and install it. It asks once. A version with the same
  Android downloads only the app.
- **Safer graphics and memory:** an app inside Android can no longer make the renderer write outside the buffer it
  sized for 20 OpenGL ES calls (shader logs, program binaries, uniform block names and similar), and graphics memory an
  app has freed can no longer be read through a mapping it kept. A file dropped on the window whose name has a line
  break can no longer be read by Android as a second command. These were found in a code review, and nothing indicates
  they were used.
- **TikTok lives** no longer show a solid green picture.
- This version has a new Android: use **Update Android** on your instances.

## What's new in 0.2.2

- **Screenshots no longer leak memory:** each screenshot taken inside Android (`screencap`, for example from an
  automation tool through adb) left its image in the renderer, which could grow by several GB an hour. Graphics held
  by an app that is closed by force or crashes are now freed too.
- **The SIM's page in Settings opens:** Network & internet > SIMs no longer closes Settings.
- This version has a new Android: use **Update Android** on your instances.

## What's new in 0.2.1

- **Memory leak fixed:** the renderer kept every app window's graphics after the window closed, so a long session could
  grow to tens of GB and fill the Mac's swap. They are now freed.

## What's new in 0.2.0

- **More key mapping controls:** repeated tap, MOBA skill, zoom and scroll, and key hints over the game.
- **Android's folders on your Mac:** Download, Documents, Movies, DCIM and Music live inside the instance on your Mac.
  What an instance already has in them moves there at its first start with this version.
- **Drag and drop:** apps dropped on the window are installed, other files go to Download.
- **Root with KernelSU or Magisk,** per instance.
- **SMS and SIM:** receive SMS, and change the SIM's operator, phone number and IMEI.
- **Disk space:** what Android deletes is returned to your Mac.
- Restarting Android from inside it (Settings, or an app) no longer ends in the recovery.
- This version has a new Android: use **Update Android** on your instances.

## Known limitations

- Keep backups of anything important inside an instance.
- Install Zip on an instance made from a GSI first makes the GSI's system ready (it grows the partition and separates the blocks the image shares), which takes a minute more the first time. It was tested with NikGapps on Android 17; that the Google apps then run and sign in was not.
- Kiln has only been tested in full on macOS 27. It starts on macOS 14 and later, but complete sessions on macOS 14 to
  26 have not been tested. Reports are welcome.
- M1 and M2 Macs have not been tested. If you have one, please tell us whether Kiln works.
- Kiln is not notarized, so macOS asks for confirmation the first time it opens.
- Apps that require Play Integrity or device certification do not run, and some apps can detect that they are in an
  emulator. Signing in to a Google account has not been fully tested.
- Android 12L and Android TV are previews. On Android TV, remote-control input and audio are not tested, and neither is **Update Android** on a TV instance.
- **Update Android** on a 12L instance made before 0.3.3 is not tested. If Kiln says it cannot be updated in place, the instance keeps working as it was.
- Calls and sending SMS are not supported; SMS can be received. Bluetooth is virtual and cannot pair with real devices.
- A file put in the Mac's DCIM, Movies or Music while Android runs shows in galleries after the next start; file
  managers see it at once.
- Some apps and games refuse to run with root, and the ways of hiding it (Magisk's DenyList, KernelSU's unmount) are not tested by Kiln.
- The camera sends 12 MP frames at 15 frames per second, so the preview is not as smooth as a phone's. A still image or a webcam is scaled up to the sensor's size: the real detail is the picture's own. Aperture, the camera app in the image, keeps its preview at 4:3 whatever its 4:3 / 16:9 button says; the photos it saves do follow the button (4000×3000 or 4000×2250).
- The webcam's picture is cropped to the screen's shape, as on a phone: in a portrait app a landscape webcam shows a narrower, taller part of the picture. A tablet instance gets a portrait-shaped preview, upright.
- Upscaling is spatial only (MetalFX and FSR 1.0): upscalers that need a game's depth and motion data (DLSS, FSR 2 and later, XeSS) are
  not possible, because Kiln only receives the finished picture.
- In the performance overlay, the memory shown for QEMU is the figure macOS reports for the process, which can be several GB higher than
  what it holds in memory (it is about the size of the Android's RAM above it). The Android's own figures are accurate.
- Hardware-backed key storage is available only in instances created with 0.0.9.2 or later.
- Some games may show graphics glitches. Please report the game, its graphics profile and a screenshot.
- The Android reports OpenGL ES 3.2 and the Android Extension Pack, but Kiln's graphics engine is OpenGL ES 3.1 and has no geometry
  shaders: an app that really needs a 3.2 context or those shaders in OpenGL will not work. Vulkan is not affected.
- OpenGL ES games can drop below 60 fps in their heaviest scenes, and Genshin Impact's menu can be slow on an OpenGL ES
  profile. Vulkan profiles, such as Adreno 740, are usually smoother. The Metal backend is another way to run OpenGL ES games: try it
  if one runs badly. It has no geometry shaders, and the first time a game compiles its shaders it takes longer than on Vulkan.
- Genshin Impact on an OpenGL ES profile may close after a long session. Vulkan profiles are not affected.
- A GSI's adb cannot be used. Use **Shell** in the launcher instead.
- The storage size is set once, before the instance's first start.
- `adb root` is not available. `adb shell` works without setting up a key.
- On the first boot, Android may briefly show a "Limited connection" notice while the network starts.
- Video apps that require Widevine DRM cannot play protected content.

## Reporting a problem

Click **Error Report** in the launcher. It saves a zip file with the instance's settings and logs to your Downloads
folder; nothing is sent automatically. Open an [issue on GitHub](https://github.com/NKS1608/kiln-android-emulator/issues)
and attach the file, with a description of what you did and what you expected.

## Supporting Kiln

Kiln is free, and donations fund its development. They go first to more Macs for testing, then to an Apple Developer
account so Kiln can be notarized, and then to support for more Android versions. Donating is optional and does not
unlock any features.

> **[Support Kiln on Ko-fi](https://ko-fi.com/nks1608)**. You can also find **Support Kiln…** in the app's Kiln menu.

## Licensing

Kiln (the launcher, the player and `kilnctl`) is proprietary software. It includes open-source components under their
own licenses:

- QEMU and Kiln's virtual devices, under GPL-2.0-or-later, and the Linux kernel modules of the Android image. Their
  source code is in the [`source/`](source/) folder of this repository, with build instructions in `BUILDING.txt`, and
  is also available on request under the written offer in `OFFER.txt`.
- Components under permissive licenses, listed in `THIRD-PARTY-NOTICES.txt`.

`LICENSE.txt` describes how each part is licensed.

Android and Google Play are trademarks of Google LLC. The Android robot is reproduced or modified from work created and
shared by Google and used according to terms described in the Creative Commons 3.0 Attribution License. Kiln is not
affiliated with or endorsed by Google, the LineageOS project, the android-lineage-qemu project, MindTheGapps, NikGApps,
any mobile operator or any device maker named here.

## Release files

| File | Contents |
| --- | --- |
| `Kiln-0.3.4.dmg` | The app, including the Android 16 image |
| `Kiln-KernelSU-v3.3.2-2b7eda54.Image` | The kernel with KernelSU built in, on the [kernelsu release](https://github.com/NKS1608/kiln-android-emulator/releases/tag/kernelsu); Kiln downloads it when root with KernelSU is turned on |
| `Kiln-Android-12L-1798232689.zip` | The Android 12L image Kiln downloads on demand (listed in `update.json`) |
| `Kiln-Android-TV-1798239889.zip` | The Android TV image Kiln downloads on demand (listed in `update.json`) |
| `Kiln-0.3.4-app.zip`, `update.json`, `update.json.sig` | What Kiln's own update check reads: the app without the Android image, and a signed description of the release |
| `SHA256SUMS.txt` | Checksums of the disk image and the app zip |
| `LICENSE.txt`, `THIRD-PARTY-NOTICES.txt`, `OFFER.txt` | Licensing |
| `source/` (in this repository) | Source code of the open-source components |
