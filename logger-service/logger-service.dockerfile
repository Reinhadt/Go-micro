## NOT IN NEED OF THIS FIRST 16 LINES AS WE ARE DOING THIS WITH THE MAKEFILE
# in this first step we build a docker image for go applicationg
# #base go image
# FROM golang:1.18-alpine as builder

# RUN mkdir /app

# COPY . /app

# WORKDIR /app

# #build the application
# RUN CGO_ENABLED=0 go build -o brokerApp ./cmd/api

# #give permissions and make sure the folder is executable
# RUN chmod +x /app/brokerApp

# in this second step we copy the builder image and copy it into a smaller docker image
# build a tiny docker image
FROM alpine:latest

RUN mkdir /app

# copy the executable made by the makefile into the /app folder in the linux image
COPY loggerServiceApp /app 

CMD [ "/app/loggerServiceApp" ]