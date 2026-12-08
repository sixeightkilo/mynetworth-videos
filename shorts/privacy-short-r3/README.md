# MyNetWorth privacy short

The current export is `mynetworth-privacy-short-r3.mp4`. It runs 451 frames at 24 fps (18.79 seconds) in 1080 × 1920. After the Kling dialogue, the real demo dashboard and SIP transaction view each hold for two seconds. The SIP view fades through white into the branded end card with mynetworth.in. Revision 3 adds the existing theme beneath the dialogue, raises it for the app views, and fades it out on the end card.

## Rebuild

Run from the repository root with FFmpeg, libx264 and DejaVu Sans installed. Choose fresh output names to preserve the checked-in exports.

The first two revisions share the Kling source, dashboard screenshot and checked-in SIP still. The SIP still comes from 4.75 seconds into `public/app-recordings/sip.mp4`. For revision 1, use the same command below with `shorts/privacy-short-r1/privacy.ffgraph` and omit the logo input.

```sh
ffmpeg -v error -filter_complex_threads 2 \
  -i shorts/kling_20261208_VIDEO_A_realisti_4708_0.mp4 \
  -loop 1 -framerate 24 -i public/screenshots/dashboard-opening.png \
  -loop 1 -framerate 24 -i shorts/privacy-short-r1/sip-still.png \
  -i public/branding/logo.png \
  -filter_complex_script shorts/privacy-short-r2/privacy.ffgraph \
  -map '[v]' -map '[a]' -c:v libx264 -threads 4 -crf 17 -preset fast \
  -c:a aac -b:a 192k -movflags +faststart -n shorts/privacy-short-r2/rebuild.mp4

ffmpeg -v error -i shorts/privacy-short-r2/rebuild.mp4 \
  -i production/v2/audio/mynetworth-theme.wav \
  -filter_complex_script shorts/privacy-short-r3/music.ffgraph \
  -map 0:v:0 -map '[a]' -c:v copy -c:a aac -b:a 192k \
  -movflags +faststart -n shorts/privacy-short-r3/rebuild.mp4
```
