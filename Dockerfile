FROM gcc:14.2 AS build

WORKDIR /app

COPY currency.c .

RUN gcc -static -O2 -Wall -Wextra -o currency currency.c -lm

FROM scratch

COPY --from=build /app/currency /currency

ENTRYPOINT ["/currency"]