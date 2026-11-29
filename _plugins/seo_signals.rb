# frozen_string_literal: true

require "open3"
require "time"

module Zaryob
  # Search-engine signals shared by the page head and sitemap.xml:
  #
  # * last_modified_at — posts keep their front matter (or the post date);
  #   listing pages take the newest post they list; other pages take their
  #   last git commit. Git dates are skipped in a shallow clone, where every
  #   file would report the same commit.
  # * seo_noindex — 404 pages and category pages with no post in their
  #   language. They stay reachable (and keep their language links) but are
  #   kept out of the index and the sitemap.
  class SeoSignals < Jekyll::Generator
    safe true
    priority :lowest

    LISTING_URLS = {
      "/" => "tr", "/posts/" => "tr", "/arsiv/" => "tr",
      "/en/" => "en", "/en/posts/" => "en", "/en/archive/" => "en"
    }.freeze

    def generate(site)
      git_dates = commit_dates(site.source)
      newest = newest_post_by_language(site)

      site.pages.each do |page|
        if page.url.end_with?("404.html")
          page.data["seo_noindex"] = true
          next
        end
        next if page.data.key?("last_modified_at")

        if page.data["layout"] == "blog"
          posts = category_posts(site, page)
          if posts.empty?
            page.data["seo_noindex"] = true
          else
            page.data["last_modified_at"] = posts.map { |post| modified(post) }.max
          end
        elsif (language = LISTING_URLS[page.url])
          page.data["last_modified_at"] = newest[language] if newest[language]
        elsif (date = git_dates[page.relative_path.delete_prefix("/")])
          page.data["last_modified_at"] = date
        end
      end
    end

    private

    def modified(post)
      value = post.data["last_modified_at"] || post.date
      value.is_a?(String) ? Time.parse(value) : value.to_time
    end

    def english?(document)
      document.data["lang"].to_s.start_with?("en")
    end

    def newest_post_by_language(site)
      site.posts.docs.group_by { |post| english?(post) ? "en" : "tr" }
          .transform_values { |posts| posts.map { |post| modified(post) }.max }
    end

    # Mirrors _layouts/blog.html: the category comes from front matter or the
    # permalink's last segment, and only posts in the page's language count.
    def category_posts(site, page)
      category = page.data["category"] || page.data["permalink"].to_s.split("/").last
      posts = site.categories[category] || []
      english?(page) ? posts.select { |post| english?(post) } : posts.reject { |post| english?(post) }
    end

    def commit_dates(source)
      shallow, status = Open3.capture2("git", "-C", source, "rev-parse", "--is-shallow-repository")
      return {} unless status.success?
      if shallow.strip == "true"
        Jekyll.logger.warn "SeoSignals:", "shallow clone, page lastmod dates skipped (use fetch-depth: 0)"
        return {}
      end

      log, status = Open3.capture2("git", "-C", source, "log", "--format=%x00%cI", "--name-only", "--no-renames", "--", ".")
      return {} unless status.success?

      dates = {}
      current = nil
      log.each_line do |line|
        line = line.chomp
        if line.start_with?("\0")
          current = Time.iso8601(line.delete_prefix("\0"))
        elsif !line.empty? && current
          dates[line] ||= current
        end
      end
      dates
    rescue Errno::ENOENT
      {}
    end
  end
end
