Get-ChildItem -File -Recurse -Include "*.exe","*.bin","*.bat","*.img" | ForEach-Object {
>>     $hash = Get-FileHash -Algorithm MD5 -Path $_.FullName
>>     $hash.Hash > "$($_.FullName).md5"
>>     Write-Host "Created MD5 for: $($_.FullName)"
>> }