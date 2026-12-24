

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


# 2 Find hard drive, SSD and NVMe serial numbers
Get-CimInstance -ClassName Win32_DiskDrive | Select-Object Index, Model, SerialNumber







                                                                                                                       
                                                             






















