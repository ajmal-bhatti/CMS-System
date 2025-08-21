class CourseEnrollmentPolicy < ApplicationPolicy
  def new?
    user.student?
  end

  class Scope < ApplicationPolicy::Scope
    # NOTE: Be explicit about which records you allow access to!
    # def resolve
    #   scope.all
    
  end
end
