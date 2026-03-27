class JwtService
  ALGORITHM = "HS256"

  def self.encode(payload)
    JWT.encode(payload.merge(exp: 24.hours.from_now.to_i), secret, ALGORITHM)
  rescue JWT::EncodeError => e
    Rails.logger.error("JWT Encode Error: #{e.message}")
    nil
  end

  def self.decode(token)
    return nil if token.blank?
    payload, _header = JWT.decode(token, secret, true, { algorithm: ALGORITHM })
    payload.with_indifferent_access
  rescue JWT::DecodeError => e
    Rails.logger.error("JWT Decode Error: #{e.message}")
    nil
  end

  def self.secret; ENV["JWT_SECRET"]; end

  private_class_method :secret
end
