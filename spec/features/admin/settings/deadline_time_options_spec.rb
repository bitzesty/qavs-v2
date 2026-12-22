require "rails_helper"
include Warden::Test::Helpers

describe "Admin settings deadline time options" do
  let(:deadline) { Settings.current.deadlines.submission_end.first }

  before do
    deadline.update!(trigger_at: Time.zone.local(2027, 1, 15, 23, 59))
    login_admin(create(:admin, superadmin: true))
    visit admin_settings_path
  end

  it "offers 23:59 for the submission deadline only, in order, and shows it as selected" do
    expect(page).to have_css("option[value='86340']", count: 1)

    select = find("#submission_end_time")
    expect(select.value).to eq "86340"
    expect(select.all("option").map(&:text).last(3)).to eq ["23:00", "23:30", "23:59"]
    expect(page).to have_no_css("option", text: /\A24:/)
  end
end
