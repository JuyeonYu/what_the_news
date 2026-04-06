class NewsSourcesController < ApplicationController
  before_action :set_news_source, only: %i[edit update destroy toggle]

  def index
    @system_sources = NewsSource.system_provided.order(:name)
    @user_sources = current_user.news_sources.order(created_at: :desc)
  end

  def new
    @news_source = current_user.news_sources.build
  end

  def create
    @news_source = current_user.news_sources.build(news_source_params)

    if @news_source.save
      redirect_to news_sources_path, notice: "뉴스 소스가 추가되었습니다."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @news_source.update(news_source_params)
      redirect_to news_sources_path, notice: "뉴스 소스가 수정되었습니다."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @news_source.destroy
    redirect_to news_sources_path, notice: "뉴스 소스가 삭제되었습니다."
  end

  def toggle
    @news_source.update(enabled: !@news_source.enabled)
    redirect_to news_sources_path, notice: "뉴스 소스 상태가 변경되었습니다."
  end

  private

  def set_news_source
    @news_source = current_user.news_sources.find(params[:id])
  end

  def news_source_params
    params.require(:news_source).permit(:name, :url, :source_type, :enabled)
  end
end
