program extract

use constants_m
use strings_m
use trajectory_m
use atmcfg_m
use config_io_m

implicit none

type(smbx_t) :: simbox
type(atmcfg_t) :: atc
character(len=256) :: cla_buf
character(len=:), allocatable :: frm_dir
character(len=:), allocatable :: fn_ldf
character(len=:), allocatable :: fn_cfg
character(len=:), allocatable :: fn_traj
integer :: ifrm_beg, ifrm_end, ifrm_stp
integer :: i, iframe, oframe, ierr, nofrms
integer(ip_long) :: nts

call get_command_argument(1, cla_buf)
fn_cfg = trim(adjustl(cla_buf))

call get_command_argument(2, cla_buf)
fn_traj = trim(adjustl(cla_buf))

call get_command_argument(3, cla_buf)
frm_dir = trim(adjustl(cla_buf))

call get_command_argument(4, cla_buf)
ifrm_beg = str_to_i(cla_buf)

call get_command_argument(5, cla_buf)
ifrm_end = str_to_i(cla_buf)

call get_command_argument(6, cla_buf)
ifrm_stp = str_to_i(cla_buf)

!Read cfg file
call read_config(simbox, atc, fn_cfg)

!Open file for reading trajectory
call traj%init(fn_traj, 'r', ierr)

write(*,*) 'numframes ', traj%num_frames

if (ifrm_end == -1) ifrm_end = traj%num_frames

!Number of output frames
nofrms = (ifrm_end - (ifrm_beg-1))/ifrm_stp
if (nofrms > 1000) then
    write(*,*) 'More than 1000 frames will be written'
    write(*,'(a)', advance='no') 'Press "y" if ok: '
    read(*,*) cla_buf
    !Will fall through if not 'y' 
    if ( trim(adjustl(cla_buf)) /= 'y' ) ifrm_end = ifrm_beg - 1
end if

do iframe = ifrm_beg, ifrm_end, ifrm_stp
    oframe = (iframe - ifrm_beg + 1)/ifrm_stp
    write(*,*) oframe, iframe
    call traj%read(iframe, nts, ierr, atc%coordinates)
    if (simbox%imcon == 0) call simbox%to_center(atc%coordinates)
    fn_ldf = frm_dir//'/frame-'//str_from_num(oframe)//'.txt'
    call write_ldf(simbox, atc, fn_ldf, 'Frame-'//str_from_num(iframe))
end do

!Close trajectory
call traj%delete()

!*******************************************************************************

end program
