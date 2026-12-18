class ApplicationController < ActionController::Base
  allow_browser versions: :modern

  before_action :configure_permitted_parameters, if: :devise_controller?

  # サインアップ・ログイン後の遷移先をマイページにする
  def after_sign_in_path_for(resource)
    mypage_path
  end

  protected

  # name カラムの保存・更新を許可する
  def configure_permitted_parameters
    devise_parameter_sanitizer.permit(:sign_up, keys: [:name])
    devise_parameter_sanitizer.permit(:account_update, keys: [:name])
  end
end