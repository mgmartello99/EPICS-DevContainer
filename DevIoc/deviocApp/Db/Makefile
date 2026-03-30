TOP=../..
include $(TOP)/configure/CONFIG
#----------------------------------------
#  ADD MACRO DEFINITIONS AFTER THIS LINE

#----------------------------------------------------
# Create and install (or just install) into <top>/db
# databases, templates, substitutions like this
#DB += xxx.db

#----------------------------------------------------
# If <anyname>.db template is not named <anyname>*.template add
# <anyname>_template = <templatename>


DB += database.db
DB += database_FC.db
DB += database_PID_MM.db
DB += database_PID_epid.db

DB += Costanti.db
DB += FromCurrent.db
DB += FromMagnField.db
DB += FromMass.db
DB += Parametri_utente.db
DB += Calc_comuni.db



DB += Test.substitutions
#DB += Test_PID.substitutions

include $(TOP)/configure/RULES
#----------------------------------------
#  ADD RULES AFTER THIS LINE

