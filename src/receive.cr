require "path"
require "amqp-client"

path = Path.home / ".local/share/lavinmq/amqp.sock"

AMQP::Client.start host: path.to_s do |c|
  c.channel do |ch|
    pp ch
    q = ch.queue "crystal.a", auto_delete: true
    pp q

    puts "Waiting for messages. To exit press CTRL+C"
    q.subscribe(block: true) do |message|
      pp message
      body = message.body_io.to_s
      pp body
    end
  end
end
