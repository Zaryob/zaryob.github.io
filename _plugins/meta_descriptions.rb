# frozen_string_literal: true

require "cgi"

module Zaryob
  # Meta descriptions for posts that do not write one.
  #
  # jekyll-seo-tag falls back to the excerpt, which is the whole first block:
  # a 800-character opening paragraph, a lone heading ("ZFS nedir?") or a
  # figure with no text at all, in which case the site description is used
  # and several pages end up sharing it. This takes the opening prose of the
  # post instead, without headings, code or figures, cut at a word boundary.
  #
  # A written `description` is never touched. Generated ones are flagged with
  # `description_generated` so the feed keeps using the full excerpt.
  class MetaDescriptions < Jekyll::Generator
    safe true
    priority :low

    LIMIT = 155
    BLOCKS = %r{<(h[1-6]|pre|figure|table|script|style|blockquote)\b.*?</\1>}mi.freeze

    def generate(site)
      markdown = site.find_converter_instance(Jekyll::Converters::Markdown)
      site.posts.docs.each do |post|
        next unless post.data["description"].to_s.strip.empty?

        text = prose(markdown, post.content)
        next if text.empty?

        post.data["description"] = shorten(text)
        post.data["description_generated"] = true
      end
    end

    private

    def prose(markdown, source)
      source = source.gsub(/\{%.*?%\}/m, " ").gsub(/\{\{.*?\}\}/m, " ")
      html = markdown.convert(source).gsub(BLOCKS, " ")
      # Block boundaries become spaces; inline tags vanish, so "<code>x</code>," stays "x,".
      html = html.gsub(%r{</?(p|div|li|ul|ol|dl|dt|dd|br|hr)\b[^>]*>}i, " ").gsub(/<[^>]+>/, "")
      CGI.unescapeHTML(html).gsub(/\s+/, " ").strip
    end

    def shorten(text)
      return text if text.length <= LIMIT

      cut = text[0, LIMIT]
      cut = cut[0, cut.rindex(" ")] if cut.include?(" ")
      "#{cut.sub(/[\s,;:.\-–—(]+\z/, '')}…"
    end
  end
end
