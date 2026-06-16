# frozen_string_literal: true

class ScheduledActionPolicy < ApplicationPolicy
  def index?
    true
  end

  def show?
    true
  end

  def create?
    @user.administrator? || @user.agent?
  end

  def update?
    service_authenticated? || @user&.administrator? || @user&.agent?
  end

  def destroy?
    service_authenticated? || @user&.administrator? || @user&.agent?
  end
end

