FROM quay.io/konflux-ci/bazel6-ubi9:latest@sha256:ad6e1a2393a81c6064f4caff18673d5112786bbeefbd4c5fde0a33998bbf8885

# Prepare Bazel workspace
WORKDIR /workspace
COPY BUILD WORKSPACE .bazelrc /workspace/

RUN bazel build //:hello
