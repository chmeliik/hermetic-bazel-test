FROM quay.io/konflux-ci/bazel6-ubi9:latest@sha256:00456a3427a08bf0d36e62a3f1496f8a908373b15558bbb5bf2d243c10422cd2

# Prepare Bazel workspace
WORKDIR /workspace
COPY BUILD WORKSPACE .bazelrc /workspace/

RUN bazel build //:hello
