glyph_TLcorner='╭'
glyph_BRcorner='╯'
glyph_TRcorner='╮'
glyph_BLcorner='╰'
glyph_wall='│'
glyph_ceil='─'
glyph_warn='\033[93m[WARNING] \033[39m;49m'
glyph_error='\033[91m[ERROR] \033[39m;49m'

glyph.generate() {
	[[ -z $1 ]] && {
		echo -e "${glyph.error}A fatal error occured!"
		echo -e "${glyph.warn}Glyph's window generation failed!"
		echo -e "${glyph.warn}No arguments specified"
		return 400
	}
	# Text Windows
	[[ $1 == "text" ]] && {
		[[ -z $2 ]] && {
			echo -e "${glyph.error}A fatal error occured!"
			echo -e "${glyph.warn}Glyph's window generation failed!"
			echo -e "${glyph.warn}No text specified for a text window!"
			return 400
		}
		stop=false
		glyph.saveWindow
		printf '\033[2J'
		lines=(${(@s:\n:)2})
		let ypadding=$LINES
		(( ypadding=${ypadding}/4 ))
		let ycentering=${#lines}/2
		(( ypadding=${ypadding}-${ycentering} ))
		for e in {1..${ypadding}}; do
			echo '\n'
		done
		let max_len=0
		for i in {1..${#lines}}; do
			if (( ${#lines[i]} > max_len )) && {
				max_len=${#lines[i]}
			}
		done
		(( max_len=${max_len}+4 ))
		ceils=''
		for i in {1..${max_len}}; do
			ceils="$ceils$glyph_ceil"
		done
		let padding=$COLUMNS/2
		let centering_len=${max_len}/2
		(( padding=${padding}+${centering_len} ))
		topString="${glyph_TLcorner}${ceils}${glyph_TRcorner}"
		topStr="${(l(padding)( ))topString}"
		echo "$topStr"
		for ((x = 1; x <= $#lines; x++)); do
			line=$lines[$x]
			let leftSpaces=${max_len}-${#line}
			(( leftSpaces=${leftSpaces} / 2 ))
			leftSpacesStr=${(l(leftSpaces)( ))""}
			let rightSpaces=${max_len}-${#line}-${leftSpaces}
			rightSpacesStr=${(r(rightSpaces)( ))""}
			linePrint="${glyph_wall}${leftSpacesStr}${line}${rightSpacesStr}${glyph_wall}"
			string=${(l(padding)( ))linePrint}
			echo "$string"
		done
		bottomString="${glyph_BLcorner}${ceils}${glyph_BRcorner}"
		bottomStr="${(l(padding)( ))bottomString}"
		echo "$bottomStr"
		while true; do
			read -rk1 key
			if [[ "$key" == $'\x18' ]]; then
				break
			fi
		done
		glyph.restoreWindow
	}
}

function glyph.saveWindow() {
	printf '\e[?1049h\e[?25l'
}

function glyph.restoreWindow() {
	printf '\e[?1049l\e[?25h'
}
