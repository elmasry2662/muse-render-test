# Muse Render Test

Proyek kecil untuk menguji render video berbasis kode dengan FFmpeg di GitHub Actions.

Video uji dibuat sepenuhnya dari pola sintetis FFmpeg. Repositori ini tidak memuat aset merek, foto pribadi, musik berlisensi, token, atau rahasia apa pun.

## Menjalankan di GitHub

1. Buka tab **Actions**.
2. Pilih workflow **Render test**.
3. Klik **Run workflow**.
4. Atur durasi bila perlu, lalu jalankan.
5. Setelah selesai, unduh MP4 dari bagian **Artifacts**.

## Menjalankan lokal

```bash
DURATION_SECONDS=5 WIDTH=720 HEIGHT=1280 FPS=30 OUTPUT=out/local-test.mp4 bash scripts/render.sh
```

Nilai bawaan render adalah video vertikal 1080×1920, 30 fps, selama 60 detik.
