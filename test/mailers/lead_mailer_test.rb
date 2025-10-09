require "test_helper"

class LeadMailerTest < ActionMailer::TestCase
  test "lead_created" do
    mail = LeadMailer.lead_created
    assert_equal "Lead created", mail.subject
    assert_equal [ "to@example.org" ], mail.to
    assert_equal [ "from@example.com" ], mail.from
    assert_match "Hi", mail.body.encoded
  end

  test "lead_stage_changed" do
    mail = LeadMailer.lead_stage_changed
    assert_equal "Lead stage changed", mail.subject
    assert_equal [ "to@example.org" ], mail.to
    assert_equal [ "from@example.com" ], mail.from
    assert_match "Hi", mail.body.encoded
  end
end
