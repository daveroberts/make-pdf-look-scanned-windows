How to make a PDF look scanned on Windows

1. Install ImageMagick
2. Install Ghostscript
3. (Optional) Add makepdflookscanned.bat to your path
4. Modify the registry file to point to the location of your batch file
5. By default, Windows doesn't show extra right click options.  To force it to always show more options on right click, Open cmd (not terminal) add type (must log out and in for it to take effect)
reg add HKCU\Software\Classes\CLSID\{86ca1aa0-34aa-4e8b-a509-50c905bae2a2}\InprocServer32 /ve /d "" /f