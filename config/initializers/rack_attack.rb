Rack::Attack.throttle("requests by ip", limit: 300, period: 5.minutes) do |req|
  req.ip
end

Rack::Attack.throttle("logins by ip", limit: 10, period: 20.seconds) do |req|
  req.ip if req.path == "/auth/login" && req.post?
end

Rack::Attack.throttle("signups by ip", limit: 5, period: 1.hour) do |req|
  req.ip if req.path == "/auth/signup" && req.post?
end

Rack::Attack.enabled = false if Rails.env.test?
