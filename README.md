# Introduction
This branch was create to build a local Nuget release to test features and code that have been implemented but before a release is made by the package owner.

## How to use
1. To build a local NuGet package from your current checkout, change the <Version> in `Maui.DataGrid.csproj` (currently line 23). Use a distinct version such as 4.0.7-local.1.
2. Build the project in Release mode. The NuGet package will be created in the `bin/Release` folder and copied into the testing NuGet folder.

## Notes
1. The project file was modified to perform the post build copy.
