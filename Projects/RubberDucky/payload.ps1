# Load the System.Windows.Forms assembly
Add-Type -AssemblyName System.Windows.Forms
  
# Define the text to be typed
$textToType = "ScriptWizards.net"
  
# Start Notepad
Start-Process notepad
  
# Wait for Notepad to open
Start-Sleep -Seconds 2
  
# Get the Notepad window
$notepadWindow = Get-Process | Where-Object {$_.MainWindowTitle -eq "Untitled - Notepad"} | Select-Object -First 1
  
if ($notepadWindow) {
    # Type the text into Notepad
    [System.Windows.Forms.SendKeys]::SendWait($textToType)
}
else {
    Write-Host "Notepad is not running or could not be found."
}



# Define the special keys to be sent
# $specialKeys = @(
#     'Tab',        # Tab key
#     'Space',      # Space key
#     'Enter',      # Enter key
#     '{UP}',       # Up arrow key
#     '{DOWN}',     # Down arrow key
#     '{LEFT}',     # Left arrow key
#     '{RIGHT}',    # Right arrow key
#     '{HOME}',     # Home key
#     '{END}',      # End key
#     '{INSERT}',   # Insert key
#     '{DELETE}',   # Delete key
#     '{PGUP}',     # Page Up key
#     '{PGDN}',     # Page Down key
#     '{F1}',       # F1 key
#     '{F2}',       # F2 key
#     '{F3}',       # F3 key
#     '{F4}',       # F4 key
#     '{F5}',       # F5 key
#     '{F6}',       # F6 key
#     '{F7}',       # F7 key
#     '{F8}',       # F8 key
#     '{F9}',       # F9 key
#     '{F10}',      # F10 key
#     '{F11}',      # F11 key
#     '{F12}'       # F12 key
# )
 
# # Iterate over each special key and send it to Notepad
# foreach ($key in $specialKeys) {
#     [System.Windows.Forms.SendKeys]::SendWait($key)
#     Start-Sleep -Milliseconds 200  # Add a small delay between key presses
# }