class Agent::CaldavConfigPolicy < ApplicationPolicy
  def show?
    record.agent_id == pundit_user.agent.id
  end
  alias calendar_selection? show?
  alias edit? show?
  alias update? show?
  alias update_display? show?
  alias destroy? show?
end
