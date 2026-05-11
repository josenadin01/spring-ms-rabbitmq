# Spring Microservices with RabbitMQ

Study project based on a Java microservices course, focused on asynchronous communication with RabbitMQ.

The application models a small food ordering platform and is used to practice service discovery, synchronous service calls, messaging, queues, exchanges, and local infrastructure with Docker.

## Services

- `server`: Eureka service discovery server.
- `gateway`: API gateway for routing requests to the microservices.
- `pedidos`: Orders service.
- `pagamentos`: Payments service.
- `avaliacao`: Evaluation service that consumes payment events.

## Stack

- Java
- Spring Boot
- Spring Cloud Netflix Eureka
- Spring Cloud Gateway
- RabbitMQ
- MySQL
- Docker Compose
- Maven

## Local Infrastructure

The Docker Compose setup starts MySQL and RabbitMQ:

```bash
cd docker
docker compose up -d
```

RabbitMQ Management UI:

```text
http://localhost:15672
```

## Running the Project

Each service has its own Maven wrapper. Start the services individually from their folders, beginning with the discovery server:

```bash
cd server
./mvnw spring-boot:run
```

Then start the remaining services:

```bash
cd gateway
./mvnw spring-boot:run
```

```bash
cd pedidos
./mvnw spring-boot:run
```

```bash
cd pagamentos
./mvnw spring-boot:run
```

```bash
cd avaliacao
./mvnw spring-boot:run
```

There is also a helper script at the repository root:

```bash
./run-all.sh
```

## Purpose

This repository is for course studies and personal practice with Spring-based microservices and RabbitMQ messaging patterns.
