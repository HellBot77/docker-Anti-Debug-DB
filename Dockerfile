FROM alpine/git AS base

ARG TAG=latest
RUN git clone https://github.com/CheckPointSW/Anti-Debug-DB.git && \
    cd Anti-Debug-DB && \
    ([[ "$TAG" = "latest" ]] || git checkout ${TAG}) && \
    rm -rf .git

FROM --platform=$BUILDPLATFORM ruby AS build

WORKDIR /Anti-Debug-DB
COPY --from=base /git/Anti-Debug-DB .
RUN gem install jekyll && \
    jekyll build

FROM joseluisq/static-web-server

COPY --from=build /Anti-Debug-DB/_site ./public
