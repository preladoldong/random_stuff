Add-Type @"
using System;
using System.Runtime.InteropServices;
using System.Text;

public class ZipPopupKiller {
    public delegate bool EnumWindowsProc(IntPtr hWnd, IntPtr lParam);

    [DllImport("user32.dll")]
    public static extern bool EnumWindows(EnumWindowsProc lpEnumFunc, IntPtr lParam);

    [DllImport("user32.dll", CharSet = CharSet.Unicode)]
    public static extern int GetWindowText(IntPtr hWnd, StringBuilder lpString, int nMaxCount);

    [DllImport("user32.dll", CharSet = CharSet.Unicode)]
    public static extern int GetClassName(IntPtr hWnd, StringBuilder lpClassName, int nMaxCount);

    [DllImport("user32.dll")]
    public static extern bool PostMessage(IntPtr hWnd, uint Msg, IntPtr wParam, IntPtr lParam);
}
"@

$WM_CLOSE = 0x0010

while ($true) {
    [ZipPopupKiller]::EnumWindows({
        param($hwnd, $lparam)
        $title = New-Object System.Text.StringBuilder 256
        [void][ZipPopupKiller]::GetWindowText($hwnd, $title, $title.Capacity)

        if ($title.ToString() -eq "Compressed (zipped) Folders") {
            $cls = New-Object System.Text.StringBuilder 256
            [void][ZipPopupKiller]::GetClassName($hwnd, $cls, $cls.Capacity)
            
            # Only closes the error dialog (#32770), leaving normal Explorer windows open
            if ($cls.ToString() -eq "#32770") {
                [void][ZipPopupKiller]::PostMessage($hwnd, $WM_CLOSE, [IntPtr]::Zero, [IntPtr]::Zero)
            }
        }
        return $true
    }, [IntPtr]::Zero) | Out-Null

    Start-Sleep -Milliseconds 150
}
