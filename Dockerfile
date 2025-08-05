FROM jenkins/jenkins:lts-jdk21

USER root

RUN apt-get update && apt-get install -y --no-install-recommends \
    tzdata \
    curl \
    rsync \
 && apt-get clean && rm -rf /var/lib/apt/lists/*

ENV TZ=Asia/Jakarta
# ENV JAVA_OPTS="-Xms256m -Xmx512m"

USER jenkins
