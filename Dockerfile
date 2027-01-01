FROM lsiobase/alpine:3.25@sha256:3f1d597150299705ef72686fc43af871f5116b17d24ab1a649fcd55b1f3b6649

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
