

# 1. IP Address & Adapter Info

        # The **Get-NetAdapter** cmdlet gets the basic network adapter properties. By default only visible adapters are returned.
        # To list network adapters in PowerShell, run Get-NetAdapter. It displays interface names, connection state, MAC addresses and link speeds:
         get-help Get-NetAdapter -detailed

        #get network related information and group by status
        Get-NetAdapter -IncludeHidden | Group-Object -Property Status

        #get network related information and sort by status                                                  
        Get-NetAdapter -IncludeHidden | sort-Object -Property Status | Format-Table -AutoSize

        # View IP configuration
        get-netIPconfiguration | Format-Table -Wrap | out-gridview


#2. Test-NetConnection
# Test-NetConnection host -Port 443 tells you whether a specific port is reachable
test-netconnection google.com -Port 443

# get-netipaddress 
# provides comprehensive information about both IPv4 and IPv6 addresses for all network adapters
get-netipaddress | Format-Table -AutoSize









# Hardware details

#  Find hard drive, SSD and NVMe serial numbers
Get-CimInstance -ClassName Win32_DiskDrive | Select-Object Index, Model, SerialNumber
#3 Find RAM serial numbers
Get-CimInstance -ClassName Win32_PhysicalMemory | Select-Object DeviceLocator, Manufacturer, PartNumber, SerialNumber

# Find the motherboard serial number
Get-CimInstance -ClassName Win32_BaseBoard | Select-Object Manufacturer, Product, SerialNumber

# Find CD/DVD drive serial numbers
Get-CimInstance -ClassName Win32_CDROMDrive | Select-Object Drive, Name, Manufacturer, MediaType, SerialNumber

# MAC addresses
Get-NetAdapter | Select-Object Name, MacAddress

# Disabled adapters
Get-NetAdapter -IncludeHidden | Where-Object Status -eq 'Disabled'


                                                                                                                       
                                                             






















