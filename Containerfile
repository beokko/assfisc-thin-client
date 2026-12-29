# ba0fde3d-bee7-4307-b97b-17d0d20aff50
# Allow build scripts to be referenced without being copied into the final image
FROM scratch AS ctx

COPY files/system /system_files/
COPY --chmod=0755 files/scripts /build_files/
COPY *.pub /keys/
COPY env /env

# Base Image
FROM quay.io/almalinuxorg/almalinux-bootc:10.3@sha256:1006130a05d9cee08e07d25bebeacdd708d1f94281f09f7a1211436fe520cfcf

ARG IMAGE_NAME
ARG IMAGE_REGISTRY
ARG VARIANT

RUN --mount=type=tmpfs,dst=/opt \
  --mount=type=tmpfs,dst=/tmp \
  --mount=type=bind,from=ctx,source=/,target=/ctx \
  --mount=type=secret,id=pull_secret,dst=/run/secrets/auth.json,required=false \
  /ctx/build_files/build.sh

### LINTING
## Verify final image and contents are correct.
RUN bootc container lint
