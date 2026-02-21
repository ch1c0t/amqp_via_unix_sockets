require "path"
require "amqp-client"

path = Path.home / ".local/share/lavinmq/amqp.sock"

AMQP::Client.start host: path.to_s do |c|
  c.channel do |ch|
    q = ch.queue ARGV[0], auto_delete: true
    q.publish_confirm ARGV[1]
  end
end
