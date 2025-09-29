FactoryBot.define do
  factory :bankroll_entry do
    user { nil }
    bankroll { nil }
    entry_type { "MyString" }
    amount { "9.99" }
    description { "MyText" }
    tournament { nil }
    entry_date { "2025-09-23 02:20:32" }
    notes { "MyText" }
    status { "MyString" }
  end
end
