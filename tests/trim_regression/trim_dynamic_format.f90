! { dg-do run }
program trim_dynamic_format
  implicit none
  character(len=20) :: format
  character(len=16) :: line
  format = "(A,'xyz')"
  line = ''
  write(unit=line, fmt=trim(format)) 'A'
  if (line /= 'Axyz            ') stop 1
  line = ''
  format = "('Q',A,'Z')"
  write(unit=line, fmt=trim(format)) 'M'
  if (line /= 'QMZ             ') stop 2
end program trim_dynamic_format
