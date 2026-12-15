epicsEnvSet ("PYTHONDONTWRITEBYTECODE" , "1")

epicsEnvSet ("IOCNAME", "ioc09-superv")

# Directory name for the autosave files
epicsEnvSet ("IOCDIR", "superv")

require superv
require autosave
require recsync
require iocstats
require linstat

# iocStats database

dbLoadRecords("$(iocstats_DB)/iocAdminSoft-freia-proc-limited.db","IOC=$(IOCNAME)")
dbLoadRecords("$(linstat_DB)linStatProc.db" ,"IOC=$(IOCNAME)")

iocshLoad("$(superv_DIR)/superv-common.iocsh")


#devSnmpSetParam("DebugLevel",10)

# HOST_1 (freia-srv1)
iocshLoad("$(superv_DIR)/computer-2p.iocsh","IP_ADDR=192.168.10.60,P=Ctrl-freiaSrv1,PART1=disk-root,PART2=disk-data1,CH2=7,PASSIVEPOLLMSECS=10000")

# HOST_2 (centos-srv1)
iocshLoad("$(superv_DIR)/computer-3p.iocsh","IP_ADDR=192.168.10.62,P=Ctrl-centosSrv1,PART1=disk-root,PART2=disk-boot,PART3=disk-data1,PASSIVEPOLLMSECS=10000")

# HOST_3 (freia-arcapl1)
iocshLoad("$(superv_DIR)/computer-2p.iocsh","IP_ADDR=130.238.200.137,P=Ctrl-arcApl1,PART1=disk-root,PART2=disk-data1,PASSIVEPOLLMSECS=10000")

# HOST_4 (centos7-dm)
iocshLoad("$(superv_DIR)/computer-2p.iocsh","IP_ADDR=192.168.10.107,P=Ctrl-centos7DM,PART1=disk-root,PART2=disk-boot,PASSIVEPOLLMSECS=10000")

# HOST_5 (freia-ub3.physics.uu.se)
iocshLoad("$(superv_DIR)/computer-2p.iocsh","IP_ADDR=192.168.10.72,P=Ctrl-freiaUb3,PART1=disk-root,PART2=disk-boot,PASSIVEPOLLMSECS=10000")

# HOST_6 (freia.physics.uu.se)
iocshLoad("$(superv_DIR)/computer-1p.iocsh","IP_ADDR=130.238.4.140,P=Ctrl-freia,PART1=disk-root,PASSIVEPOLLMSECS=10000")

# HOST_7 (centos-srv2)
iocshLoad("$(superv_DIR)/computer-3p.iocsh","IP_ADDR=192.168.10.70,P=Ctrl-centosSrv2,PART1=disk-root,PART2=disk-boot,PART3=disk-home,PASSIVEPOLLMSECS=10000")

# HOST_8 (nuc-04)
iocshLoad("$(superv_DIR)/computer-2p.iocsh","IP_ADDR=192.168.10.118,P=Ctrl-nuc04,PART1=disk-root,PART2=disk-boot,PASSIVEPOLLMSECS=10000")

# HOST_9 (freia-cons2)
iocshLoad("$(superv_DIR)/computer-3p.iocsh","IP_ADDR=192.168.10.114,P=Ctrl-freiaCons2,PART1=disk-root,PART2=disk-boot,PART3=disk-home,PASSIVEPOLLMSECS=10000")

# HOST_10 (nuc-07)
iocshLoad("$(superv_DIR)/computer-3p.iocsh","IP_ADDR=192.168.10.126,P=Ctrl-nuc07,PART1=disk-root,PART2=disk-boot,PART3=disk-home,PASSIVEPOLLMSECS=10000")

# HOST_11 (oldpc-01)
iocshLoad("$(superv_DIR)/computer-2p.iocsh","IP_ADDR=192.168.10.204,P=Ctrl-oldpc01,PART1=disk-root,PART2=disk-boot,PASSIVEPOLLMSECS=10000")

# HOST_12 (oldpc-02)
iocshLoad("$(superv_DIR)/computer-1p.iocsh","IP_ADDR=192.168.10.205,P=Ctrl-oldpc02,PART1=disk-root,PASSIVEPOLLMSECS=10000")

# HOST_13 (freia-dbwr.physics.uu.se)
iocshLoad("$(superv_DIR)/computer-2p.iocsh","IP_ADDR=130.238.200.135,P=Ctrl-freiaDbwr,PART1=disk-root,PART2=disk-boot,PASSIVEPOLLMSECS=10000")

