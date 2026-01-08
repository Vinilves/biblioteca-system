class BooksController < ApplicationController
  def index
    @books = policy_scope(Book)
  end

  def show
    @book = Book.find(params[:id])
    authorize @book
    @copies = @book.copies
  end

  def new
    @book = Book.new
    authorize @book
  end

  def edit
    @book = Book.find(params[:id])
    authorize @book
  end

  def create
    @book = Book.new(book_params)
    authorize @book

    if @book.save
      redirect_to @book, notice: "Livro criado com sucesso"
    else
      render :new
    end
  end

  def update
    @book = Book.find(params[:id])
    authorize @book

    if @book.update(book_params)
      redirect_to @book, notice: "Livro atualizado com sucesso"
    else
      render :edit
    end
  end

  def destroy
  @book = Book.find(params[:id])
  authorize @book

  if @book.destroy
    redirect_to books_path, notice: "Livro removido com sucesso"
  else
    redirect_to @book, alert: @book.errors.full_messages.to_sentence
  end
end
  
  private

  def book_params
    params.require(:book).permit(:title, :author, :isbn, :category, :publisher, :year)
  end
end