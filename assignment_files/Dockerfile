# A Dockerfile that provides you with everything needed to emulate a secure bootflow from bootloader to os

# Prepare the workspace
FROM ubuntu:24.04
ENV DEBIAN_FRONTEND=noninteractive
# Required packages: qemu-system-aarch64, device-tree-compiler. We'll add in some other packages for convenience
# Add more packages to the below list to have them always installed after a docker rebuild
RUN apt update && apt -y install \
    qemu-system-aarch64 \
    device-tree-compiler \
    cryptsetup \
    git \
    vim \
    neovim \
    nano 

# Setup work directory and copy in assignment files
WORKDIR /work
COPY assignmentfiles_include/* /work

# Add in a few common aliases
USER root
RUN echo "alias ls='ls --color=auto'" >> /root/.profile
RUN echo "alias grep='grep --color=auto'" >> /root/.profile
RUN echo "alias ll='ls -lah'" >> /root/.profile
RUN echo "PS1='[\u@\h \W]\$ '" >> /root/.profile

ENTRYPOINT ["/bin/bash", "-l"]
