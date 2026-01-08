class Admin::UsersController < ApplicationController
  def index
    authorize User
    @users = User.all
  end

  def update
    @user = User.find(params[:id])
    authorize @user

    if @user.update(user_params)
      redirect_to admin_users_path, notice: "Role atualizada com sucesso"
    else
      redirect_to admin_users_path, alert: "Erro ao atualizar role"
    end
  end

  def authorize_admin!
    redirect_to root_path, alert: "Acesso negado" unless current_user.admin?
  end

  def user_params
    params.require(:user).permit(:role)
  end
end
