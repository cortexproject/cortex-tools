FROM       alpine:3.25
ARG        TARGETPLATFORM
RUN        apk add --update --no-cache ca-certificates
COPY       $TARGETPLATFORM/benchtool /usr/bin/benchtool
EXPOSE     80
ENTRYPOINT [ "/usr/bin/benchtool" ]
