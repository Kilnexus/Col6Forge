! { dg-do run }
! OPTIONAL DIM/BOUNDARY forwarded as absent and present; self-assignment.
program p
  implicit none
  call sub(bound=.false., dimmy=1_8)
  call sub()
  call sub(bound=.true., dimmy=1_8)
contains
  subroutine sub(bound, dimmy)
    integer(kind=8), optional :: dimmy
    logical, optional :: bound
    logical :: lotto(4)
    lotto = .false.
    lotto = cshift((/.true., .false., .true., .false./), 1, dim=dimmy)
    if (lotto(1) .neqv. .false.) stop 1
    if (lotto(2) .neqv. .true.) stop 2
    if (lotto(3) .neqv. .false.) stop 3
    if (lotto(4) .neqv. .true.) stop 4
    lotto = .true.
    lotto = eoshift(lotto, 1, boundary=bound, dim=dimmy)
    if (present(bound)) then
      if (bound) then
        if (.not. all(lotto)) stop 5
      else
        if (lotto(4)) stop 6
        if (.not. lotto(1) .or. .not. lotto(2) .or. .not. lotto(3)) stop 7
      end if
    else
      if (lotto(4)) stop 8
    end if
  end subroutine
end program
