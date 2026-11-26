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
