! { dg-do run }
program character_section_assignment
  implicit none
  character(len=1) :: values(6)
  values = "?"
  values(2:5) = "x"
  if (any(values /= ["?", "x", "x", "x", "x", "?"])) stop 1
  call fill(values, 2, 4)
  if (any(values /= ["?", "y", "y", "y", "x", "?"])) stop 2
contains
  subroutine fill(a, lo, hi)
    integer, intent(in) :: lo, hi
    character(len=*), intent(inout) :: a(:)
    a(lo:hi) = "y"
  end subroutine fill
end program character_section_assignment
