! { dg-do run }
program character_shift_blocks
  implicit none
  character(len=3) :: source(5)
  character(len=1) :: result(5)
  source = "abc"
  result = eoshift(source(:)(2:2), 2)
  if (any(result /= ["b", "b", "b", " ", " "])) stop 1
end program character_shift_blocks
