class ArticlesController < ApplicationController
  def index
    @articles = current_user_articles.includes(:news_source, :keywords).recent

    @keyword_filter = params[:keyword_id]
    if @keyword_filter.present?
      @articles = @articles.joins(:keywords).where(keywords: { id: @keyword_filter })
      @filtered_keyword = current_user.keywords.find_by(id: @keyword_filter)
    end

    @articles = @articles.limit(50)
    @keywords = current_user.keywords.order(:name)
  end

  def show
    @article = current_user_articles.find(params[:id])
    @matched_keywords = @article.keywords.where(user_id: current_user.id)
  end

  private

  def current_user_articles
    Article.joins(:keywords).where(keywords: { user_id: current_user.id }).distinct
  end
end
