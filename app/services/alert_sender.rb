require "net/http"
require "json"

class AlertSender
  class SendError < StandardError; end

  def initialize(alert, article, keywords)
    @alert = alert
    @article = article
    @keywords = keywords
  end

  def send!
    case @alert.alert_type
    when "email"
      send_email
    when "webhook"
      send_webhook
    else
      raise SendError, "Unknown alert type: #{@alert.alert_type}"
    end
  end

  def self.send!(alert, article, keywords)
    new(alert, article, keywords).send!
  end

  def self.notify_user(user, article, keywords)
    user.alerts.enabled.find_each do |alert|
      send!(alert, article, keywords)
    rescue SendError => e
      Rails.logger.error("[AlertSender] Failed to send alert #{alert.id}: #{e.message}")
    end
  end

  private

  def send_email
    AlertMailer.keyword_match(
      user: @alert.user,
      article: @article,
      keywords: @keywords
    ).deliver_later
  end

  def send_webhook
    uri = URI.parse(@alert.endpoint)
    http = Net::HTTP.new(uri.host, uri.port)
    http.use_ssl = (uri.scheme == "https")
    http.open_timeout = 10
    http.read_timeout = 10

    request = Net::HTTP::Post.new(uri.request_uri)
    request["Content-Type"] = "application/json"
    request.body = webhook_payload.to_json

    response = http.request(request)

    unless response.is_a?(Net::HTTPSuccess)
      raise SendError, "Webhook failed with status #{response.code}"
    end

    true
  end

  def webhook_payload
    {
      event: "keyword_match",
      timestamp: Time.current.iso8601,
      article: {
        title: @article.title,
        url: @article.url,
        published_at: @article.published_at&.iso8601,
        source: @article.news_source.name
      },
      keywords: @keywords.map(&:name)
    }
  end
end
