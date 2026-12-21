FROM eclipse-temurin:25-jre

WORKDIR /app

RUN groupadd --system app && \
    useradd --system --gid app app

COPY --chown=app:app build/libs/*.jar app.jar

USER app

EXPOSE 8099

ENTRYPOINT ["java", "-jar", "app.jar"]