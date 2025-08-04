FROM jenkins/jenkins:lts-jdk17

USER root
RUN apt-get update && apt-get install -y \
    tzdata \
    curl \
    rsync \
 && apt-get clean
ENV TZ=Asia/Jakarta

USER jenkins
