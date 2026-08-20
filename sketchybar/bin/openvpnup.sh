#! /usr/bin/env zsh


 isp_ip=(
	icon=""
	icon.color="0xff171717"
	label="$4"
	label.color="0xff171717"
	background.color="0xff8fe0d0"
	background.height=30
	background.corner_radius=5
	background.padding_left=20
	icon.padding_left=15
	label.padding_right=15
	label.padding_left=10
	click_script="printf $4 | pbcopy"
)

sketchybar --add item tun_ip left --set tun_ip "${isp_ip[@]}" 
