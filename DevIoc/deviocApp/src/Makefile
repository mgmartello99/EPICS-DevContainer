TOP=../..

include $(TOP)/configure/CONFIG
#----------------------------------------
#  ADD MACRO DEFINITIONS AFTER THIS LINE
#=============================

#=============================
# Build the IOC application

PROD_IOC = devioc
# devioc.dbd will be created and installed
DBD += devioc.dbd

# devioc.dbd will be made up from these files:
devioc_DBD += base.dbd

# Include dbd files from all support applications:
#devioc_DBD += xxx.dbd
devioc_DBD += asyn.dbd
devioc_DBD += drvAsynIPPort.dbd
devioc_DBD += drvAsynSerialPort.dbd
devioc_DBD += asSupport.dbd
devioc_DBD += std.dbd

# Add all the support libraries needed by this IOC
#devioc_LIBS += xxx
devioc_LIBS += seq
devioc_LIBS += asyn
devioc_LIBS += autosave
devioc_LIBS += std
devioc_LIBS += pv

# devioc_registerRecordDeviceDriver.cpp derives from devioc.dbd
devioc_SRCS += devioc_registerRecordDeviceDriver.cpp

# Build the main IOC entry point on workstation OSs.
devioc_SRCS_DEFAULT += deviocMain.cpp
devioc_SRCS_vxWorks += -nil-

# Add support from base/src/vxWorks if needed
#devioc_OBJS_vxWorks += $(EPICS_BASE_BIN)/vxComLibrary

# Finally link to the EPICS Base libraries
devioc_LIBS += $(EPICS_BASE_IOC_LIBS)

#===========================

include $(TOP)/configure/RULES
#----------------------------------------
#  ADD RULES AFTER THIS LINE

