mdasif blog

Run `npm run build` to compile the LESS files and minify the JavaScript/CSS, adding banners to keep the Apache 2.0 license intact. `npm run build:css` and `npm run build:js` run each half individually.

You can run `jekyll serve --watch` alongside `npm run build` when working on the LESS/JavaScript, then re-run the build and refresh.


## Videos

Put compressed MP4s in `video/` and embed with:

```
{% raw %}{% include video.html src="/video/clip.mp4" poster="/img/clip.jpg" caption="Optional" %}{% endraw %}
```

`src` may also be a full URL (e.g. R2/B2). Keep files well under GitHub's 100 MB limit; compress first:

```
ffmpeg -i in.mov -vf scale=-2:720 -c:v libx264 -crf 28 -preset slow -c:a aac -b:a 96k -movflags +faststart video/out.mp4
```

## Audio

Put MP3s in `audio/` and embed with:

```
{% raw %}{% include audio.html src="/audio/clip.mp3" caption="Optional" %}{% endraw %}
```

`src` may also be a full URL. Optional: `loop=true`, `type="audio/mp4"` for `.m4a`. To shrink a large file:

```
ffmpeg -i in.wav -c:a libmp3lame -b:a 128k audio/out.mp3
```

### Lyric player (audio over an image, with text)

```
{% raw %}{% lyric_player src="/audio/song.mp3" image="/img/love.jpg" title="Optional" caption="Optional" %}
[0:05] First line
second row of the first line
[0:12] Second line
[0:20]
[0:22] Line after a pause
{% endlyric_player %}{% endraw %}
```

- `[m:ss]` stamps set when a line appears; a stamp with no text clears the screen. An unstamped line under a stamped one is a second row.
- With **no** stamps at all, the lines are spread evenly over the track (blank lines skipped).
- **Image + body:** image background, text line by line. **Image only:** image background, no text. **No image:** a simple audio player, and the body is ignored.
- Defined in `_plugins/lyric_player.rb`; the player markup, CSS and JS are in `_includes/lyric-player.html`. Plugins work because the site builds via GitHub Actions (`.github/workflows/deploy.yml`).

## Post actions (share, reply, like)

Under each post (`_includes/post-actions.html`):

- **Share**: always on. Native share sheet on phones, copy-link fallback elsewhere. Off per post with `share: false`.
- **Reply on WhatsApp**: set `whatsapp_username` (preferred, keeps your number private; don't set a username key in WhatsApp) or `whatsapp_number` in `_config.yml`. Empty hides it. Off per post with `reply: false`.
- **Like heart**: hidden while `likes_api` is empty. `_config.preview.yml` sets `likes_api: "demo"` for a local preview with fake counts: `bundle exec jekyll serve --config _config.yml,_config.preview.yml`. The real counting backend (`worker/`) is not finished.
