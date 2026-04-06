class FetchFeedsJob < ApplicationJob
  queue_as :default

  def perform
    Rails.logger.info("[FetchFeedsJob] Starting feed fetch...")

    fetch_news_source_feeds
    fetch_keyword_google_news_feeds

    Rails.logger.info("[FetchFeedsJob] Feed fetch completed")
  end

  private

  def fetch_news_source_feeds
    NewsSource.enabled.find_each do |source|
      fetch_and_process_feed(source)
    rescue RssFetcher::FetchError => e
      Rails.logger.error("[FetchFeedsJob] Failed to fetch #{source.name}: #{e.message}")
    end
  end

  def fetch_keyword_google_news_feeds
    Keyword.enabled.find_each do |keyword|
      url = keyword.google_news_url
      google_news_source = find_or_create_google_news_source(keyword)

      fetch_and_process_feed(google_news_source, url)
    rescue RssFetcher::FetchError => e
      Rails.logger.error("[FetchFeedsJob] Failed to fetch Google News for '#{keyword.name}': #{e.message}")
    end
  end

  def find_or_create_google_news_source(keyword)
    NewsSource.find_or_create_by!(
      user: keyword.user,
      name: "Google News: #{keyword.name}",
      source_type: :google_news
    ) do |source|
      source.url = keyword.google_news_url
    end
  end

  def fetch_and_process_feed(source, url = nil)
    url ||= source.url
    items = RssFetcher.fetch(url)

    items.each do |item|
      next if item[:url].blank?
      next if Article.exists?(url: item[:url])

      ProcessArticleJob.perform_later(
        source.id,
        item[:title],
        item[:url],
        item[:content],
        item[:published_at]&.iso8601
      )
    end
  end
end
