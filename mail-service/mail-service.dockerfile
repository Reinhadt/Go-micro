FROM alpine:latest

RUN mkdir /app

# copy the executable made by the makefile into the /app folder in the linux image
COPY mailerApp /app 
# copy the templates folder into a templates folder in the image
COPY templates /templates 

CMD [ "/app/mailerApp" ]