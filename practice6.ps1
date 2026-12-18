New-Item -Path "C:\temp" -ItemType Directory -Force | Out-Null

@"
Name,Age
John,8
Joe,12
Mary,7
Tom,15
Lily,16
Emily,9
"@ | Set-Content -Path "C:\temp\students.csv"

$csv = Import-Csv "C:\temp\students.csv"

$result = foreach ($c in $csv) {
    $age = [int]$c.Age

    if ($age -ge 4 -and $age -le 10) {
        $school = "Junior"
    }
    elseif ($age -ge 11 -and $age -le 17) {
        $school = "Senior"
    }
    else {
        $school = "Unknown"
    }

    [PSCustomObject]@{
        Name   = $c.Name
        School = $school
    }
}

$result

$result | Export-Csv -Path "C:\temp\students_result.csv" -NoTypeInformation