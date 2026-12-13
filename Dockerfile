FROM lsiobase/alpine:3.25@sha256:9cf9f19db4a616d51a55899584f19932464f5c9323b315041dea25427f2848cd

ENV \
	TZ=UTC \
	MMONIT_URL=

# Add configuration files
COPY --chmod=u=rwX,go=rX root /

# Set up
RUN \
echo "*** update packages and install monit ****" && \
	apk upgrade --no-cache && \
	apk add --no-cache monit && \
echo "*** set permissions ***" && \
	chmod 600 /etc/monitrc 

EXPOSE 2812

VOLUME /config
