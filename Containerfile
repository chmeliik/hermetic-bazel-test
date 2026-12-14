FROM quay.io/konflux-ci/bazel6-ubi9:latest@sha256:ea76bd8ac4276fc27fd0a15495473bbea1bea166ae5f0b45d5728e09d67f1dce

# Prepare Bazel workspace
WORKDIR /workspace
COPY BUILD WORKSPACE .bazelrc /workspace/

RUN bazel build //:hello
