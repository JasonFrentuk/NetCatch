@echo off
setlocal EnableDelayedExpansion
title Net Catch v0.2              
color 0f

set /p userInput=Color: 

if /i "!userInput!"=="r" (
	color 0C
)
if /i "!userInput!"=="g" (
	color 0A
)
if /i "!userInput!"=="b" (
	color 09
)
if /i "!userInput!"=="a" (
	color 0B
)
if /i "!userInput!"=="w" (
	color 0f
)
if /i "!userInput!"=="dg" (
	color 02
)
if /i "!userInput!"=="n" (
	color 01
)
if /i "!userInput!"=="y" (
	color 0E
)
if /i "!userInput!"=="f" (
	color 0D
)

::Specials :D
if /i "!userInput!"=="in" (
	color F0
)
if /i "!userInput!"=="frt" (
	color 72
)
if /i "!userInput!"=="prty" (
	color DB
)
if /i "!userInput!"=="vnla" (
	color E8
)
if /i "!userInput!"=="grs" (
	color F8
)
if /i "!userInput!"=="eyebleach" (
	color EF
)
rem Get your IP address and subnet:
for /f "tokens=2 delims=:" %%a in ('ipconfig ^| findstr /i "IPv4"') do (
    set "ip=%%a"
    rem Remove leading space
    set "ip=!ip:~1!"
    goto gotIP
)

echo Could not find IP address.

:gotIP
echo IP adress: !ip!

rem Extract subnet (first 3 octets)
for /f "tokens=1-3 delims=." %%a in ("!ip!") do (
    set "subnet=%%a.%%b.%%c"
)

echo.
echo Scanning subnet: !subnet!.0/24
echo.
echo Connections:
arp -a

rem Get Subnet Mask
for /f "tokens=2 delims=: " %%a in ('ipconfig ^| findstr /i "Subnet Mask"') do (
    set "SubnetMask=%%a"
    rem Remove leading space
    set "SubnetMask=!SubnetMask:~1!"
    goto gotMask
)

:gotMask
echo.
echo Subnet Mask: !SubnetMask!
echo.
echo Administrators:
echo.
net localgroup Administrators

set /p userInput=Scan for live devices? (Y/N): 
set "userInput=!userInput:~0,1!"

if /i "!userInput!"=="Y" (
	echo Scanning subnet for live hosts...
	for /L %%i in (1,1,254) do (
		ping -n 1 -w 100 !subnet!.%%i >nul 2>&1
		if not errorlevel 1 (
			echo Host alive: !subnet!.%%i
		)
	)
	goto afterScan
)

if /i "!userInput!"=="N" (
    goto afterScan
)

:afterScan
echo Scan finished.
set ipcmd=Undefined. Run cal first.
set "consymSym=nc>_"
:prompt
set /p cmdInput=!consymSym!

if /i "!cmdInput!"=="cal" (
	set /p ipcmd=Enter ip adress:
)
if /i "!cmdInput!"=="al" (
	ping -n 1 -w 100 !ipcmd! >nul 2>&1 && echo Online || echo Unresponsive
)
if /i "!cmdInput!"=="pr" (
	echo !ipcmd!
)
if /i "!cmdInput!"=="cls" (
	cls
)
if /i "!cmdInput!"=="col" (
	set /p userInput=Color: 
	if /i "!userInput!"=="r" color 0C
	if /i "!userInput!"=="g" color 0A
	if /i "!userInput!"=="b" color 09
	if /i "!userInput!"=="a" color 0B
	if /i "!userInput!"=="w" color 0f
	if /i "!userInput!"=="dg" color 02
	if /i "!userInput!"=="n" color 01
	if /i "!userInput!"=="y" color 0E
	if /i "!userInput!"=="f" color 0D

	if /i "!userInput!"=="in" color F0
	if /i "!userInput!"=="frt" color 72
	if /i "!userInput!"=="prty" color DB
	if /i "!userInput!"=="vnla" color E8
	if /i "!userInput!"=="grs" color F8
	if /i "!userInput!"=="eyebleach" color EF
)
if /i "!cmdInput!"=="sns" (
	for /L %%i in (1,1,254) do (
		ping -n 1 -w 100 !subnet!.%%i >nul 2>&1
		if not errorlevel 1 (
			echo Host alive: !subnet!.%%i
		)
	)
)
if /i "!cmdInput!"=="ip" (
	ipconfig | findstr /i "IPv4"
)
if /i "!cmdInput!"=="gw" (
	for /f "tokens=3" %%a in ('netsh interface ip show config ^| findstr /i "Default Gateway"') do (
		if not "%%a"=="0.0.0.0" (
			echo Default Gateway: %%a
			goto :done
		)
	)
)
if /i "!cmdInput!"=="cnct" (
	for /f "tokens=1 delims= " %%A in ('arp -a ^| findstr /v "Interface:" ^| findstr /r "[0-9]*\.[0-9]*\.[0-9]*\.[0-9]*"') do (
		for /f "tokens=1 delims=." %%I in ("%%A") do (
			if not "%%I"=="224" if not "%%I"=="239" if not "%%A"=="255.255.255.255" (
				echo %%A
			)
		)
	)
)
if /i "!cmdInput!"=="consym" (	
	set /p consymSym=Characters:
)
:done
if /i "!cmdInput!"=="desc" (
	set /p cmdInput=Command:
	if /i "!cmdInput!"=="sns" (
		echo SNS stands for SubNetScan. What this does is scan the subnet and look for computers that are currently online. Note: There are various ways someone can avoid detection from a scan.
	)
	if /i "!cmdInput!"=="cal" (
		echo cal means Change Alive. cal will change what ip adress the al command checks is responsive. This command is a pair with the al and pr command.
	)
	if /i "!cmdInput!"=="al" (
		echo al means Alive. This command is pair with the cal and pr command. This command will output wheather or not an ip adress on the subnet is responsive.
	)
	if /i "!cmdInput!"=="col" (
		echo col means Color. This command will change the theme of the console, like on startup.
	)
	if /i "!cmdInput!"=="cls" (
		echo cls means Clear Screen.
	)
	if /i "!cmdInput!"=="pr" (
		echo pr will print the current ip adress that is selected, for the cal and al commands.
	)
	if /i "!cmdInput!"=="gw" (
		goto gwdesc
	)
	if /i "!cmdInput!"=="ip" (
		echo ip will print your current ip adress.
	)
	if /i "!cmdInput!"=="cnct" (
		goto cnctdesc
	)
	if /i "!cmdInput!"=="consym" (
		goto consymdesc
	)
)
goto prompt
pause >nul
:cnctdesc
echo cncts means connects, and will show every machine connected to the network (except you) by their ip adress. Note: There are various ways someone can avoid detection from a scan.
goto prompt
:gwdesc
echo gw prints your router's (gateway) ip adress.
goto prompt
:consymdesc
echo consym changes the characters in the consoles input prompt.
goto prompt