# HOST_14 (vsr01.freia.local)
iocshLoad("$(superv_DIR)/computer-1p.iocsh","IP_ADDR=192.168.10.102,P=Ctrl-vsrv01,PART1=disk-root,PASSIVEPOLLMSECS=10000")

# HOST_15 (freia-srv2)
iocshLoad("$(superv_DIR)/computer-3p.iocsh","IP_ADDR=192.168.10.61,P=Ctrl-freiaSrv2,PART1=disk-root,CH1=6,PART2=disk-boot,CH2=34,PART3=disk-boot_efi,CH3=36,PASSIVEPOLLMSECS=10000")

# HOST_16 (freia-arcapl2.physics.uu.se)
iocshLoad("$(superv_DIR)/computer-2p.iocsh","IP_ADDR=130.238.200.143,P=Ctrl-arcApl2,PART1=disk-root,PART2=disk-data1,PASSIVEPOLLMSECS=10000")

# HOST_17 (phoebus-srv)
iocshLoad("$(superv_DIR)/computer-3p.iocsh","IP_ADDR=192.168.10.90,P=Ctrl-phoebusSrv,PART1=disk-root,PART2=disk-boot,PART3=disk-home,PASSIVEPOLLMSECS=10000")
iocshLoad("$(superv_DIR)/computer-2p.iocsh","IP_ADDR=192.168.10.89,P=Ctrl-phoebusSrv1,PART1=disk-root,PART2=disk-boot,PASSIVEPOLLMSECS=10000")

# HOST_18 (oldpc-04)
iocshLoad("$(superv_DIR)/computer-2p.iocsh","IP_ADDR=192.168.10.207,P=Ctrl-oldpc04,PART1=disk-root,PART2=disk-boot,PASSIVEPOLLMSECS=10000")

# HOST_19 (freia-ub2.freia.local)
iocshLoad("$(superv_DIR)/computer-3p.iocsh","IP_ADDR=192.168.10.108,P=Ctrl-freiaUb2,PART1=disk-root,PART2=disk-boot,PART3=disk-home,PASSIVEPOLLMSECS=10000")

# HOST_20 (nuc-11)
iocshLoad("$(superv_DIR)/computer-3p.iocsh","IP_ADDR=192.168.10.130,P=Ctrl-nuc11,PART1=disk-root,PART2=disk-boot,PART3=disk-boot_efi,PASSIVEPOLLMSECS=10000")

# HOST_21 (nuc-12)
iocshLoad("$(superv_DIR)/computer-3p.iocsh","IP_ADDR=192.168.10.132,P=Ctrl-nuc12,PART1=disk-root,PART2=disk-boot,PART3=disk-boot_efi,PASSIVEPOLLMSECS=10000")

# HOST_22 (freia-olog.physics.uu.se)
iocshLoad("$(superv_DIR)/computer-2p.iocsh","IP_ADDR=130.238.147.164,P=Ctrl-freiaOlog,PART1=disk-root,PART2=disk-boot,PASSIVEPOLLMSECS=10000")

# HOST_23 (freia-arcapl3)
#iocshLoad("$(superv_DIR)/computer-3p.iocsh","IP_ADDR=130.238.200.147,P=Ctrl-arcApl3,PART1=disk-root,PART2=disk-boot,PART3=disk-data,PASSIVEPOLLMSECS=10000")

# HOST_24 (ubuntu-srv1)
iocshLoad("$(superv_DIR)/computer-3p.iocsh","IP_ADDR=192.168.10.64,P=Ctrl-ubuntuSrv1,PART1=disk-root,PART2=disk-boot,PART3=disk-data1,PASSIVEPOLLMSECS=10000")

# HOST_25 (nuc-13)
iocshLoad("$(superv_DIR)/computer-3p.iocsh","IP_ADDR=192.168.10.111,P=Ctrl-nuc13,PART1=disk-root,PART2=disk-boot,PART3=disk-boot_efi,PASSIVEPOLLMSECS=10000")

