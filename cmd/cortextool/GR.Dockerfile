FROM       alpine:3.25
ARG        TARGETPLATFORM
RUN        apk add --update --no-cache ca-certificates
COPY       $TARGETPLATFORM/cortextool /usr/bin/cortextool
EXPOSE     80
ENTRYPOINT [ "/usr/bin/cortextool" ]
