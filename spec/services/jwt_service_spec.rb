require "rails_helper"

RSpec.describe JwtService do
  let(:payload) { { id: 1, email: "test@example.com", role: "client" } }
  let(:secret) { ENV["JWT_SECRET"] }

  describe ".encode" do
    subject(:encode) { described_class.encode(payload) }

    context "quando a codificação é bem sucedida" do
      it "retorna uma string JWT" do
        expect(encode).to be_a(String)
        expect(encode.split(".").length).to eq(3)
      end

      it "inclui uma claim de expiração" do
        decoded, _header = JWT.decode(encode, secret, true, { algorithm: "HS256" })
        expect(decoded["exp"]).to be_present
      end

      it "define a expiração para aproximadamente 24 horas a partir de agora" do
        decoded, _header = JWT.decode(encode, secret, true, { algorithm: "HS256" })
        expect(decoded["exp"]).to be_within(5).of(24.hours.from_now.to_i)
      end
    end

    context "quando a codificação JWT falha" do
      before do
        allow(JWT).to receive(:encode).and_raise(JWT::EncodeError.new("Encoding failed"))
        allow(Rails.logger).to receive(:error)
      end

      it "registra o erro no log" do
        encode
        expect(Rails.logger).to have_received(:error).with(/JWT Encode Error: Encoding failed/)
      end

      it "retorna nil" do
        expect(encode).to be_nil
      end
    end
  end

  describe ".decode" do
    let(:token) { described_class.encode(payload) }
    subject(:decode) { described_class.decode(token) }

    context "com um token válido" do
      it "retorna o payload original com indifferent access" do
        expect(decode[:id]).to eq(payload[:id])
        expect(decode[:email]).to eq(payload[:email])
        expect(decode[:role]).to eq(payload[:role])
      end

      it "permite acesso via string keys" do
        expect(decode["email"]).to eq(payload[:email])
      end
    end

    context "com um token inválido" do
      let(:token) { "invalid.token.here" }

      before do
        allow(Rails.logger).to receive(:error)
      end

      it "registra o erro no log" do
        decode
        expect(Rails.logger).to have_received(:error).with(/JWT Decode Error:/)
      end

      it "retorna nil" do
        expect(decode).to be_nil
      end
    end

    context "com um token expirado" do
      let(:token) do
        expired_payload = payload.merge(exp: 1.hour.ago.to_i)
        JWT.encode(expired_payload, secret, "HS256")
      end

      it "retorna nil" do
        expect(decode).to be_nil
      end
    end

    context "quando o token é nil ou vazio" do
      it "retorna nil para string vazia" do
        expect(described_class.decode("")).to be_nil
      end

      it "retorna nil para nil" do
        expect(described_class.decode(nil)).to be_nil
      end

      # Property 5: Preservation — Non-Buggy Inputs Produce Identical Behavior
      # Validates: Requirements 3.1, 3.2, 3.3, 3.4, 3.5, 3.6, 3.7
      # Baseline: decode("") returns nil on UNFIXED code — this must remain true after the fix.
      it "sempre retorna nil para string vazia considerando várias entradas de whitespace (preservation baseline)" do
        blank_inputs = ["", " ", "  ", "\t", "\n", "\r\n"]
        blank_inputs.each do |input|
          expect(described_class.decode(input)).to be_nil,
            "expected decode(#{input.inspect}) to return nil but it did not"
        end
      end

      # Property 5: Preservation — random non-JWT strings never raise, always return nil
      # Validates: Requirements 3.6, 3.7
      it "retorna nil sem lançar exceção para qualquer string aleatória não-JWT" do
        20.times do
          random_string = Faker::Lorem.characters(number: rand(1..50))
          expect { described_class.decode(random_string) }.not_to raise_error
          expect(described_class.decode(random_string)).to be_nil
        end
      end
    end
  end
end
