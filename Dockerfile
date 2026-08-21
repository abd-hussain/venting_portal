# Multi-stage build: Flutter web → nginx on Heroku $PORT
ARG FLUTTER_IMAGE=ghcr.io/cirruslabs/flutter:stable
ARG BASE_URL=https://venting-3a5ebaed4621.herokuapp.com

FROM ${FLUTTER_IMAGE} AS build
ARG BASE_URL
WORKDIR /app

COPY pubspec.yaml pubspec.lock ./
RUN flutter config --enable-web \
  && flutter pub get

COPY . .
RUN dart run build_runner build --delete-conflicting-outputs
RUN flutter build web --release \
  -t lib/main_prod.dart \
  --dart-define=BASE_URL=${BASE_URL}

FROM nginx:1.27-alpine
RUN apk add --no-cache gettext \
  && rm -f /etc/nginx/conf.d/default.conf

COPY nginx.conf.template /etc/nginx/nginx.conf.template
COPY docker-entrypoint.sh /docker-entrypoint.sh
COPY --from=build /app/build/web /usr/share/nginx/html

RUN chmod +x /docker-entrypoint.sh

# Heroku assigns PORT at runtime
ENV PORT=8080
EXPOSE 8080

CMD ["/docker-entrypoint.sh"]
