FROM php:8.2-apache
ARG RELEASE=1.0.0
ENV APP_VERSION=$RELEASE
WORKDIR /var/www/html
COPY index.php info.php health.php ./
RUN case "$RELEASE" in 1.0.0|1.1.0) echo "$RELEASE" > release.txt ;; *) exit 1 ;; esac
HEALTHCHECK --interval=20s --timeout=4s --start-period=5s --retries=3 CMD php -r 'exit((json_decode(file_get_contents("http://127.0.0.1/health.php"),true)["status"] ?? "") === "ok" ? 0 : 1);'
