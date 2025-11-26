# in this second step we copy the builder image and copy it into a smaller docker image
# build a tiny docker image
FROM alpine:latest

RUN mkdir /app

# copy the executable made by the makefile into the /app folder in the linux image
COPY frontEndApp /app 

CMD [ "/app/frontEndApp" ]