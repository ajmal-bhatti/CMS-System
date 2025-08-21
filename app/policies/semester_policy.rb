class SemesterPolicy < ApplicationPolicy
 def new?
    user.admin? 
  end
  def create?
    user.admin?
  end
  

  class Scope < ApplicationPolicy::Scope

  end
end
