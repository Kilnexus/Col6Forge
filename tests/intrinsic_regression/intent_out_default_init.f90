! { dg-do run }
module intent_out_defaults
  implicit none
  type :: box
    integer :: value = 7
    real, pointer :: p => null()
  end type box
contains
  subroutine reset_one(x)
    type(box), intent(out) :: x
    if (x%value /= 7) stop 1
    if (associated(x%p)) stop 2
  end subroutine reset_one

  subroutine reset_assumed(x)
    type(box), intent(out) :: x(:)
    integer :: i
    if (any(x%value /= 7)) stop 3
    do i = 1, size(x)
      if (associated(x(i)%p)) stop 4
    end do
  end subroutine reset_assumed

  subroutine reset_explicit(x, n)
    integer, intent(in) :: n
    type(box), intent(out) :: x(n)
    integer :: i
    if (any(x(:)%value /= 7)) stop 5
    do i = 1, n
      if (associated(x(i)%p)) stop 6
    end do
  end subroutine reset_explicit
end module intent_out_defaults

program intent_out_default_init
  use intent_out_defaults
  implicit none
  type(box) :: one
  type(box), allocatable :: dynamic(:)
  type(box) :: fixed(2)

  one%value = 3
  allocate(one%p)
  call reset_one(one)

  allocate(dynamic(3))
  dynamic%value = 4
  allocate(dynamic(1)%p)
  call reset_assumed(dynamic)

  fixed%value = 5
  allocate(fixed(2)%p)
  call reset_explicit(fixed, 2)
end program intent_out_default_init
