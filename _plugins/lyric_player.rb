# frozen_string_literal: true

# {% lyric_player src="/audio/song.mp3" image="/img/pic.jpg" title="Optional" caption="Optional" %}
# [0:05] First line
# [0:12] Second line
# {% endlyric_player %}
#
# With an image: renders _includes/lyric-player.html (image background; the body, if any, is shown line by line).
# Without an image: renders the simple _includes/audio.html player and ignores the body.
module Jekyll
  class LyricPlayerBlock < Liquid::Block
    ATTR = /(\w+)\s*=\s*(?:"([^"]*)"|'([^']*)'|(\S+))/.freeze

    def initialize(tag_name, markup, tokens)
      super
      @markup = markup
    end

    # Liquid drops the output of blocks whose body is only whitespace; this tag is valid with no body.
    def blank?
      false
    end

    def render(context)
      body = super.to_s
      attrs = {}
      @markup.scan(ATTR) do |key, dq, sq, bare|
        attrs[key] = dq || sq || context[bare]
      end
      attrs['lyrics'] = body.strip
      site = context.registers[:site]
      file = attrs['image'].to_s.strip.empty? ? 'audio.html' : 'lyric-player.html'
      template = Liquid::Template.parse(File.read(File.join(site.source, '_includes', file)))
      template.render!({ 'include' => attrs, 'site' => context['site'] }, registers: { site: site })
    end
  end
end

Liquid::Template.register_tag('lyric_player', Jekyll::LyricPlayerBlock)
