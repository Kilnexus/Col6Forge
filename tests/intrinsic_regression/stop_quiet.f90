! { dg-do run }
program stop_quiet
  implicit none
  logical :: quiet = .true.
  stop 0, quiet=quiet
end program stop_quiet
