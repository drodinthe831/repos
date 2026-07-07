#######################################################################;
# Project           : Database Inventory Script                       #;
#                                                                     #;   
# Program name      : db_maint_inventory.ps1                          #;
#                                                                     #;  
# Author            : Dave Rodriguez                                  #;
#                                                                     #;
# Date created      : 20240404                                        #;
#                                                                     #;
# Purpose           : Database Inventory Version Report               #;
#                                                                     #;
# Revision History  :                                                 #;
#                                                                     #;
# Date      Author      Ref Revision Description                      #;
# 20241227  D.Rodriguez 8   Add Writes for each database              #;
# 20241219  D.Rodriguez 7   Added history table                       #;
# 20241112  D.Rodriguez 6   Add login server info.                    #;
# 20240414  D.Rodriguez 5   Added EncryptionEnabled to extract.       #;
# 20240404  D.Rodriguez 4   Revising for dev                          #;
# 20220707  D.Rodriguez 3   ADDED DLI                                 #;
# 20191112  D.Rodriguez 1   PULL DB INFO                              #;
# 20191226  D.Rodriguez 2   UPDATED DRIVE FIELDS                      #;  
#                                                                     #;    
#######################################################################;



#################################  CLEAR TEMP FILES  #################################
Clear
Remove-Item 'C:\dbInventory\Output\*' -Include '*.csv'

#################################    DECLARATIONS    #################################
$dbServers = get-content 'C:\dbInventory\Input\db_servers_mssql.txt' | Sort-Object
$dbDate    = get-date    -Format "yyyyMMdd"
$host.PrivateData.ErrorBackgroundColor = "DarkCyan"
$host.PrivateData.ErrorForegroundColor = "Yellow"

$cred = [System.Security.Principal.WindowsIdentity]::GetCurrent().Name
Write-Output $cred
$continue = Read-Host -Prompt "Continue with current logged in user [y/n]"

$dbUser  = $cred
$MyUserName = $cred 

#$MyPassword = get-content C:\dbInventory\Input\Passwords\pw.txt 
#$MyEncrypted = convertto-securestring -String $MyPassword

$MyEncrypted = Read-Host -Prompt 'Enter a Password'  -AsSecureString 

$MyCredential = New-Object -TypeName System.Management.Automation.PSCredential -ArgumentList $MyUserName,$MyEncrypted

clear

