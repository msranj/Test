


# The **Get-NetAdapter** cmdlet gets the basic network adapter properties. By default only visible adapters are returned.
 #get help for Get-NetAdapter cmdlet
 get-help Get-NetAdapter -detailed

 #get network related information and group by status
Get-NetAdapter -IncludeHidden | Group-Object -Property Status

 #get network related information and sort by status                                                  
Get-NetAdapter -IncludeHidden | sort-Object -Property Status | Format-Table -AutoSize

                                                             
                                                             
                                                             
