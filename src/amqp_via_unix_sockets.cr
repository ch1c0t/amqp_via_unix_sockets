require "path"
require "amqp-client"

path = Path.home / ".local/share/lavinmq/amqp.sock"
p path

AMQP::Client.start host: path.to_s do |c|
  p c
end