######################################################################################
#################################  PULL DB INSTANCE  #################################    
######################################################################################
FOREACH ( $dbInst in $dbServers ) {

    $dbHost = $dbInst.Split("\")
    $dbPort = $dbInst.Split(",")

    If (!$dbPort[1]) { $dbPort = 1433 } else { $dbPort = $dbPort[1] }  
    write-host "PORT: " $dbPort

    ##$dbSid  =  ((Get-ADComputer -Identity $dbServer[0]).SID).ToString()

    WRITE-HOST "CHECKING HOST: " $dbInst

    if ( (Test-NetConnection -ComputerName $dbHost[0] -Port $dbport).TcpTestSucceeded -like 'True' ) {

	    If (!$dbPort[1]) { $dbPort = 1433 } else { $dbInst = $dbHost[0] + "\" + $dbHost[1] }  

        write-host "Reachable: " $dbHost[0].ToUpper() -background "GREEN" -foreground "BLACK"

            ###############################################################	
            ####################### CHECKING SQL LOGIN ####################		
            ###############################################################	
        try {
            WRITE-HOST "Checking SQL LOGIN: " $dbInst.ToUpper() ##Issue checking if part of a group
            $dbLogin = (Get-SqlLogin -ServerInstance $dbInst -TrustServerCertificate -Encrypt Optional -LoginName "POM\SQL-DBA" -HasAccess -ErrorAction Stop).HasAccess
            Write-Host "Login Valid: " $dbInst.ToUpper()  -background "GREEN" -foreground "BLACK"   
                }        
                catch { 
                        write-host "INVALID DB LOGIN:" $dbHost[0].ToUpper() "," $dbUser -background "RED" -foreground "BLACK" 
                        }

                    ########################################################################	
                    ################# PULL GUID INFO TO INSERT AS SERVER KEY ###############
                    ########################################################################	
                try {
                    WRITE-HOST "PULLING NET ADAPTER: " $dbHost[0].ToUpper()
                    $dbGUID = Get-WmiObject Win32_NetworkAdapter -Filter "NetEnabled = 'True'" -ComputerName $dbHost[0] -Credential $MyCredential 
                    WRITE-HOST "CHECKED NET ADAPTER: " $dbHost[0].ToUpper() -background "GREEN" -foreground "BLACK"   
                        }
                        catch { 
                                Get-WmiObject Win32_NetworkAdapter -Filter "NetEnabled = 'True'" -ComputerName $dbHost[0] -Credential $MyCredential 
                                write-host "NET ADAPTER QUERY INVALID:" $dbHost[0].ToUpper() -background "RED" -foreground "BLACK" 
                                }
                    ########################################################################	             
                    ########## PULL SERVICE BROKER UNIQUE ID TO DISTIGUISH INSTANCE ########           
                    ########################################################################	
                try {
                    WRITE-HOST "PULLING DB UID: " $dbHost[0].ToUpper()
                    $dbID = Invoke-Sqlcmd -ServerInstance $dbInst -TrustServerCertificate -Encrypt Optional -query "SELECT [service_broker_guid] FROM sys.databases WHERE [name] = N'msdb';" 
                    WRITE-HOST "PULLING DB UID SUCCESSFUL: " $dbHost[0].ToUpper() -background "GREEN" -foreground "BLACK"   
                        }
                        catch { 
                                write-host "UNABLE TO PULL DB UID:" $dbHost[0].ToUpper() "," $dbUser -background "RED" -foreground "BLACK" 
                                }

                    ########################################################################	
                    ################# RETRIEVE SERVER DISK INFORMATION #####################
                    ########################################################################	            
                    WRITE-HOST "PULLING DRIVE INFO: " $dbHost[0].ToUpper()
                try {
                    Get-WmiObject  -Class win32_logicaldisk -ComputerName $dbHost[0] -Credential $MyCredential | select-object @{Expression={$dbDate};Label="PullDate"}, @{Expression={$dbGUID.GUID.Substring(1,36)};Label="GUID"}, Name,  MediaType, Description, VolumeName, VolumeSerialNumber, QuotasDisabled, VolumeDirty, Compressed, FileSystem, Size, FreeSpace | Where-Object {$_.MediaType -Gt 11} | Export-Csv 'C:\dbInventory\Output\db_inv_drv_out.csv' -Append
                    $drive = Get-WmiObject  -Class win32_logicaldisk -ComputerName $dbHost[0] -Credential $MyCredential | select-object @{Expression={$dbDate};Label="PullDate"}, @{Expression={$dbGUID.GUID.Substring(1,36)};Label="GUID"}, Name,  MediaType, Description, VolumeName, VolumeSerialNumber, QuotasDisabled, VolumeDirty, Compressed, FileSystem, Size, FreeSpace | Where-Object {$_.MediaType -Gt 11}
                    WRITE-HOST "PULLED DRIVE INFO: " $dbHost[0].ToUpper() -background "GREEN" -foreground "BLACK"   
                        }
                        catch { 
                                write-host "RETRIEVE DISK INFORMATION:" $dbHost[0].ToUpper() -background "RED" -foreground "BLACK" 
                                }

                    ########################################################################	
                    ######################## RETRIEVE DB INFORMATION #######################	
                    ########################################################################	
                try {           
                    WRITE-HOST "PULLING DB INSTANCE INFO: " $dbInst.ToUpper()
                    Get-SqlInstance -ServerInstance $dbInst -Encrypt Optional -TrustServerCertificate | Select-Object @{Expression={$dbDate};Label="PullDate"}, @{Expression={$dbGUID.GUID.Substring(1,36)};Label="GUID"}, @{Expression={$dbID.service_broker_guid};Label="InstGuid"}, @{Expression={$_.NetName.ToUpper()};Label="ComputerName"}, @{Expression={$_.DisplayName.ToUpper()};Label="Instance"}, VersionString,  Edition, Processors, ResourceLastUpdateDateTime, Platform, OSVersion, @{Expression={$_.PhysicalMemory+0};Label="PhysicalMemory"} | Export-Csv 'C:\dbInventory\Output\db_inv_inst_out.csv' -Append
                    #Not sure why I have this going into a variable. 
                    #$sqlinst = Get-SqlInstance -ServerInstance $dbInst -Encrypt Optional -TrustServerCertificate | Select-Object @{Expression={$dbDate};Label="PullDate"}, @{Expression={$dbGUID.GUID.Substring(1,36)};Label="GUID"}, @{Expression={$dbID.service_broker_guid};Label="SID"}, @{Expression={$_.NetName.ToUpper()};Label="ComputerName"}, @{Expression={$_.DisplayName.ToUpper()};Label="Instance"}, VersionString,  Edition, Processors, ResourceLastUpdateDateTime, Platform, OSVersion, @{Expression={$_.PhysicalMemory+0};Label="PhysicalMemory"}
                    
                    WRITE-HOST "PULLING DB INFO: " $dbInst.ToUpper()
                    Get-Sqldatabase -ServerInstance $dbInst -Encrypt Optional -TrustServerCertificate | Select-Object @{Expression={$dbDate};Label="PullDate"}, @{Expression={$dbID.service_broker_guid};Label="InstGuid"}, Name, CreateDate, Owner, PrimaryFilePath, RecoveryModel, LastBackupDate, Size, DataSpaceUsage, SpaceAvailable, Status,EncryptionEnabled, ID, DatabaseGuid | Sort-Object ID  | Export-Csv 'C:\dbInventory\Output\db_inv_dbs_out.csv' -Append
                    #Not sure why I have this going into a variable. 
                    #$sqldb = Get-Sqldatabase -ServerInstance $dbInst -Encrypt Optional -TrustServerCertificate | Select-Object @{Expression={$dbDate};Label="PullDate"}, @{Expression={$dbID.service_broker_guid};Label="SID"}, Name, CreateDate, Owner, PrimaryFilePath, RecoveryModel, LastBackupDate, Size, DataSpaceUsage, SpaceAvailable, Status, ID, DatabaseGuid | Sort-Object ID
                    
                    WRITE-HOST "PULLING DB LOGIN: " $dbInst.ToUpper()
                    #Pull login info
                    Get-sqllogin -ServerInstance $dbInst -Encrypt Optional -TrustServerCertificate | Select-Object @{Expression={$dbDate};Label="PullDate"},  @{Expression={$_.Name};Label="Login"}, CreateDate, DateLastModified, HasAccess, @{Expression={$_.ID};Label="LoginID"}, IsDisabled, IsLocked, IsPasswordExpired, IsSystemObject, LoginType, PasswordExpirationEnabled,WindowsLoginAccessType,PasswordPolicyEnforce, @{Expression={$dbID.service_broker_guid};Label="InstGuid"} | Sort-Object ID  | Export-Csv 'C:\dbInventory\Output\db_inv_login_out.csv' -Append
                    
                    WRITE-HOST "PULLING DB BACKUP HISTORY: " $dbInst.ToUpper()
                    Get-SqlBackupHistory -ServerInstance $dbInst -Encrypt Optional -TrustServerCertificate | Select-Object @{Expression={$dbDate};Label="PullDate"}, @{Expression={$_.BackupSetType};Label="SetType"}, @{Expression={$_.BackupStartDate};Label="StartDate"},@{Expression={$_.BackupFinishDate};Label="FinishDate"}, @{Expression={$_.BackupExpirationDate};Label="ExpirationDate"}, @{Expression={$_.DatabaseName};Label="DBName"},ServerName,MachineName,UserName,BackupSetGuid, @{Expression={$_.DatabaseGuid};Label="DBGuid"}  | Sort-Object ID  | Export-Csv 'C:\dbInventory\Output\db_dbbkhst_out.csv' -Append
                    
                    ###### QUERY TEST #####
                    WRITE-HOST "PULLING DB Access Rights: " $dbInst.ToUpper()
                    ##Invoke-Sqlcmd -ServerInstance dev-sql2022 -Encrypt Optional -TrustServerCertificate -database dbawrk -query "exec dbo.sp_expt_db_access;" | Export-Csv 'C:\dbInventory\Output\db_inv_access_out.csv' -Append
                    Invoke-Sqlcmd -ServerInstance $dbInst -Encrypt Optional -TrustServerCertificate -database dbawrk -query "exec dbo.sp_expt_db_access;" | Export-Csv 'C:\dbInventory\Output\db_inv_access_out.csv' -Append

                    ###### QUERY TEST #####
                    #Invoke-Sqlcmd -ServerInstance $dbInst -Encrypt Optional -TrustServerCertificate -query "SELECT [service_broker_guid] FROM sys.databases WHERE [name] = N'msdb';" 
                   
                    WRITE-HOST "PULLING DB INFO: " $dbInst.ToUpper() -background "GREEN" -foreground "BLACK" 
                        }
                        catch { 
                                write-host "UNABLE TO PULL DB INFO:" $dbHost[0].ToUpper() -background "RED" -foreground "BLACK" 
                                }
            }
}
