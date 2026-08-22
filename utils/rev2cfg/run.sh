#!/usr/bin/env bash

#Driver for program extract.f90.

rev_home="$HOME/workspace/dev/brownpak-0.7/bin"
rev_dir=$rev_home

itraj='1'
fn_rev="$rev_dir/revive.bin.$itraj"

#Where to output the frames
frame_dir="frmdir"

#If frame_dir exists, clear frame_dir of all preexisting frames
#If frame_dir does not exist, create frame_dir
if [[ -d "$frame_dir" ]]; then
    rm -rf "$frame_dir"/frame*
    printf "%s emptied \n" "$frame_dir"
else
    mkdir -p "$frame_dir"
    printf "%s created \n" "$frame_dir"
fi

fn_cfg="$frame_dir/bb-120-2.cfg.$itraj"

#Run
./rev2cfg "$fn_rev" "$fn_cfg"
