FactoryBot.define do
  factory :tournament do
    user { nil }
    name { "MyString" }
    buy_in { "9.99" }
    prize_pool { "9.99" }
    position { 1 }
    players_count { 1 }
    date { "2025-09-23 02:20:44" }
    tournament_type { "MyString" }
    game_type { "MyString" }
    format { "MyString" }
    status { "MyString" }
    prize_won { "9.99" }
    description { "MyText" }
    local { "MyString" }
  end
end
