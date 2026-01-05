class LoanPolicy < ApplicationPolicy
  def index?
    user.admin? || user.bibliotecario?
  end

  def show?
    user.admin? || user.bibliotecario? || record.user == user
  end

  def create?
    return false if user.leitor? && user.has_open_fines?
    user.admin? || user.bibliotecario? || user.leitor?
  end

  def update?
    user.admin? || user.bibliotecario?
  end

  def destroy?
    user.admin?
  end

  def return_copy?
    user.admin? || user.bibliotecario?
  end


  class Scope < ApplicationPolicy::Scope
    def resolve
      if user.admin? || user.bibliotecario?
        scope.all
      else
        scope.where(user: user)
      end
    end
  end
end
