class DashboardController < ApplicationController
  def show
    @recent_articles = current_user_articles.recent.limit(10)
    @keywords_count = current_user.keywords.count
    @matched_articles_count = current_user_articles.count
    @news_sources_count = NewsSource.system_provided.count + current_user.news_sources.count
  end

  private

  def current_user_articles
    Article.joins(:keywords).where(keywords: { user_id: current_user.id }).distinct
  end
end
