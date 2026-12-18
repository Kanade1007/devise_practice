class UsersController < ApplicationController
  before_action :redirect_if_not_logged_in

  def show
    @user = current_user
  end

  private

  def redirect_if_not_logged_in
    unless user_signed_in?
      redirect_to root_path, alert: "マイページを表示するにはログインしてください。"
    end
  end
end