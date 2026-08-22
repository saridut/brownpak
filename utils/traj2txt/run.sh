#!/usr/bin/env bash

#Driver for program extract.f90.

traj_home="$HOME/workspace/dev/brownpak-0.7/bin/fwd"

traj_dir=$traj_home

itraj='1'
fn_traj="$traj_dir/traj.bin.$itraj"
fn_cfg="$traj_dir/bb-120-0.cfg.$itraj"

#Where to output the frames
frame_dir="frmdir"

#Number of the first frame
ifrm_beg=100
#Number of the last frame. -1 indicates the last available frame.
ifrm_end=-1
#Step over how many frames? 1 indicates consecutive frames.
ifrm_stp=1

#If frame_dir exists, clear frame_dir of all preexisting frames
#If frame_dir does not exist, create frame_dir
if [[ -d "$frame_dir" ]]; then
    rm -rf "$frame_dir"/frame*
    printf "%s emptied \n" "$frame_dir"
else
    mkdir -p "$frame_dir"
    printf "%s created \n" "$frame_dir"
fi

#Run
./traj2txt "$fn_cfg" "$fn_traj" "$frame_dir" "$ifrm_beg" "$ifrm_end" "$ifrm_stp"