# Tomcat monitoring
iocshLoad("$(superv_DIR)/tomcat-mon.iocsh", "IP_ADDR=http://freia-dbwr.physics.uu.se:8080,P=Ctrl-freiaDbwr:tomcat-,PDEV=dbwr")
iocshLoad("$(superv_DIR)/tomcat-mon.iocsh", "IP_ADDR=http://freia.physics.uu.se:8080,P=Ctrl-freia:tomcat-,PDEV=freia")
iocshLoad("$(superv_DIR)/tomcat-mon.iocsh", "IP_ADDR=http://freia-arcapl1.physics.uu.se:17665,P=Ctrl-arcApl1:mgmt-,PDEV=mgmt1")
iocshLoad("$(superv_DIR)/tomcat-mon.iocsh", "IP_ADDR=http://freia-arcapl1.physics.uu.se:17666,P=Ctrl-arcApl1:engine-,PDEV=engine1")
iocshLoad("$(superv_DIR)/tomcat-mon.iocsh", "IP_ADDR=http://freia-arcapl1.physics.uu.se:17667,P=Ctrl-arcApl1:etl-,PDEV=etl1")
iocshLoad("$(superv_DIR)/tomcat-mon.iocsh", "IP_ADDR=http://freia-arcapl1.physics.uu.se:17668,P=Ctrl-arcApl1:retrieval-,PDEV=retrieval1")
iocshLoad("$(superv_DIR)/tomcat-mon.iocsh", "IP_ADDR=http://freia-arcapl2.physics.uu.se:17665,P=Ctrl-arcApl2:mgmt-,PDEV=mgmt2")
iocshLoad("$(superv_DIR)/tomcat-mon.iocsh", "IP_ADDR=http://freia-arcapl2.physics.uu.se:17666,P=Ctrl-arcApl2:engine-,PDEV=engine2")
iocshLoad("$(superv_DIR)/tomcat-mon.iocsh", "IP_ADDR=http://freia-arcapl2.physics.uu.se:17667,P=Ctrl-arcApl2:etl-,PDEV=etl2")
iocshLoad("$(superv_DIR)/tomcat-mon.iocsh", "IP_ADDR=http://freia-arcapl2.physics.uu.se:17668,P=Ctrl-arcApl2:retrieval-,PDEV=retrieval2")
#iocshLoad("$(superv_DIR)/tomcat-mon.iocsh", "IP_ADDR=http://freia-arcapl3.physics.uu.se:17665,P=Ctrl-arcApl3:mgmt-,PDEV=mgmt3")
#iocshLoad("$(superv_DIR)/tomcat-mon.iocsh", "IP_ADDR=http://freia-arcapl3.physics.uu.se:17666,P=Ctrl-arcApl3:engine-,PDEV=engine3")
#iocshLoad("$(superv_DIR)/tomcat-mon.iocsh", "IP_ADDR=http://freia-arcapl3.physics.uu.se:17667,P=Ctrl-arcApl3:etl-,PDEV=etl3")
#iocshLoad("$(superv_DIR)/tomcat-mon.iocsh", "IP_ADDR=http://freia-arcapl3.physics.uu.se:17668,P=Ctrl-arcApl3:retrieval-,PDEV=retrieval3")

# Archiver Appliance monitoring
iocshLoad("$(superv_DIR)/aa-metrics.iocsh", "IP_ADDR=http://freia-arcapl1.physics.uu.se:17665/mgmt/bpl/getApplianceMetrics,P=Ctrl-arcApl1:aa-metrics:,PDEV=aa1mon")
iocshLoad("$(superv_DIR)/aa-metrics.iocsh", "IP_ADDR=http://freia-arcapl2.physics.uu.se:17665/mgmt/bpl/getApplianceMetrics,P=Ctrl-arcApl2:aa-metrics:,PDEV=aa2mon")
#iocshLoad("$(superv_DIR)/aa-metrics.iocsh", "IP_ADDR=http://freia-arcapl3.physics.uu.se:17665/mgmt/bpl/getApplianceMetrics,P=Ctrl-arcApl3:aa-metrics:,PDEV=aa3mon")
iocshLoad("$(superv_DIR)/aa-metrics.iocsh", "IP_ADDR=http://192.168.10.207:17665/mgmt/bpl/getApplianceMetrics,P=Ctrl-oldpc04:aa-metrics:,PDEV=aaoldpcmon")

iocshLoad("$(autosave_DIR)/autosave.iocsh", "AS_TOP=/opt/epics/autosave,IOCNAME=$(IOCNAME)")
iocshLoad("$(recsync_DIR)/recsync.iocsh", "IOCNAME=$(IOCNAME)")

