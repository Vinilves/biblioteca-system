class HomeController < ApplicationController
  before_action :authenticate_user!
  
  def index
    authorize :dashboard, :index?

    @total_books = Book.count
    @total_copies = Copy.count
    @active_loans = Loan.ativo.count
    @late_loans = Loan.atrasado.count

    @users_count = User.count if current_user.admin?

    @recent_loans = Loan.order(created_at: :desc).limit(5)
    @late_loans_list = Loan.atrasado.limit(5)
  end
end
