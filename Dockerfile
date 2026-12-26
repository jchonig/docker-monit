FROM lsiobase/alpine:3.25@sha256:183f330711b9265b94394562317df6b0cf33a676277fce85c5e1b4d7d2a7c4ab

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
