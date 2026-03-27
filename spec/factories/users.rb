FactoryBot.define do
  factory :user do
    email { Faker::Internet.unique.email }
    password { "Password1!" }
    password_confirmation { "Password1!" }
    nickname { Faker::Internet.unique.username(specifier: 5..20, separators: %w(. _)) }
    name { "#{Faker::Name.first_name.gsub(/[^a-zA-ZÀ-ÿ\s]/, '')} #{Faker::Name.last_name.gsub(/[^a-zA-ZÀ-ÿ\s]/, '')}" }
    biography { Faker::Lorem.paragraph(sentence_count: 2) }
    role { :client }

    trait :admin do
      role { :admin }
    end
  end
end
