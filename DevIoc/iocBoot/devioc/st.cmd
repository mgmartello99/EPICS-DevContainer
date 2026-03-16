#!../../bin/linux-x86_64/devioc

#- You may have to change devioc to something else
#- everywhere it appears in this file

< envPaths

cd "${TOP}"

## Register all support components
dbLoadDatabase "dbd/devioc.dbd"
devioc_registerRecordDeviceDriver pdbbase


## Autosave settings. Set files' path.
set_requestfile_path("${TOP}/iocBoot/${IOC}/autosave/")
set_savefile_path("${TOP}/iocBoot/${IOC}/autosave/saved")

## Save_restoreSet_status_prefix(”$(IOC):”)
save_restoreSet_DatedBackupFiles(1)
save_restoreSet_NumSeqFiles(3)
save_restoreSet_SeqPeriodInSeconds(600)
save_restoreSet_RetrySeconds(60)
save_restoreSet_CAReconnect(1)
save_restoreSet_CallbackTimeout(-1)

## Load record instances
#dbLoadRecords("db/devioc.db","user=root")

cd "${TOP}/iocBoot/${IOC}"

#dbLoadRecords("../../db/database.db")
#-----PID-----
#dbLoadRecords("../../db/database_PID_epid.db")
#dbLoadRecords("../../db/database_PID_MM.db")

#-----Integratore-----
#dbLoadTemplate("../../db/Test.substitutions") #INTEGRATOR
#dbLoadTemplate("../../db/Test_PID.substitutions") #INTEGRATOR

#-----Foglio calcolo------

dbLoadRecords("../../db/Costanti.db", "PREFIX=Phy, PREFIX2=Hrdw, PREFIX3=Math")
dbLoadRecords("../../db/Parametri_utente.db", "PREFIX=User")
dbLoadRecords("../../db/FromMass.db", "PREFIX=Mass, PREFIX_U=User, PREFIX_M=Math, PREFIX_WF=Hrdw, PREFIX_P=Phy")
dbLoadRecords("../../db/FromCurrent.db", "PREFIX=Curr, PREFIX_M=Math, PREFIX_U=User, PREFIX_P=Phy, PREFIX_WF=Hrdw, PREFIX_MS=Mass")
dbLoadRecords("../../db/FromMagnField.db", "PREFIX=Magn, PREFIX_M=Math, PREFIX_U=User, PREFIX_P=Phy, PREFIX_WF=Hrdw, PREFIX_MS=Mass")


## Load the saved value.
set_pass1_restoreFile("rebootConfig.sav")

iocInit()

## Read the variable to save or load.
makeAutosaveFileFromDbInfo("autosave/rebootConfig.req", "To_be_saved")
create_monitor_set("rebootConfig.req", 10)

## Start any sequence programs
#seq sncxxx,"user=root"
