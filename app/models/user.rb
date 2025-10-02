

require 'securerandom'
require 'base64'
require Rails.root.join('app/lib/redis_client')

class User < ApplicationRecord
  before_create :set_auth_token

  validates :email, presence: true, uniqueness: true
  validates :encrypted_password, presence: true

  attr_accessor :auth_token

  def email=(value)
    write_attribute(:email, value)
  end


  def password=(value)
    write_attribute(:encrypted_password, value)
  end

  def decoded_email
    Base64.strict_decode64(self[:email])
  end

  def decoded_password
    begin
      Base64.strict_decode64(self[:encrypted_password].to_s)
    rescue ArgumentError
      ''
    end
  end

  def authenticate(email, password)
    set_user_in_redis(email)
  end

  private

  def set_user_in_redis(email)
    RedisClient.connection.set('current_user', email)
    RedisClient.connection.expire('current_user', 1800)
  end

    def set_auth_token
      self.auth_token = SecureRandom.hex(20)
    end
end
