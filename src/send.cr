require "path"
require "amqp-client"

path = Path.home / ".local/share/lavinmq/amqp.sock"

AMQP::Client.start host: path.to_s do |c|
  c.channel do |ch|
    q = ch.queue "crystal.a"
    q.publish_confirm "A message from send.cr"
  end
end
