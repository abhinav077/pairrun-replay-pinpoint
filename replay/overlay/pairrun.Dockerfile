# The web part of Pinpoint with its pages, built from this checkout (BUILD.md: "web").
FROM maven:3.9-eclipse-temurin-17 AS build
COPY --from=eclipse-temurin:8-jdk /opt/java/openjdk /opt/jdk8
COPY --from=eclipse-temurin:11-jdk /opt/java/openjdk /opt/jdk11
ENV JAVA_8_HOME=/opt/jdk8 JAVA_11_HOME=/opt/jdk11 JAVA_17_HOME=/opt/java/openjdk
WORKDIR /src
COPY . .
# The build updates a git submodule itself, which needs a full git checkout. Fetched here instead.
ADD https://github.com/pinpoint-apm/pinpoint-grpc-idl.git#48978376de3406d356c4db3f32e40125b2050322 grpc/grpc-idl
# The app starts only what it lists itself, so the tracing class is added to the list.
RUN sed -i "s/^        RedisPropertySources.class,/&\n        Tracing.class,/" web-starter/src/main/java/com/navercorp/pinpoint/web/starter/multi/PinpointWebStarter.java
RUN mvn --batch-mode --no-transfer-progress package -pl web-starter -am -Dmaven.test.skip=true -Dexec.skip=true

FROM eclipse-temurin:17-jre
WORKDIR /app
# The tracing class finds the line behind a query in the sources.
COPY . .
COPY --from=build /src/web-starter/target/deploy/*-exec.jar app.jar
CMD ["java", "-Xmx1g", "-jar", "app.jar"]
