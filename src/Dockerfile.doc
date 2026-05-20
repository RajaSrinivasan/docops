FROM rocker/r2u:latest

ARG PASSWORD="devops"
ARG VS_CODE_SERVER_PORT=8800
ARG WGET_ARGS="-q --show-progress --progress=bar:force:noscroll"
ARG TARGETARCH
ARG TARGETOS
ARG QUARTOBASE="https://github.com/quarto-dev/quarto-cli/releases/download/v1.9.37/quarto-1.9.37"
# Set default shell during Docker image build to bash
SHELL [ "/bin/bash" , "-c" ]

# Base requirements.
RUN ln -fs /usr/share/zoneinfo/America/New_York /etc/localtime 
RUN apt-get update && \
    apt-get install -y \
        nano \
        curl \
        wget \
        git \
        sudo \
        tzdata \
        unzip \
        build-essential \
        openssh-server 
RUN apt-get install -y \
    python3-pip 

# Install R packages (instant, no compilation)
RUN R -e "install.packages(c('rmarkdown','knitr'))"
RUN if [ "$TARGETARCH" = "arm64" ]; then \
        wget $WGET_ARGS $QUARTOBASE-$TARGETOS-arm64.deb -O quarto.deb; \
    fi; \
    if [ "$TARGETARCH" = "amd64" ]; then \
        wget $WGET_ARGS $QUARTOBASE-$TARGETOS-$TARGETARCH.deb -O quarto.deb; \
    fi
RUN dpkg -i quarto.deb
RUN rm quarto.deb
RUN quarto install tinytex

# Set root password
RUN echo "root:${PASSWORD}" | chpasswd
# Allow root login and password authentication
RUN sed -i 's/#PermitRootLogin prohibit-password/PermitRootLogin yes/' /etc/ssh/sshd_config
RUN sed -i 's/#PasswordAuthentication yes/PasswordAuthentication yes/' /etc/ssh/sshd_config

ENV HOME=/root
RUN echo $HOME
RUN mkdir $HOME/Prj
RUN mkdir $HOME/bin
RUN mkdir /ws
ENV PATH="$HOME/bin:$PATH"

ENV PROJECTS=$HOME/Prj
ENV WORKSPACE=/ws

RUN ssh-keygen -A
RUN mkdir /var/run/sshd

EXPOSE 22
CMD ["/usr/sbin/sshd" , "-D"]