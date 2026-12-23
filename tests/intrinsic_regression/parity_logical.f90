! { dg-do run }
program parity_logical
  implicit none
  logical :: a(4) = [.true., .false., .true., .false.]
  if (parity(a)) stop 1
  if (any(parity(reshape(a, [2, 2]), 1) .neqv. [.true., .true.])) stop 2
  if (any(parity(reshape(a, [2, 2]), 2) .neqv. [.false., .false.])) stop 3
  if (parity([logical ::])) stop 4
end program parity_logical
