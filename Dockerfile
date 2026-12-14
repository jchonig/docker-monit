FROM lsiobase/alpine:3.25@sha256:75fb495be405060eed0ce213616ed584540ccef08d3f386e48720b8c9a1a1ded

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
