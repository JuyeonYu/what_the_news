require "rss"
require "net/http"

class RssFetcher
  class FetchError < StandardError; end

  TIMEOUT = 30
  USER_AGENT = "ae_staff RSS Reader/1.0".freeze

  def initialize(url)
    @url = url
  end

  def fetch
    response = fetch_url(@url)
    parse_feed(response.body)
  rescue StandardError => e
    Rails.logger.error("[RssFetcher] Failed to fetch #{@url}: #{e.message}")
    raise FetchError, "Failed to fetch RSS feed: #{e.message}"
  end

  def self.fetch(url)
    new(url).fetch
  end

  private

  def fetch_url(url)
    uri = URI.parse(url)

    http = Net::HTTP.new(uri.host, uri.port)
    http.use_ssl = (uri.scheme == "https")
    http.open_timeout = TIMEOUT
    http.read_timeout = TIMEOUT

    request = Net::HTTP::Get.new(uri.request_uri)
    request["User-Agent"] = USER_AGENT

    response = http.request(request)

    case response
    when Net::HTTPSuccess
      response
    when Net::HTTPRedirection
      fetch_url(response["location"])
    else
      raise FetchError, "HTTP #{response.code}: #{response.message}"
    end
  end

  def parse_feed(content)
    feed = RSS::Parser.parse(content, false)
    raise FetchError, "Invalid RSS feed" if feed.nil?

    feed.items.map do |item|
      {
        title: extract_title(item),
        url: extract_url(item),
        content: extract_content(item),
        published_at: extract_published_at(item)
      }
    end
  end

  def extract_title(item)
    item.title&.to_s&.strip
  end

  def extract_url(item)
    if item.respond_to?(:link) && item.link.is_a?(String)
      item.link
    elsif item.respond_to?(:link) && item.link.respond_to?(:href)
      item.link.href
    elsif item.respond_to?(:links) && item.links.any?
      item.links.first.href
    else
      nil
    end
  end

  def extract_content(item)
    content = if item.respond_to?(:content_encoded) && item.content_encoded
                item.content_encoded
              elsif item.respond_to?(:description)
                item.description
              elsif item.respond_to?(:summary)
                item.summary&.content
              end

    ActionController::Base.helpers.strip_tags(content.to_s).strip
  end

  def extract_published_at(item)
    if item.respond_to?(:pubDate) && item.pubDate
      item.pubDate
    elsif item.respond_to?(:published) && item.published
      item.published.content
    elsif item.respond_to?(:updated) && item.updated
      item.updated.content
    else
      Time.current
    end
  end
end
