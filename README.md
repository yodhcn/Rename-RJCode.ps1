# RJCode Folder Renamer Script

## Overview
This PowerShell script recursively scans a selected root folder for subfolders containing RJCode identifiers and renames those folders to standardized uppercase RJCode names. It is designed to handle non-English characters in folder names and avoid conflicts with existing folder names.

---

## Features

1. **Interactive Folder Selection**
   - Prompts the user with a folder selection dialog to choose the root directory.
   - Ensures users can easily pick the folder without manually typing the path.

2. **RJCode Detection**
   - Detects folders containing RJCode using the regex pattern:  
     ```
     ([RBV]J(\d{6}|\d{8}))(?!\d+)
     ```
   - Supports RJ, BJ, or VJ codes with 6 or 8 digits.
   - Converts the code to uppercase when renaming.

3. **Recursive Traversal with Depth Limit**
   - Recursively scans subdirectories up to a configurable maximum depth.
   - Avoids entering subfolders once an RJCode folder has been renamed.

4. **Non-English Characters Support**
   - Handles folder names containing Chinese, Japanese, or other Unicode characters.
   - Uses `-LiteralPath` to safely rename folders with special characters.

5. **Conflict Handling**
   - If renaming would cause a duplicate folder name, the script skips that folder.
   - Prints a warning message along with the specific error reason.

6. **Error Reporting**
   - All rename failures are reported with the full folder path and detailed exception message.
   - Helps users troubleshoot issues related to permissions, duplicates, or invalid characters.

7. **Customizable Maximum Depth**
   - `$MaxDepth` variable allows users to set the maximum recursion depth.
   - Prevents unnecessary scanning of deeply nested folders.

8. **Easy Execution**
   - Can be run directly via a `.ps1` file in PowerShell.
   - Optional `.cmd` launcher included for double-click execution, which automatically invokes PowerShell with bypass execution policy.

---

## Usage

1. **Double-click `Rename-RJCode.cmd`** or run `Rename-RJCode.ps1` in PowerShell.
2. **Select the root folder** via the folder selection dialog.
3. The script will recursively rename folders containing RJCodes.
4. Check the console output for renamed folders or skipped folders due to conflicts.


