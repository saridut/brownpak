program rev2cfg

use constants_m
use strings_m
use atmcfg_m
use config_io_m

implicit none

type(smbx_t) :: simbox
type(atmcfg_t) :: atc
character(len=256) :: cla_buf
character(len=:), allocatable :: frm_dir
character(len=:), allocatable :: fn_rev
character(len=:), allocatable :: fn_cfg
integer :: flow_style
integer(ip_long) :: nts

call get_command_argument(1, cla_buf)
fn_rev = trim(adjustl(cla_buf))

call get_command_argument(2, cla_buf)
fn_cfg = trim(adjustl(cla_buf))

!Read revive file
call read_dump(nts, simbox, atc, fn_rev)

!Make changes
flow_style = 1
atc%flow_style = flow_style
if ( .not. allocated(atc%flow_params) ) then
    allocate(atc%flow_params(mxparam))
end if
atc%flow_params(1) = 0.1

!Write cfg file
call write_config(simbox, atc, fn_cfg, ' ')

!*******************************************************************************

end program
