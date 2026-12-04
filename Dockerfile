FROM maven:3-eclipse-temurin-25 AS builder
WORKDIR /srv/build
COPY . .
RUN mvn package

FROM amazoncorretto:25-alpine
COPY --from=builder /srv/build/target/ResourcePackValidator.jar /usr/lib/resourcepackvalidator/ResourcePackValidator.jar
COPY ./docker/resourcepackvalidator /usr/bin/resourcepackvalidator
ENTRYPOINT ["resourcepackvalidator"]
CMD java -jar /usr/bin/resourcepackvalidator/ResourcePackValidator.jar