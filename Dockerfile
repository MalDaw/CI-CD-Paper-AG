FROM dart:3.11.5 AS build

WORKDIR /app
COPY pubspec.* ./
RUN dart pub get

COPY . .
RUN dart build cli --target bin/server.dart -o output

FROM build AS test
RUN dart test

FROM scratch
COPY --from=build /runtime/ /
COPY --from=build /app/output/bundle/ /app/

EXPOSE 8080
CMD ["/app/bin/server"]
