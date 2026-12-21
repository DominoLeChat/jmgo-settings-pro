# HCFR on this Windows PC only. No admin rights, firewall changes or Web control.
param([Parameter(Mandatory=$true)][ipaddress]$Projector)
$ErrorActionPreference = 'Stop'
if ($Projector.AddressFamily -ne 'InterNetwork' -or
    $Projector.ToString() -notmatch '^(10\.|192\.168\.|172\.(1[6-9]|2[0-9]|3[01])\.)') {
    throw 'Use the private IPv4 address shown by the projector.'
}
$route = [Net.Sockets.UdpClient]::new()
try {
    $route.Connect($Projector,8788)
    $pc = $route.Client.LocalEndPoint.Address
} finally { $route.Dispose() }
$tcp = [Net.Sockets.TcpListener]::new($pc,85)
$udp = [Net.Sockets.UdpClient]::new()
$ascii = [Text.Encoding]::ASCII
$answer = $ascii.GetBytes('This is a PGenerator')
try {
    $tcp.Start(1)
    $udp.Client.Bind([Net.IPEndPoint]::new([ipaddress]::Any,1977))
    Write-Host "HCFR Raspberry Pi on $pc -> ${Projector}:8788. Ctrl+C to exit."
    while ($true) {
        if ($udp.Available) {
            $sender = [Net.IPEndPoint]::new([ipaddress]::Any,0)
            $data = $udp.Receive([ref]$sender)
            if ($sender.Address.Equals($pc) -and $ascii.GetString($data).TrimEnd([char[]]@(0,10,13)) -ceq 'Who is a PGenerator') {
                [void]$udp.Send($answer,$answer.Length,$sender)
            }
        }
        if (!$tcp.Pending()) { Start-Sleep -Milliseconds 15; continue }
        $hcfr = $tcp.AcceptTcpClient()
        $remote = [Net.Sockets.TcpClient]::new([Net.IPEndPoint]::new($pc,0))
        try {
            if (!$hcfr.Client.RemoteEndPoint.Address.Equals($pc)) { continue }
            if (!$remote.ConnectAsync($Projector,8788).Wait(3000)) { throw 'Relay timeout' }
            $hcfr.NoDelay = $remote.NoDelay = $true
            $a = $hcfr.GetStream()
            $b = $remote.GetStream()
            $send = $a.CopyToAsync($b)
            $receive = $b.CopyToAsync($a)
            Write-Host 'Connected'
            while (!$send.IsCompleted -and !$receive.IsCompleted) { Start-Sleep -Milliseconds 50 }
        } catch { Write-Warning $_.Exception.Message }
        finally { $hcfr.Dispose(); $remote.Dispose() }
    }
} finally { $tcp.Stop(); $udp.Dispose() }
