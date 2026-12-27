FROM eclipse-temurin:17-jdk AS build
WORKDIR /src
RUN apt-get update && apt-get install -y --no-install-recommends unzip && rm -rf /var/lib/apt/lists/*
COPY tomato-live-backend.zip .
RUN unzip -q tomato-live-backend.zip -d /tmp/unpacked \
    && ROOT=$(dirname "$(find /tmp/unpacked -name pom.xml | head -n 1)") \
    && cp -a "$ROOT"/. /src/ \
    && rm -rf /tmp/unpacked tomato-live-backend.zip
RUN chmod +x mvnw && ./mvnw -q -B -DskipTests package

FROM eclipse-temurin:17-jre
RUN useradd --system app
USER app
WORKDIR /app
COPY --from=build /src/target/tomato-live.jar app.jar
ENV JAVA_TOOL_OPTIONS="-XX:MaxRAMPercentage=65 -XX:+ExitOnOutOfMemoryError"
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]
