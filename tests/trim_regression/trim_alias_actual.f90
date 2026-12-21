! { dg-do run }
program trim_alias_actual
  implicit none
  character(len=12) :: str
  str = '1234567890'
  call sub(trim(str), str)
  if (str /= '12345       ') stop 1
  call two(trim(str))
  if (str /= '123         ') stop 2
contains
  subroutine sub(a, b)
    character(len=*), intent(in) :: a
    character(len=*), intent(out) :: b
    b = ''
    b = a(1:5)
  end subroutine sub
  subroutine two(a)
    character(len=*), intent(in) :: a
    str = ''
    str(1:3) = a(1:3)
  end subroutine two
end program trim_alias_actual
