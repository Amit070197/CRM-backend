require 'redis'

class RedisClient
  def self.connection
    @redis ||= Redis.new(url: ENV.fetch('REDIS_URL', 'redis://localhost:6379/0'))
  end
end
