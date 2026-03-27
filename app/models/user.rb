class User < ApplicationRecord
  has_secure_password

  enum :role, %i[ client admin ], default: :client, validate: true

  validates :email, presence: true, uniqueness: { case_sensitive: false }, format: {
    with: URI::MailTo::EMAIL_REGEXP,
    message: :invalid
  }

  validates :nickname, presence: true, uniqueness: { case_sensitive: false }, format: {
    with: /\A[\w.]+\z/, message: "only allows letters, numbers, underscores (_) and dots (.)"
  }, length: { minimum: 3, maximum: 30 }

  validates :name, presence: true, format: {
    with: /\A[a-zA-ZÀ-ÿ\s]+\z/,
    message: "only allows letters and spaces"
  }, length: { minimum: 2, maximum: 100 }

  validates :biography, length: { maximum: 500 }, allow_blank: true

  before_validation :capitalize_name
  before_validation :normalize_email

  def jwt_payload
    { id:, email:, role: }
  end
  
  def humanized_role
    self.class.human_attribute_name("role_list.#{role}")
  end

  private

  def capitalize_name
    return if name.blank?

    self.name = name.split.map(&:capitalize).join(" ")
  end

  def normalize_email
    return if email.blank?

    self.email = email.downcase.strip
  end
end
