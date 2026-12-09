FROM lsiobase/alpine:3.20@sha256:37c85bdd640fd71bf95221f8a8c8cffb151cd91ae114e9917a690a4e702344c3

ENV \
	TZ=UTC \
	MMONIT_URL=

# Add configuration files
COPY root /

# Set up
RUN \
echo "*** update packages and install monit ****" && \
	apk upgrade --no-cache && \
	apk add --no-cache monit && \
echo "*** set permissions ***" && \
	chmod 600 /etc/monitrc 

EXPOSE 2812

VOLUME /config
