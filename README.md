# Windows Profile Cleanup Tool

A PowerShell-based tool for listing and cleaning inactive local Windows user profiles in a controlled and safer way.

## Overview

This project was created to help IT support and system administration teams identify local Windows user profiles and remove selected inactive profiles from a machine or server.

The script displays available local user profiles, allows the operator to choose which profiles should be kept, skips protected profiles, asks for confirmation before deletion, and shows a summary after the cleanup process.

## Features

- Lists local Windows user profiles
- Displays profiles with index numbers for easier selection
- Allows the operator to choose profiles that should be kept
- Skips loaded user profiles
- Skips special system profiles
- Validates user input
- Asks for confirmation before deletion
- Shows deletion results and total deleted profile count
- Includes a batch launcher for easier execution

## Use Case

This tool is useful when multiple inactive local user profiles exist on a Windows system and need to be cleaned in a controlled way.

Example scenarios:

- Shared computers
- Terminal servers
- Old user profile cleanup
- Disk space cleanup
- Helpdesk and system administration maintenance tasks

## Project Background

This tool was developed and tested in a lab environment, then used in a real production cleanup scenario to remove approximately 140 inactive user profiles and free disk space.

## Requirements

- Windows 10 / Windows 11 / Windows Server
- PowerShell
- Administrator privileges

## How to Use

1. Download or clone the repository.
2. Open the `Scripts` folder.
3. Run `Run-ProfileCleanup.bat` as Administrator.
4. Review the displayed user profiles.
5. Enter the index numbers of profiles you want to keep.
6. Confirm the cleanup operation.

## Safety Notes

This script is designed to reduce accidental deletion risk by:

- Skipping loaded profiles
- Skipping special system profiles
- Asking for confirmation before deletion
- Letting the operator select profiles to keep

Always test the script in a lab environment before using it in production.

## Screenshots

Screenshots will be added to demonstrate:

- Profile list
- Profile selection
- Confirmation prompt
- Cleanup summary

## Roadmap

- Add logging to a text file
- Add export report before deletion
- Add dry-run mode
- Add profile age filtering
- Add better error handling
- Add GUI version in the future

## Author

Arman Aghaei  
IT Helpdesk Specialist | Junior System Administrator Candidate
