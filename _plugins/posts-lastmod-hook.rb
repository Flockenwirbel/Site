#!/usr/bin/env ruby
#
# Check for changed posts

Jekyll::Hooks.register :posts, :post_init do |post|

  # Follow renames, but ignore commits that only renamed the file (R100).
  log = `git log --follow --name-status --pretty="format:%x01%ad" --date=iso -- "#{ post.path }"`
  dates = log.split("\x01").reject(&:empty?).filter_map do |entry|
    date, status = entry.lines.map(&:strip).reject(&:empty?)
    date unless status&.start_with?("R100")
  end

  if dates.size > 1
    post.data['last_modified_at'] = dates.first
  end

end
