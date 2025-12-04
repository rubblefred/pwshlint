#Install Module PSScriptAnalyzer if not already installed
try{
    if(!(get-installedmodule -name PSScriptAnalyzer)){
        Install-Module -Name PSScriptAnalyzer -Force -Scope CurrentUser -Confirm:$false
        Write-Output "PSScriptAnalyzer module installed successfully."
        Import-Module PSScriptAnalyzer
    }else{
        Write-Output "PSScriptAnalyzer module is already installed."
    }
}catch{
    Write-Output "Error installing PSScriptAnalyzer module: $($_.Exception.Message)"
    Exit 1
}

try{
    Write-Output "Running PSScriptAnalyzer"
    $result = Invoke-ScriptAnalyzer -Path .\ -Recurse | ft
    Write-Output ($result | Format-Table | Out-String)
    if($result.Severity -like "Error"){
        Write-Output "PSScriptAnalyzer found errors in the script."
        Exit 1
    }else{
        Write-Output "PSScriptAnalyzer completed successfully with no errors."
        Exit 0
    }
}catch{
    Write-Output "Error running PSScriptAnalyzer: $($_.Exception.Message)"
    Exit 1

}
