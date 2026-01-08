class CopyPolicy < ApplicationPolicy
  def index?
    true
  end

  def show?
    true
  end

  def create?
    user.admin? || user.bibliotecario?
  end

  def update?
    user.admin? || user.bibliotecario?
  end

  def destroy?
    user.admin?
  end

  def return_copy?
    create?
  end

  class Scope < ApplicationPolicy::Scope
    def resolve
      scope.all
    end
  end
end
