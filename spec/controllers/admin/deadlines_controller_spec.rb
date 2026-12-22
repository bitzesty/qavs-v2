require 'rails_helper'
include Warden::Test::Helpers

RSpec.describe Admin::DeadlinesController do
  let!(:admin) {create(:admin, superadmin: true)}
  before do
    sign_in admin
  end

  describe "PUT update" do
    it "should update a resource" do
      deadline = create(:deadline)
      time = Time.now
      put :update, params: { id: deadline.id, deadline: { trigger_at:  time} }
      expect(response).to redirect_to admin_settings_path
    end

    %w[01 07].each do |month|
      it "saves 23:59 London time for a submission deadline in month #{month}" do
        deadline = Settings.current.deadlines.submission_end.first
        put :update, params: { id: deadline.id, deadline: { trigger_at_day: "15", trigger_at_month: month, trigger_at_year: "2027", trigger_at_time: "86340" } }

        deadline.reload
        expect(deadline.trigger_at).to eq Time.zone.local(2027, month.to_i, 15, 23, 59)
        expect(deadline.trigger_at_time).to eq 86_340
        expect(deadline.decorate.formatted_trigger_time).to eq "<strong>15 #{Date::ABBR_MONTHNAMES[month.to_i]} 2027</strong> at 11:59pm"
      end
    end
  end
end
