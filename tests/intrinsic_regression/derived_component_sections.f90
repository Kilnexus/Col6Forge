! { dg-do run }
program derived_component_sections
  implicit none
  type :: box
    integer :: value = 7
  end type box
  type(box) :: items(4)
  integer :: values(4)

  items%value = 9
  if (any(items%value /= 9)) stop 1
  items(:)%value = 3
  if (any(items(:)%value /= 3)) stop 2

  open(10, status='scratch')
  write(10, *) items%value
  rewind(10)
  read(10, *) values
  close(10)
  if (any(values /= 3)) stop 3

  call check_automatic(4)
contains
  subroutine check_automatic(n)
    integer, intent(in) :: n
    type(box) :: automatic(n)
    if (any(automatic(:)%value /= 7)) stop 4
  end subroutine check_automatic
end program derived_component_sections
