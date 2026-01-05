class Admin::UsersController < ApplicationController
  def index
    authorize User
    @users = User.all
  end

  def update
    @user = User.find(params[:id])
    authorize @user

    if @user.update(role: params[:user][:role])
      redirect_to admin_users_path, notice: "Role atualizada com sucesso"
    else
      redirect_to admin_users_path, alert: "Erro ao atualizar role"
    end
  end
end
