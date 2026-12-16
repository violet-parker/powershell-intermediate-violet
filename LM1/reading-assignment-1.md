# LM1 Reading Assignment

## Reading Completed

Chapter 10 - Extending the Shell

## Key Takeaways

1. You can use the output of a command as an input to another command using a pipeline. 
2. You can bind the output of a command to a parameter to another command. 
3. "-WhatIf" is a parameter that can let you safely see the outcome of a command.

## Function Practice

### I put all of the functions together into one script. 

function Get-StudentName
{
    param (
        [string]$StudentName
    )
    Write-Output "Your name is $StudentName."
}

function Get-CourseInfo
{
    param (
        [string]$CourseName
        
    )
    Write-Output "The course you are taking is $CourseName."
}

function Get-SystemInfo
{
    param (
        [string]$ComputerName,
        [string]$DateTime
    )
    $DateTime = Get-Date 
    Write-Output "The computer name is $ComputerName."
    Write-Output ""
    Write-Output "The current date is $DateTime."
}

Write-Output ""
Write-Output "Here are all your function results!"
Write-Output ""
Write-Output "-----------------------------"
Write-Output ""
Get-StudentName -StudentName "Violet Parker"
Write-Output ""
Get-CourseInfo -CourseName "PowerShell Intermediate"
Write-Output ""
Get-SystemInfo -ComputerName "MyComputer" 
Write-Output ""
Write-Output "-----------------------------"




## Reflection

The most useful thing I learned from this reading was: the -WhatIf parameter. Having a means of safely finding out what the outcome is is a huge help.

I had gotten much more understanding with how functions work through this.

The question I still have is: I wonder if there's a way to automate the usage of the -WhatIf parameter in a script for the purpose of checking the possible outcomes of a different script? Like outputting the WhatIf for if something is true, and then outputting the WhatIf for if that same thing was false instead. I could see a script like that being very useful.   