! { dg-do run }
module trim_counter_mod
  implicit none
contains
  function next_index()
    integer :: next_index
    integer, save :: calls = 0
    calls = calls + 1
    next_index = calls
  end function next_index
end module trim_counter_mod

program trim_impure_once
  use trim_counter_mod
  implicit none
  character(len=10) :: line
  character(len=4) :: words(2)
  words(1) = 'a'
  words(2) = 'bc'
  write(unit=line, fmt='(A,A)') trim(words(next_index())), 'X'
  if (line /= 'aX        ') stop 1
  if (next_index() /= 2) stop 2
end program trim_impure_once
