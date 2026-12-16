# Changes in this fork

Based on VLC Scheduler 0.3.2 by Eugene / Dae (EugeneDae/VLC-Scheduler, master 538ce08), MIT license.

## New
- start_offset (seconds): global setting, and optional per-source override.
  After VLC opens a video, VLC Scheduler waits until it is playing, sends VLC's
  "seek" command, and checks the jump took (retries up to 3 times).
- Play-time math accounts for the offset: item_play_duration 0 = play from the
  offset to the end; a positive value is capped to the time left in the video.
- Seeks again every time a video comes up, including a folder with one video
  that VLC loops on its own.

## Fixes
- media_extensions / playlist_extensions given as YAML lists (or empty) no longer
  crash; extensions are matched case-insensitively (.MP4 works).
- Runs on current Python (3.10-3.13): updated dependencies, event-loop setup,
  regex warnings.

Files touched: src/defaults.py, src/config.py, src/playlist.py, src/vlc.py,
src/vlcscheduler.py, src/utils.py, src/version.py, README.md, docs/example.yaml, requirements.pip.
New: BUILD-WINDOWS.bat, docs/example-start-offset.yaml, CHANGES-FORK.md.
