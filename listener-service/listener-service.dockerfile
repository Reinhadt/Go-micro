FROM alpine:latest

RUN mkdir /app

# copy the executable made by the makefile into the /app folder in the linux image
COPY listenerApp /app 

CMD [ "/app/listenerApp" ]