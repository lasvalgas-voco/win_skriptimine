$ht1 = [PSCustomObject]@{
    Name       = "John", "Joe", "Mary"
    DaysWorked = 12, 20, 18
}

$ht2 = [PSCustomObject]@{
    Name         = "John", "Joe", "Mary"
    SalaryPerDay = 100, 120, 150
}

$ht3 = for ($i = 0; $i -lt $ht1.Name.Count; $i++) {
    [PSCustomObject]@{
        Name   = $ht1.Name[$i]
        Salary = $ht1.DaysWorked[$i] * $ht2.SalaryPerDay[$i]
    }
}

$ht3