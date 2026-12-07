//--------------------------------------------------------------------
// Start Script
//--------------------------------------------------------------------

var strREG1 = "HKLM\\SOFTWARE\\Microsoft\\Windows NT\\CurrentVersion\\CurrentVersion";

var WshShell = WScript.CreateObject("WScript.Shell");

try {
	strVerOS = WshShell.RegRead( strREG1 );
}catch(e){
	strVerOS = "0.0";
}

var	num = parseFloat(strVerOS);
if (num >= 6.0)
{
	WshShell.Run(".\\VCI2000SYS_SET_VISTA.BAT");
}
else
{
	if (num != 0.0)
	{
		WshShell.Run(".\\VCI2000SYS_SET_2KXP.BAT");
	}
}
