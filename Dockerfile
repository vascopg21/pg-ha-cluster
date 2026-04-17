####################################################################################################
# Base Image
FROM registry.access.redhat.com/ubi8/ubi-init

# PostgreSQL administrative account
RUN groupadd -g 552776993 postgresg && \
    useradd -u 100001350 postgres

ENV SUMMARY="PostgreSQL is an advanced Object-Relational database management system" \
    DESCRIPTION="PostgreSQL is an advanced Object-Relational database management system (DBMS). \
The image contains the client and server programs that you'll need to \
create, run, maintain and access a PostgreSQL DBMS server." \
    PG_VERSION=16

LABEL summary="$SUMMARY" \
      description="$DESCRIPTION" \
      io.k8s.description="$DESCRIPTION" \
      io.k8s.display-name="PostgreSQL 16 with Patroni" \
      io.openshift.expose-services="5432:postgresql" \
      io.openshift.tags="database,postgresql,patroni,ha,postgresql16" \
      name="rhel8/postgresql-16-patroni" \
      version="1"

EXPOSE 5432

####################################################################################################
# Install base packages
RUN dnf install -y \
        python3 python3-pip \
        iproute procps curl tar \
        gcc python3-devel libffi-devel openssl-devel make \
        haproxy \
    && dnf clean all

# Install EPEL
RUN curl -O https://dl.fedoraproject.org/pub/epel/epel-release-latest-8.noarch.rpm && \
    dnf install -y ./epel-release-latest-8.noarch.rpm && \
    rm -f epel-release-latest-8.noarch.rpm && \
    dnf clean all

####################################################################################################
# Install Patroni
RUN pip3 install --upgrade pip setuptools wheel && \
    pip3 install --no-cache-dir 'patroni[psycopg2-binary,etcd]'

####################################################################################################
# Install etcd
RUN curl -LO https://github.com/etcd-io/etcd/releases/download/v3.5.13/etcd-v3.5.13-linux-amd64.tar.gz && \
    tar -xvf etcd-v3.5.13-linux-amd64.tar.gz && \
    mv etcd-v3.5.13-linux-amd64/etcd* /usr/local/bin/ && \
    rm -rf etcd-v3.5.13-linux-amd64*

####################################################################################################
# Create Patroni user
RUN useradd -ms /bin/bash patroni

USER patroni
WORKDIR /home/patroni

####################################################################################################
# Default command
CMD ["sleep", "infinity"]
