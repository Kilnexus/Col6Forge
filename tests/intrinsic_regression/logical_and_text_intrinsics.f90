! { dg-do run }
program logical_and_text_intrinsics
  use iso_c_binding, only: c_alert, c_backspace, c_form_feed, c_new_line, &
                           c_carriage_return, c_horizontal_tab, c_vertical_tab
  implicit none
  character(len=3) :: a, b
  a = 'abc'
  b = 'abd'
  if (.not. and(.true._1, .true._1)) stop 1
  if (.not. or(.false._1, .true._1)) stop 2
  if (xor(.true._1, .true._1)) stop 3
  if (.not. lle(a, b) .or. llt(b, a) .or. .not. lge(b, a) .or. lgt(a, b)) stop 4
  if (bge(z'1234', z'5678') .or. bgt(z'1234', z'5678') .or. &
      .not. ble(z'1234', z'5678') .or. .not. blt(z'1234', z'5678')) stop 5
  if (new_line('a') /= achar(10)) stop 6
  if (c_new_line /= achar(10) .or. c_horizontal_tab /= achar(9) .or. &
      c_carriage_return /= achar(13) .or. c_alert /= achar(7) .or. &
      c_backspace /= achar(8) .or. c_form_feed /= achar(12) .or. &
      c_vertical_tab /= achar(11)) stop 7
  if (.not. is_iostat_end(-1) .or. is_iostat_end(0) .or. &
      .not. is_iostat_eor(-2) .or. is_iostat_eor(0)) stop 8
end program logical_and_text_intrinsics
