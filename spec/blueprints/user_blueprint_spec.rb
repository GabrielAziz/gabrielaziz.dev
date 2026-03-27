require "rails_helper"

RSpec.describe UserBlueprint, type: :blueprint do
  subject(:result) { JSON.parse(described_class.render(user)) }

  let(:user) { build_stubbed(:user) }

  it "inclui os campos esperados" do
    expect(result.keys).to match_array(%w[id email nickname name role biography])
  end

  it "serializa os valores corretamente" do
    expect(result["id"]).to eq(user.id)
    expect(result["email"]).to eq(user.email)
    expect(result["nickname"]).to eq(user.nickname)
    expect(result["name"]).to eq(user.name)
    expect(result["role"]).to eq(user.role)
    expect(result["biography"]).to eq(user.biography)
  end

  it "não expõe campos sensíveis" do
    expect(result.keys).not_to include("password_digest", "created_at", "updated_at")
  end
end
