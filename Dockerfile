FROM eclipse-temurin:17-jdk-alpine AS build
WORKDIR /app
COPY src/ ./src/
COPY test/ ./test/
RUN javac -d build/classes src/main/java/ecuacionsegundogradomain/Main.java
RUN javac -d build/classes -cp build/classes test/EcuacionSegundoGradoTest.java

FROM eclipse-temurin:17-jre-alpine AS runtime
WORKDIR /app
COPY --from=build /app/build/classes ./build/classes
ENTRYPOINT ["java", "-cp", "build/classes", "ecuacionsegundogradomain.Main"]
