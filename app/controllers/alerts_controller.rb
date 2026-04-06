class AlertsController < ApplicationController
  before_action :set_alert, only: %i[edit update destroy toggle]

  def index
    @alerts = current_user.alerts.order(created_at: :desc)
  end

  def new
    @alert = current_user.alerts.build
  end

  def create
    @alert = current_user.alerts.build(alert_params)

    if @alert.save
      redirect_to alerts_path, notice: "알림이 설정되었습니다."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @alert.update(alert_params)
      redirect_to alerts_path, notice: "알림이 수정되었습니다."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @alert.destroy
    redirect_to alerts_path, notice: "알림이 삭제되었습니다."
  end

  def toggle
    @alert.update(enabled: !@alert.enabled)
    redirect_to alerts_path, notice: "알림 상태가 변경되었습니다."
  end

  private

  def set_alert
    @alert = current_user.alerts.find(params[:id])
  end

  def alert_params
    params.require(:alert).permit(:alert_type, :endpoint, :enabled)
  end
end
