class SendAlertJob < ApplicationJob
  queue_as :default

  def perform(user_id, article_id, keyword_ids)
    user = User.find(user_id)
    article = Article.find(article_id)
    keywords = Keyword.where(id: keyword_ids)

    AlertSender.notify_user(user, article, keywords)

    Rails.logger.info("[SendAlertJob] Sent alerts for article '#{article.title}' to #{user.email_address}")
  end
end
