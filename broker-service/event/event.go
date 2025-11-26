package event

import (
	amqp "github.com/rabbitmq/amqp091-go"
)

func declareExchange(ch *amqp.Channel) error {
	return ch.ExchangeDeclare(
		"logs_topic", // name
		"topic",      // type
		true,         // is it durable?
		false,        // auto-delete?
		false,        // internal usage? we are gonna use it between microservices
		false,        // no-wait?
		nil,          // arguments
	)
}

func declareRandomQueue(ch *amqp.Channel) (amqp.Queue, error) {
	return ch.QueueDeclare(
		"",    // name
		false, // is it durable?
		false, // delete once unused?
		true,  // is this exclusive?
		false, // no-wait?
		nil,   // args
	)
}
