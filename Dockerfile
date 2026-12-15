FROM openjdk:8

RUN apt-get update && \
    apt-get install build-essential maven default-jdk cowsay netcat -y && \
    update-alternatives --config javac
COPY . .

RUN useradd -ms /bin/bash appuser
USER appuser

CMD ["mvn", "spring-boot:run"]
