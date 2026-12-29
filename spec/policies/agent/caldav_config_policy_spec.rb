RSpec.describe Agent::CaldavConfigPolicy, type: :policy do
  subject { described_class }

  let(:agent) { create(:agent) }
  let(:pundit_user) { AgentContext.new(agent) }

  permissions :show?, :calendar_selection?, :edit?, :update?, :update_display?, :destroy? do
    it "autorise l’agent sur sa propre configuration CalDAV" do
      expect(subject).to permit(pundit_user, build(:caldav_config, agent: agent))
    end

    it "refuse l’accès à la configuration CalDAV d’un autre agent" do
      expect(subject).not_to permit(pundit_user, build(:caldav_config, agent: create(:agent)))
    end
  end
end
