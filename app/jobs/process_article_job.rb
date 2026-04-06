class ProcessArticleJob < ApplicationJob
  queue_as :default

  def perform(news_source_id, title, url, content, published_at)
    return if Article.exists?(url: url)

    news_source = NewsSource.find(news_source_id)

    article = Article.create!(
      news_source: news_source,
      title: title,
      url: url,
      content: content,
      published_at: published_at.present? ? Time.parse(published_at) : Time.current
    )

    Rails.logger.info("[ProcessArticleJob] Created article: #{article.title}")

    matched_keywords = KeywordMatcher.match_and_link!(article)

    if matched_keywords.any?
      Rails.logger.info("[ProcessArticleJob] Matched keywords: #{matched_keywords.map(&:name).join(', ')}")

      users_to_notify = matched_keywords.map(&:user).uniq

      users_to_notify.each do |user|
        user_keywords = matched_keywords.select { |k| k.user_id == user.id }
        SendAlertJob.perform_later(user.id, article.id, user_keywords.map(&:id))
      end
    end
  rescue ActiveRecord::RecordNotUnique
    Rails.logger.info("[ProcessArticleJob] Article already exists: #{url}")
  end
end
