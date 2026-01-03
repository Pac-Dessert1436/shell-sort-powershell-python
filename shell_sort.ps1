Add-Type -AssemblyName System.Windows.Forms

<#
.SYNOPSIS
    Sort an array of integers in ascending order using the Shell Sort algorithm.
.DESCRIPTION
    Use the Shell Sort algorithm to sort an array of integers in ascending order.
    The Shell Sort algorithm uses a sequence of gap values to perform partial sorting,
    which is then refined using insertion sort.
.PARAMETER Array
    The array of integers to be sorted.
.EXAMPLE
    $sortedArray = Invoke-ShellSort -Array @(8, 5, 3, 1, 9, 6, 0, 7, 2, 4)
#>
function Invoke-ShellSort {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [int[]]$Array
    )

    # Copy the input array to avoid modifying the original array
    $sortedArray = $Array.Clone()
    $n = $sortedArray.Length
    $gap = [math]::Floor($n / 2)

    # Shell Sort core logic
    while ($gap -gt 0) {
        # Perform insertion sort on each gap-sized subarray
        for ($i = $gap; $i -lt $n; $i++) {
            $temp = $sortedArray[$i]
            $j = $i

            # Insertion sort within the gap-sized subarray
            while ($j -ge $gap -and $sortedArray[$j - $gap] -gt $temp) {
                $sortedArray[$j] = $sortedArray[$j - $gap]
                $j -= $gap
            }

            $sortedArray[$j] = $temp
        }

        # Reduce the gap value for the next iteration
        $gap = [math]::Floor($gap / 2)
    }

    return $sortedArray
}

# TODO: Add a GUI to the script, where users can input an array of integers
#       (comma-separated) and see the sorted array displayed in the GUI.
$form = New-Object System.Windows.Forms.Form
$form.Text = "Shell Sort with PowerShell"
$form.Size = New-Object System.Drawing.Size(400, 200)
$form.StartPosition = "CenterScreen"

$label = New-Object System.Windows.Forms.Label
$label.Location = New-Object System.Drawing.Point(20, 30)
$label.Size = New-Object System.Drawing.Size(350, 20)
$label.Text = "Enter an array of integers (separated by commas):"
$form.Controls.Add($label)

$textBox = New-Object System.Windows.Forms.TextBox
$textBox.Location = New-Object System.Drawing.Point(20, 70)
$textBox.Size = New-Object System.Drawing.Size(255, 20)
$form.Controls.Add($textBox)

$button = New-Object System.Windows.Forms.Button
$button.Location = New-Object System.Drawing.Point(280, 60)
$button.Size = New-Object System.Drawing.Size(80, 30)
$button.Text = "Sort"
$form.Controls.Add($button)

$outputLabel = New-Object System.Windows.Forms.Label
$outputLabel.Location = New-Object System.Drawing.Point(20, 110)
$outputLabel.Size = New-Object System.Drawing.Size(360, 20)
$form.Controls.Add($outputLabel)

$button.Add_Click({
    $inputArray = $textBox.Text.Split(',') | ForEach-Object { [int]::Parse($_.Trim()) }
    $sortedArray = Invoke-ShellSort -Array $inputArray
    $outputLabel.Text = "Sorted Array: $($sortedArray -join ', ')"
})
$form.ShowDialog() | Out-Null