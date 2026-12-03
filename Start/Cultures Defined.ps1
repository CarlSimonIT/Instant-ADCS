#Requires -Version 7.4
#Requires -PSEdition Core

${Cultures Defined} = (Get-Culture -ListAvailable -Verbose).Name
Export-CliXml -Path "$PSScriptRoot\..\..\.CommonItems\Cultures Defined.clixml" -InputObject (${Cultures Defined}) -Verbose

${SubjectDN-Country-2 Char} = $((Get-Language -Verbose).LanguageId.Substring(3,2))
Export-CliXml -Path "$PSScriptRoot\..\..\.CommonItems\SubjectDN-Country-2 Char.clixml" -InputObject (${SubjectDN-Country-2 Char}) -Verbose

