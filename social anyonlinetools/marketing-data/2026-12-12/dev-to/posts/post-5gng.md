Modern browsers expose low-level graphics, audio synthesis, and display APIs powerful enough to replace single-purpose native apps—without requiring permissions, installs, or server uploads.

Below are three Web API engineering patterns we implemented in **[AnyOnlineTools](https://anyonlinetools.com/)**, along with real hardware and browser constraints to watch out for.

---

## 1. Opaque Screenshot Redaction & Automatic EXIF/GPS Stripping (`HTML5 Canvas`)

Users frequently blur or draw over emails, tokens, and shipping addresses using translucent phone markup tools—leaving recoverable data underneath—or upload screenshots directly to unknown web servers that retain original EXIF/GPS metadata.

In **[Blur Text & Screenshot Redactor](https://anyonlinetools.com/blur-text/)**, screenshots enter via `Ctrl+V` clipboard paste, file upload, or desktop `navigator.mediaDevices.getDisplayMedia()`, and are painted onto an HTML5 `<canvas>`:

- **Destructive pixel masking:** Solid black censor rectangles, Gaussian blur regions, and 8-bit pixelation overwrite the underlying canvas bitmap before export—nothing remains recoverable underneath.
- **Zero metadata leakage:** Exporting the final image via `canvas.toBlob(..., 'image/png')` writes a clean pixel buffer, automatically stripping original camera EXIF and GPS tags without any server-side parser.

```ts
export async function exportCleanRedactedPng(canvas: HTMLCanvasElement): Promise<Blob> {
  return new Promise((resolve, reject) => {
    canvas.toBlob((blob) => {
      if (!blob) return reject(new Error('Canvas export failed'));
      resolve(blob);
    }, 'image/png');
  });
}
```

---

## 2. Pure Web Audio API Synthesis for Speaker Cleaning (`AudioContext`)

Playing compressed audio streams or social videos to eject water from phone speakers introduces codec attenuation and volume normalization. Using the **Web Audio API**, **[Speaker Cleaner](https://anyonlinetools.com/speaker-cleaner/)** synthesizes uncompressed `0 LUFS` tones directly on the device:

- `OscillatorNode` drives targeted sweeps (including a **165 Hz** water-ejection resonance with 155–175 Hz micro-cavitation pulsing, 150–1,200 Hz dust agitation, and 20–250 Hz sub-bass rattle sweeps).
- `BiquadFilterNode` shapes routing presets (e.g., high-pass shaping for top earpieces), while `AnalyserNode` renders a live canvas waveform.
- Stereo `StereoPannerNode` powers Left / Center / Right channel and polarity diagnostics.

```ts
export function startToneSweep(freqHz = 165, durationSec = 30) {
  const ctx = new AudioContext();
  const osc = ctx.createOscillator();
  const gain = ctx.createGain();

  osc.type = 'sine';
  osc.frequency.setValueAtTime(freqHz, ctx.currentTime);
  gain.gain.setValueAtTime(1.0, ctx.currentTime);

  osc.connect(gain).connect(ctx.destination);
  osc.start();
  osc.stop(ctx.currentTime + durationSec);
  return { ctx, osc };
}
```

**Hardware boundary to document honestly:** Acoustic resonance helps dislodge water droplets and surface lint when Bluetooth is disconnected and media volume is set to 100%, but it cannot repair physically blown or torn speaker coils.

---

## 3. Fullscreen Display & Screen Wake Lock Diagnostics

Checking an OLED monitor, laptop, or smartphone for backlight bleed, 5% gray banding, or dead/stuck sub-pixels requires uninterrupted fullscreen color swatches.

In **[Dead Pixel & Black Screen Test](https://anyonlinetools.com/dead-pixel-test/)**, we combine:
- **`Element.requestFullscreen()`** across 16 diagnostic swatches (`#000000` Pure Black, `#0D0D0D` 5% OLED Gray, Pure R/G/B/Y/C/M, Checkerboard, Gradient) with a 2-second auto-hiding cursor.
- **`navigator.wakeLock.request('screen')`** so mobile and laptop screens do not dim or lock mid-inspection.
- **Safe hardware telemetry:** Reporting physical screen resolution, viewport, `devicePixelRatio`, and color depth—while deliberately avoiding unverified refresh-rate guesses—plus a photosensitive epilepsy safety confirmation before launching the draggable RGB stuck-pixel flasher.

---

All three tools run 100% client-side with zero tracking or uploads at **[anyonlinetools.com](https://anyonlinetools.com/)**. Have you built any hardware diagnostics or privacy utilities using native Web APIs?