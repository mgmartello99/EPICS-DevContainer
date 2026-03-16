#!/bin/bash
 
mkdir DevIoc
cd DevIoc
 
makeBaseApp.pl -t ioc devioc
printf "\n" | makeBaseApp.pl -i -t ioc devioc
printf "\n"
cp /workspace/myconf.conf /workspace/DevIoc/
cd DevIoc
epicsmng makemodules -j5 -t -v myconf.conf
epicsmng configureioc myconf.conf
make distclean
make

cd iocBoot
mkdir autosave && cd autosave
mkdir saved

cd ../devioc
chmod u+x st.cmd
