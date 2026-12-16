# docker-monit

A container running [monit](https://mmonit.com/monit/) for the purpose
of monitoring other containers.

Image hosted at: `ghcr.io/jchonig/monit`

Tags:

* `latest`: the newest build.
* `5.35.2`: the newest build with that Monit version.
* `5.35`: the newest build in that Monit series. Pin this to
  get rebuilds and fixes without moving to a new Monit series,
  which can change behavior.

## Usage

### docker

```sh
docker create \
  --name=monit \
  -e PUID=1000 \
  -e PGID=1000 \
  -e TZ=Europe/London \
  -e MMONIT_URL="https://USERID:PASSWORD@mmonit.your.domain:2812/collector" \
  --expose 2812 \
  -v </path/to/appdata/config>:/config \
  --restart unless-stopped \
  ghcr.io/jchonig/monit
```

### docker-compose

Compatible with docker-compose v2 schemas.

```yaml
---
version: "2"
services:
  monit:
    image: ghcr.io/jchonig/monit
    container_name: monit
    environment:
      - PUID=1000
      - PGID=1000
      - TZ=Europe/London
      - MMONIT_URL=https://USERID:PASSWORD@mmonit.your.domain:2812/collector
    volumes:
      - </path/to/appdata/config>:/config
    expose:
      - 2812
    restart: unless-stopped
```

## Parameters

### Ports (--expose)

| Port | Function                                                   |
| ---- | --------                                                   |
| 2812 | Used by M/Monit to communicate with this instance of Monit |

XXX - Security

### Environment Variables (-e)

| Env        | Function                                |
| ---        | --------                                |
| PUID=1000  | for UserID - see below for explanation  |
| PGID=1000  | for GroupID - see below for explanation |
| TZ=UTC     | Specify a timezone to use EG UTC        |
| MMONIT_URL | URL used to communicate with M/Monit    |

### Volume Mappings (-v)

| Volume  | Function                         |
| ------  | --------                         |
| /config | All the config files reside here |

## Application Setup

* Environment variables can also be passed in a file named `env` in
  the `config` directory. This file is sourced by the shell.
* Monit configuration is assembled from config files found in
  `config/monit.d`.
* If it does not exist, `config/monit.d/http` is created to specify
  the port Monit listens on.
* If `MMONIT_URL` is passed in the environment,
  `config/monit.d/mmonit` is created using this variable as the
  parameter to a `set mmonit` directive.

### Local port

If the file `config/monit.d/http` is not present on startup, this file
will be created with the following content

```text
set httpd port 2812
    allow localhost
    allow ${NETWORK}/${NETMASK}
```

Where `NETWORK` and `NETMASK` are the container's `eth0` address and
netmask.

### M/Monit connection

If the environment variable `MMONIT_URL` is defined, the file
`config/monit.d/mmonit` is created with the following content:

```text
set mmonit ${MMONIT_URL}
```

## Updates and security

* [Renovate](https://docs.renovatebot.com) opens pull requests for new
  `lsiobase/alpine` images (pinned by digest, so each rebuild of it is
  a pull request) and GitHub Actions versions. CI builds those pull
  requests but doesn't publish an image for Renovate's branches.
* The daily build only builds and pushes when the published image has
  Alpine package updates. Run the Build and Push workflow by hand with
  `force` to rebuild anyway.
* A scan runs [Trivy](https://trivy.dev) daily, and after each build
  from `master`, on the published image, and reports fixable HIGH and
  CRITICAL vulnerabilities in the repository's Security tab. The scan
  fails while any are found.

## TODO

* [ ] Document configuration
* [ ] Document alpine monit version issues
