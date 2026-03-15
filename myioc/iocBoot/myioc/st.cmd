#!../../bin/linux-aarch64/myioc

#- You may have to change myioc to something else
#- everywhere it appears in this file

< envPaths

cd "${TOP}"

## Register all support components
dbLoadDatabase "dbd/myioc.dbd"
myioc_registerRecordDeviceDriver pdbbase

## Load record instances
#dbLoadRecords("db/myioc.db","user=root")

cd "${TOP}/iocBoot/${IOC}"
iocInit

## Start any sequence programs
#seq sncxxx,"user=root"
