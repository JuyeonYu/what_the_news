class KeywordsController < ApplicationController
  before_action :set_keyword, only: %i[edit update destroy toggle]

  def index
    @keywords = current_user.keywords.order(created_at: :desc)
  end

  def new
    @keyword = current_user.keywords.build
  end

  def create
    @keyword = current_user.keywords.build(keyword_params)

    if @keyword.save
      redirect_to keywords_path, notice: "키워드가 등록되었습니다."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @keyword.update(keyword_params)
      redirect_to keywords_path, notice: "키워드가 수정되었습니다."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @keyword.destroy
    redirect_to keywords_path, notice: "키워드가 삭제되었습니다."
  end

  def toggle
    @keyword.update(enabled: !@keyword.enabled)
    redirect_to keywords_path, notice: "키워드 상태가 변경되었습니다."
  end

  private

  def set_keyword
    @keyword = current_user.keywords.find(params[:id])
  end

  def keyword_params
    params.require(:keyword).permit(:name, :enabled)
  end
end
