#Show Version of Powershell
#OK
$version=[PSCustomObject]@{ Name  = "PSVersion"
   Value = $PSVersionTable.PSVersion}


#showDisk
$showDisk = Get-Disk |
Select-Object FriendlyName,
@{Name="Total Size GB"; Expression={[math]::Round($_.Size / 1GB, 1)}}


#Get heaviest processes
   function Consume {

Get-Process |
            Select-Object Name, 
                          CPU, 
                          @{Name="Ram"; Expression={[math]::Round($_.WS / 1GB, 2)}} |  
            Where-Object CPU -gt 10 | 
            Sort-Object CPU, Ram -Descending |     
            Select-Object -First 5 
}



$reporte={
$version | Format-Table -AutoSize
$showDisk | Format-Table -AutoSize
Consume | Format-Table -AutoSize}

Export-Csv $reporte -Path "D:\Estudio\Powershell\Scripts Para GitHub"