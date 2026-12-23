on open location theURL
	if theURL starts with "vscode://" then
		set newURL to "rscode" & (text 7 thru -1 of theURL)
		do shell script "/usr/bin/open -b com.rokartur.rscode " & quoted form of newURL
	end if
end open location
