ARG WORKDIR=/workdir

FROM debian:bookworm

ARG WORKDIR
RUN mkdir -p ${WORKDIR}
WORKDIR ${WORKDIR}

# Prevent some packages from prompting interactive input
ENV DEBIAN_FRONTEND=noninteractive

# Update packages lists, set locale, and install dependencies
RUN apt-get update \
 && apt-get install -y locales apt-utils \
 && localedef -i en_US -c -f UTF-8 -A /usr/share/locale/locale.alias en_US.UTF-8 \
 && apt-get -y install make libwebsockets-dev gcc \
 && rm -rf /var/lib/apt/lists/*

ENV LANG en_US.utf8

COPY ./ .

RUN ./build.sh
