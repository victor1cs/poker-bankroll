FactoryBot.define do
  factory :bankroll do
    user { nil }
    initial_amount { "9.99" }
    current_balance { "9.99" }
    currency { "MyString" }
    notes { "MyText" }
  end
end
