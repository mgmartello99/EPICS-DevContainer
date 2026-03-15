# Usa AlmaLinux come base
FROM almalinux:9

#General update
RUN dnf update -y

# Installazione dipendenze di sistema
RUN dnf install -y epel-release && \
 dnf groupinstall "Development Tools" -y && \
 dnf install -y perl-core -y && \
 dnf install nano -y && \
 dnf install -y gcc-c++ make git readline-devel ncurses-devel python3-devel perl-devel wget && \
 dnf install re2c -y

RUN dnf config-manager --set-enabled crb
RUN dnf install -y libtirpc-devel && \
 dnf install -y rpcgen

RUN wget https://epics-controls.org/download/base/base-7.0.8.tar.gz
RUN tar xvfz base-7.0.8.tar.gz
RUN rm base-7.0.8.tar.gz
RUN mkdir /opt/epics/
RUN mv base-7.0.8 /opt/epics/
RUN cd /opt/epics/base-7.0.8/ && make

ENV alias ll='ls -l --color=auto'
ENV export USER=epics
ENV export LOGNAME=epics
ENV USER=root

ENV EPICS_BASE=/opt/epics/base-7.0.8
RUN echo "export EPICS_BASE=/opt/epics/base-7.0.8" > /etc/profile.d/epics.sh && \
    echo "export EPICS_HOST_ARCH=\$($EPICS_BASE/startup/EpicsHostArch)" >> /etc/profile.d/epics.sh && \
    echo 'export PATH=$EPICS_BASE/bin/$EPICS_HOST_ARCH:$PATH' >> /etc/profile.d/epics.sh



WORKDIR /opt/epics/
RUN git clone https://github.com/darcato/epicsmng.git 
WORKDIR /opt/epics/epicsmng/

##Correzione modulo sncseq
RUN sed -i '/^function compile_sncseq {/,/^};/s/^/#/' epicsmng
RUN ./install.sh 
WORKDIR /etc/epicsmng/

RUN sed -i '/^sncseq_url=/c\sncseq_url="https://github.com/epics-modules/sequencer.git"' default.settings

##Aggiunta modulo std
RUN printf "\n\
\n\
std_url=\"https://github.com/epics-modules/std.git\"\n\
std_requires=\"base sncseq asyn\"\n\
std_optionals=\"\"\n\
std_dbd=\"std.dbd\"\n\
std_libs=\"std seq pv\"\n" >> default.settings

##Correzione modulo Ipac
RUN sed -i '/^ipac_dbd=/c\ipac_dbd="drvIpac.dbd"' default.settings
RUN sed -i '/^ipac_libs=/c\ipac_libs="Ipac"' default.settings

WORKDIR /opt/epics/
RUN mkdir myioc
WORKDIR /opt/epics/myioc

RUN dnf clean all && \
    rm -rf /var/cache/dnf


WORKDIR /root
CMD ["/bin/bash"]

#RUN makeBaseApp.pl -t ioc myioc
#RUN makeBaseApp.pl -i -t ioc myioc






