class CopiesController < ApplicationController
  before_action :set_book, only: %i[index new create]
  before_action :set_copy, only: %i[show edit update destroy]

  def index
    @copies = policy_scope(@book.copies)
  end

  def show
    authorize @copy
  end

  def new
    @copy = @book.copies.build
    authorize @copy
  end

  def edit
    authorize @copy
  end

  def create
    @copy = @book.copies.build(copy_params)
    authorize @copy

    if @copy.save
      redirect_to [@book, @copy], notice: "Exemplar criado com sucesso"
    else
      render :new
    end
  end

  def update
    authorize @copy

    if @copy.update(copy_params)
      redirect_to [@book, @copy], notice: "Exemplar atualizado com sucesso"
    else
      render :edit
    end
  end

  def destroy
    authorize @copy

    if @copy.destroy
      redirect_to book_copies_path(@book), notice: "Exemplar removido"
    else
      redirect_to [@book, @copy], alert: "Não foi possível remover"
    end
  end

  private

  def set_book
    @book = Book.find(params[:book_id])
  end

  def set_copy
    @copy = Copy.find(params[:id])
    @book = @copy.book
  end


  def copy_params
    params.require(:copy).permit(:code, :status)
  end
end

