require "rails_helper"

RSpec.describe User, type: :model do
  subject(:user) { build(:user) }

  describe "validations" do
    it { is_expected.to have_secure_password }

    # email
    it { is_expected.to validate_presence_of(:email) }
    it { is_expected.to validate_uniqueness_of(:email).case_insensitive }
    it { is_expected.to allow_value("test@example.com").for(:email) }
    it { is_expected.not_to allow_value("invalid-email").for(:email) }

    # nickname
    it { is_expected.to validate_presence_of(:nickname) }
    it { is_expected.to validate_uniqueness_of(:nickname).case_insensitive }
    it { is_expected.to validate_length_of(:nickname).is_at_least(3).is_at_most(30) }
    it { is_expected.to allow_value("john_doe").for(:nickname) }
    it { is_expected.to allow_value("john.doe").for(:nickname) }
    it { is_expected.not_to allow_value("john doe").for(:nickname) }
    it { is_expected.not_to allow_value("john@doe").for(:nickname) }

    # name
    it { is_expected.to validate_presence_of(:name) }
    it { is_expected.to validate_length_of(:name).is_at_least(2).is_at_most(100) }
    it { is_expected.to allow_value("John Doe").for(:name) }
    it { is_expected.to allow_value("João Silva").for(:name) }
    it { is_expected.not_to allow_value("John123").for(:name) }
    it { is_expected.not_to allow_value("John@Doe").for(:name) }

    # biography
    it { is_expected.to validate_length_of(:biography).is_at_most(500) }
    it { is_expected.to allow_value(nil).for(:biography) }
    it { is_expected.to allow_value("").for(:biography) }

    # role
    it { is_expected.to define_enum_for(:role).with_values(client: 0, admin: 1) }
  end

  describe "callbacks" do
    describe "#capitalize_name" do
      it "capitalizes each word of the name" do
        user.name = "gabriel aziz"
        user.valid?
        expect(user.name).to eq("Gabriel Aziz")
      end

      it "handles single-word names" do
        user.name = "gabriel"
        user.valid?
        expect(user.name).to eq("Gabriel")
      end

      it "handles names with multiple spaces" do
        user.name = "maria  da  silva"
        user.valid?
        expect(user.name).to eq("Maria Da Silva")
      end
    end

    describe "#normalize_email" do
      it "lowercases and strips whitespace from email" do
        user.email = " TEST@EXAMPLE.COM "
        user.valid?
        expect(user.email).to eq("test@example.com")
      end
    end
  end

  describe "#jwt_payload" do
    subject(:payload) { user.jwt_payload }
    
    before { user.save! }

    it "returns a hash with correct id, email and role" do
      expect(payload).to include(
        id: user.id,
        email: user.email,
        role: user.role
      )
    end

    context "when admin" do
      let(:user) { create(:user, :admin) }
      it { expect(payload[:role]).to eq("admin") }
    end
  end

  describe "#humanized_role" do
    subject(:humanized_role) { user.humanized_role }

    context "when role is client" do
      let(:user) { build(:user, role: :client) }
      it { is_expected.to eq(User.human_attribute_name("role_list.client")) }
    end

    context "when role is admin" do
      let(:user) { build(:user, :admin) }
      it { is_expected.to eq(User.human_attribute_name("role_list.admin")) }
    end
  end

  describe "role helpers" do
    context "when created as client by default" do
      it { is_expected.to be_client }
    end

    context "when created with admin trait" do
      subject { build(:user, :admin) }
      it { is_expected.to be_admin }
    end
  end
end
