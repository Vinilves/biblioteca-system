class LoansController < ApplicationController
  before_action :set_loan, only: %i[show edit update destroy return_copy]

  def index
    @loans = policy_scope(Loan)
  end

  def show
    authorize @loan
  end

  def new
    @copy = Copy.find(params[:copy_id])
    @loan = Loan.new(copy: @copy)
    authorize @loan
  end

  def edit
    authorize @loan
  end

  def create
    @loan = Loan.new(loan_params.merge(user: current_user))
    authorize @loan

    if @loan.save
      redirect_to @loan, notice: "Empréstimo realizado com sucesso"
    else
      @copy = @loan.copy
      render :new, status: :unprocessable_entity
    end
  end


  def update
    authorize @loan

    if @loan.update(loan_params)
      redirect_to @loan, notice: "Empréstimo atualizado"
    else
      render :edit
    end
  end

  def destroy
    authorize @loan

    if @loan.ativo?
      redirect_to @loan, alert: "Não é possível excluir empréstimo ativo"
    else
      @loan.destroy
      redirect_to loans_path, notice: "Empréstimo removido"
    end
  end
  
  def return_copy
    authorize @loan, :return_copy?

    @loan.devolver!
    redirect_to loans_path, notice: "Exemplar devolvido com sucesso"
  end

  private

  def set_loan
    @loan = Loan.find(params[:id])
  end

  def loan_params
    params.require(:loan).permit(:copy_id)
  end
end
