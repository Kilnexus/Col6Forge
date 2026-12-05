module types

! This module defines the 'dp' double precision type.

implicit none
private
public dp

integer, parameter :: dp=kind(0.d0)          ! double precision

end module
module constants

! Contains the mathematical constant "pi".

use types, only: dp
implicit none
private
public pi

! Contain more digits than double precision, so that
! it is rounded correctly:
real(dp), parameter :: pi   = 3.1415926535897932384626433832795_dp

end module
module utils

! Various utilities for general use in Fortran programs.

use types, only: dp
implicit none
private
public upcase, lowcase, white_char, blank, num_strings, get_string, &
    stop_error, savetxt, newunit, assert, str

interface str
    module procedure str_int, str_real, str_real_n
end interface

contains

function upcase(s) result(t)
! Returns string 's' in uppercase
character(*), intent(in) :: s
character(len(s)) :: t
integer :: i, diff
t = s; diff = ichar('A')-ichar('a')
do i = 1, len(t)
    if (ichar(t(i:i)) >= ichar('a') .and. ichar(t(i:i)) <= ichar('z')) then
        ! if lowercase, make uppercase
        t(i:i) = char(ichar(t(i:i)) + diff)
    end if
end do
end function

function lowcase(s) result(t)
! Returns string 's' in lowercase
character(*), intent(in) :: s
character(len(s)) :: t
integer :: i, diff
t = s; diff = ichar('A')-ichar('a')
do i = 1, len(t)
    if (ichar(t(i:i)) >= ichar('A') .and. ichar(t(i:i)) <= ichar('Z')) then
        ! if uppercase, make lowercase
        t(i:i) = char(ichar(t(i:i)) - diff)
    end if
end do
end function

logical function white_char(char) ! white character
! returns .true. if char is space (32) or tab (9), .false. otherwise
character, intent(in) :: char
if (iachar(char) == 32 .or. iachar(char) == 9) then
    white_char = .true.
else
    white_char = .false.
end if
end function

logical function blank(string)
! Returns true if string contains only white characters
character(*), intent(in) :: string
integer :: i
do i = 1, len(string)
    if (.not. white_char(string(i:i))) exit
end do
blank = (i>len(string))
end function

integer function num_strings(s) result(n)
! Returns number of substrings contained in input string 's' delimited
! by white space.
character(*), intent(in) :: s    ! input string
character(len(s)+2) :: t         ! temporary string to facilitate analysis
integer :: i
t = " " // s // " "
n = 0
do i = 1, len(t)-1
    if (white_char(t(i:i)) .and. .not. white_char(t(i+1:i+1))) n = n + 1
end do
end function

!--------------------------------------------------------------------------------------------------!

subroutine get_string(s,is,ss)
! Returns first substring ss in string s, delimited by white space, starting at
! index is in s. If ss is found, is is set to (index of last character of ss in
! s) + 1; else is is set to 0. If is is out of range on input, routine
! terminates with is = -1.
character(*), intent(in) :: s   ! input string
integer, intent(inout) :: is    ! on input: starting index for search for ss in
                                ! s on output: (index of last character of ss in
                                ! s) + 1
character(*), intent(out) :: ss ! first substring in s, starting from index is
character(len(s)+1) :: t        ! temporary string to facilitate search
integer i, i1, i2
logical prevwhite, curwhite
if (is <= 0 .or. is > len(s)) then
    ss = ""; is = -1; return
end if
t = s // " "
if (is == 1) then
    prevwhite = .true.
else
    prevwhite = white_char(t(is-1:is-1))
end if
i1 = 0; i2 = 0
do i = is, len(t)
    curwhite = white_char(t(i:i))
    if (prevwhite .and. .not. curwhite) i1 = i   ! beginning of substring
    if (i1>0 .and. curwhite) then                ! end of substring
        i2 = i-1; exit
    end if
    prevwhite=curwhite
end do
if (i2 > 0) then
    ss = t(i1:i2); is = i2+1
else
    ss = ""; is = 0
end if
end subroutine

integer function newunit(unit) result(n)
! Returns lowest i/o unit number not in use (to be used in older compilers).
!
! Starting at 10 to avoid lower numbers which are sometimes reserved.
! Note: largest valid unit number may be system-dependent.
!
! Arguments
! ---------
!
! If present, the new unit will be returned into it
integer, intent(out), optional :: unit
!
! Example
! -------
!
! integer :: u
! open(newunit(u), file="log.txt", status="old")
! read(u, *) a, b
! close(u)
!
! In new compilers, just use the "newunit" keyword argument:
!
! integer :: u
! open(newunit=u, file="log.txt", status="old")
! read(u, *) a, b
! close(u)

logical inuse
integer, parameter :: nmin=10   ! avoid lower numbers which are sometimes reserved
integer, parameter :: nmax=999  ! may be system-dependent
do n = nmin, nmax
    inquire(unit=n, opened=inuse)
    if (.not. inuse) then
        if (present(unit)) unit=n
        return
    end if
end do
call stop_error("newunit ERROR: available unit not found.")
end function

subroutine stop_error(msg)
! Aborts the program with nonzero exit code
!
! The statement "stop msg" will return 0 exit code when compiled using
! gfortran. stop_error() uses the statement "stop 1" which returns an exit code
! 1 and a print statement to print the message.
!
! Example
! -------
!
! call stop_error("Invalid argument")

character(len=*) :: msg ! Message to print on stdout
print *, msg
stop 1
end subroutine

subroutine savetxt(filename, d)
! Saves a 2D array into a textfile.
!
! Arguments
! ---------
!
character(len=*), intent(in) :: filename  ! File to save the array to
real(dp), intent(in) :: d(:, :)           ! The 2D array to save
!
! Example
! -------
!
! real(dp) :: data(3, 2)
! call savetxt("log.txt", data)

integer :: s, i
open(newunit(s), file=filename, status="replace")
do i = 1, size(d, 1)
    write(s, *) d(i, :)
end do
close(s)
end subroutine

subroutine assert(condition)
! If condition == .false., it aborts the program.
!
! Arguments
! ---------
!
logical, intent(in) :: condition
!
! Example
! -------
!
! call assert(a == 5)

if (.not. condition) call stop_error("Assert failed.")
end subroutine

pure integer function str_int_len(i) result(sz)
! Returns the length of the string representation of 'i'
integer, intent(in) :: i
integer, parameter :: MAX_STR = 100
character(MAX_STR) :: s
! If 's' is too short (MAX_STR too small), Fortan will abort with:
! "Fortran runtime error: End of record"
write(s, '(i0)') i
sz = len_trim(s)
end function

pure function str_int(i) result(s)
! Converts integer "i" to string
integer, intent(in) :: i
character(len=str_int_len(i)) :: s
write(s, '(i0)') i
end function

pure integer function str_real_len(r, fmt) result(sz)
! Returns the length of the string representation of 'i'
real(dp), intent(in) :: r
character(len=*), intent(in) :: fmt
integer, parameter :: MAX_STR = 100
character(MAX_STR) :: s
! If 's' is too short (MAX_STR too small), Fortan will abort with:
! "Fortran runtime error: End of record"
write(s, fmt) r
sz = len_trim(s)
end function

pure function str_real(r) result(s)
! Converts the real number "r" to string with 7 decimal digits.
real(dp), intent(in) :: r
character(len=*), parameter :: fmt="(f0.6)"
character(len=str_real_len(r, fmt)) :: s
write(s, fmt) r
end function

pure function str_real_n(r, n) result(s)
! Converts the real number "r" to string with 'n' decimal digits.
real(dp), intent(in) :: r
integer, intent(in) :: n
character(len=str_real_len(r, "(f0." // str_int(n) // ")")) :: s
write(s, "(f0." // str_int(n) // ")") r
end function

end module
module mesh

! Contains mesh utilities (creating the exponential mesh and its derivatives).

use types, only: dp
use utils, only: stop_error

implicit none

private
public mesh_exp, mesh_exp_deriv, get_mesh_exp_params, mesh_exp_deriv2, &
    linspace

contains

function mesh_exp(r_min, r_max, a, N) result(mesh)
! Generates exponential mesh of N elements on [r_min, r_max]
!
! Arguments
! ---------
!
! The domain [r_min, r_max], the mesh will contain both endpoints:
real(dp), intent(in) :: r_min, r_max
!
! The fraction of the rightmost vs. leftmost elements of the mesh (for a > 1
! this means the "largest/smallest"); The only requirement is a > 0. For a == 1
! a uniform mesh will be returned:
real(dp), intent(in) :: a
!
! The number of elements in the mesh:
integer, intent(in) :: N
!
! Returns
! -------
!
! The generated mesh:
real(dp) :: mesh(N+1)
!
! Note: Every exponential mesh is fully determined by the set of parameters
! (r_min, r_max, a, N). Use the get_mesh_exp_params() subroutine to obtain them
! from the given mesh.
!
! Example
! -------
!
! real(dp) :: r(11)
! r = mesh_exp(0._dp, 50._dp, 1e9_dp, 10)

integer :: i
real(dp) :: alpha, beta
if (a < 0) then
    call stop_error("mesh_exp: a > 0 required")
else if (abs(a - 1) < tiny(1._dp)) then
    alpha = (r_max - r_min) / N
    do i = 1, N+1
        mesh(i) = alpha * (i-1.0_dp) + r_min
    end do
else
    if (N > 1) then
        beta = log(a) / (N-1)
        alpha = (r_max - r_min) / (exp(beta*N) - 1)
        do i = 1, N+1
            mesh(i) = alpha * (exp(beta*(i-1)) - 1) + r_min
        end do
    else if (N == 1) then
        mesh(1) = r_min
        mesh(2) = r_max
    else
        call stop_error("mesh_exp: N >= 1 required")
    end if
end if
end function

function mesh_exp_deriv(r_min, r_max, a, N) result(Rp)
! Generates dR/dt where R(t) is the mesh returned by mesh_exp()
!
! Input parameters the same as for mesh_exp(). The variable "t" is defined by:
! t = 1, 2, ..., N+1
! So it describes a uniform mesh, with a step size 1, and the corresponding
! physical points are given by the R(t) array.
!
! Output parameters:
!     Rp(N+1) ....... dR/dt
real(dp), intent(in) :: r_min
real(dp), intent(in) :: r_max
real(dp), intent(in) :: a
integer, intent(in) :: N
real(dp) :: Rp(N+1)

integer :: i
real(dp) :: alpha, beta
if (a < 0) then
    call stop_error("mesh_exp_deriv: a > 0 required")
else if (abs(a - 1) < tiny(1._dp)) then
    call stop_error("mesh_exp_deriv: a == 1 not implemented")
else
    if (N > 1) then
        beta = log(a)/(N-1)
        alpha = (r_max - r_min) / (exp(beta*N) - 1)
        do i = 1, N+1
            Rp(i) = alpha * beta * exp(beta*(i-1))
        end do
    else
        call stop_error("mesh_exp_deriv: N > 1 required")
    end if
end if
end function

function mesh_exp_deriv2(r_min, r_max, a, N) result(Rpp)
! Generates d^R/dt^2 where R(t) is the mesh returned by mesh_exp()
!
! Input parameters the same as for mesh_exp(). The variable "t" is defined by:
! t = 1, 2, ..., N+1
! So it describes a uniform mesh, with a step size 1, and the corresponding
! physical points are given by the R(t) array.
!
! Output parameters:
!     Rp(N+1) ....... d^2R/dt^2
real(dp), intent(in) :: r_min
real(dp), intent(in) :: r_max
real(dp), intent(in) :: a
integer, intent(in) :: N
real(dp) :: Rpp(N+1)

integer :: i
real(dp) :: alpha, beta
if (a < 0) then
    call stop_error("mesh_exp_deriv2: a > 0 required")
else if (abs(a - 1) < tiny(1._dp)) then
    call stop_error("mesh_exp_deriv2: a == 1 not implemented")
else
    if (N > 1) then
        beta = log(a)/(N-1)
        alpha = (r_max - r_min) / (exp(beta*N) - 1)
        do i = 1, N+1
            Rpp(i) = alpha * beta**2 * exp(beta*(i-1))
        end do
    else
        call stop_error("mesh_exp_deriv2: N > 1 required")
    end if
end if
end function

subroutine get_mesh_exp_params(R, r_min, r_max, a, N)
! Given any exponential mesh R, it determines the get_mesh()'s parameters
!
! This only looks at the number of elements, the leftmost and the rightmost
! elements (so the middle elements are not checked/taken into account).
real(dp), intent(in) :: R(:)
real(dp), intent(out) :: r_min, r_max, a
integer, intent(out) :: N
r_min = R(1)
r_max = R(size(R))
a = (R(size(R)) - R(size(R)-1)) / (R(2) - R(1))
N = size(R) - 1
end subroutine

function linspace(a, b, n) result(s)
real(dp), intent(in) :: a, b
integer, intent(in) :: n
real(dp) :: s(n)
s = mesh_exp(a, b, 1.0_dp, n-1)
end function

end module
module ode1d

! General utilities for solving 1D ODEs. the Adams and rk4 subroutines
! are used by Schroedinger, Dirac and Poisson solvers. The integrate
! function is used at other places in dftatom to calculate integrals of the
! radial density/orbitals.

use types, only: dp
use utils, only: stop_error

implicit none
private
public integrate, normalize, parsefunction, get_n_nodes, get_min_idx, &
        adams_interp_outward, adams_extrapolation_outward, &
        adams_interp_outward_implicit, &
        adams_interp_inward_implicit, &
        get_midpoints, rk4_integrate3, rk4_integrate4, rk4_integrate, &
        integrate_trapz_1, integrate_trapz_3, integrate_trapz_5, &
        integrate_trapz_7, integrate_simpson, integrate_adams

contains

real(dp) function integrate(Rp, f) result(s)
real(dp), intent(in) :: Rp(:), f(:)

! Choose one from the integration rules below:
!s = integrate_trapz_1(Rp, f)
!s = integrate_trapz_3(Rp, f)
!s = integrate_trapz_5(Rp, f)
s = integrate_trapz_7(Rp, f)
!s = integrate_simpson(Rp, f)
!s = integrate_adams(Rp, f)
end function

real(dp) function integrate_trapz_1(Rp, f) result(s)
real(dp), intent(in) :: Rp(:), f(:)

real(dp) :: g(size(Rp))
integer :: N
N = size(Rp)
g = f * Rp
s = (g(1) + g(N)) / 2
s = s + sum(g(2:N-1))
end function

real(dp) function integrate_trapz_3(Rp, f) result(s)
real(dp), intent(in) :: Rp(:), f(:)

real(dp) :: g(size(Rp))
integer :: N
N = size(Rp)
g = f * Rp
s = (9 * (g(1) + g(N)) + 28 * (g(2) + g(N-1)) + 23 * (g(3) + g(N-2))) / 24
s = s + sum(g(4:N-3))
end function

real(dp) function integrate_trapz_5(Rp, f) result(s)
real(dp), intent(in) :: Rp(:), f(:)

real(dp) :: g(size(Rp))
integer :: N
N = size(Rp)
g = f * Rp
s = (  475 * (g(1) + g(N  )) &
    + 1902 * (g(2) + g(N-1)) &
    + 1104 * (g(3) + g(N-2)) &
    + 1586 * (g(4) + g(N-3)) &
    + 1413 * (g(5) + g(N-4)) &
    ) / 1440
s = s + sum(g(6:N-5))
end function

real(dp) function integrate_trapz_7(Rp, f) result(s)
real(dp), intent(in) :: Rp(:), f(:)

real(dp) :: g(size(Rp))
integer :: N
N = size(Rp)
g = f * Rp
s = (  36799 * (g(1) + g(N  )) &
    + 176648 * (g(2) + g(N-1)) &
    +  54851 * (g(3) + g(N-2)) &
    + 177984 * (g(4) + g(N-3)) &
    +  89437 * (g(5) + g(N-4)) &
    + 130936 * (g(6) + g(N-5)) &
    + 119585 * (g(7) + g(N-6)) &
    ) / 120960
s = s + sum(g(8:N-7))
end function

real(dp) function integrate_simpson(Rp, f) result(s)
real(dp), intent(in) :: Rp(:), f(:)

real(dp) :: g(size(Rp))
integer :: i, N
N = size(Rp)
g = f * Rp
s = 0
do i = 2, N-1, 2
    s = s + g(i-1) + 4*g(i) + g(i+1)
end do
s = s / 3
if (modulo(N, 2) == 0) then
    ! If N is even, add the last slice separately
    s = s + (5*g(N) + 8*g(N-1) - g(N-2)) / 12
end if
end function

real(dp) function integrate_adams(Rp, f) result(s)
real(dp), intent(in) :: Rp(:), f(:)

real(dp) :: g(size(Rp))
integer :: i
s = integrate_trapz_1(Rp(:4), f(:4))
g = f * Rp
do i = 4, size(Rp)-1
    s = s + adams_interp_outward(g, i)
end do
end function

subroutine normalize(Rp, Y)
!     normalizes Y inplace on the grid R
!     I.e. int |Y|^2 dr = 1
!     input parameters:
!     Y (array, in, out) .... the unnormalized wavefunction
!     R (array, in) .... the radial grid
!     output parameters:
!     Y is normalized inplace
real(dp), intent(in) :: Rp(:)
real(dp), intent(inout) :: Y(size(Rp))

real(dp) :: S
S = integrate(Rp, Y**2)
S = sqrt(abs(S))
if (S > 0) then
    Y = Y / S
else
    call stop_error("normalize: zero function")
end if
end subroutine

subroutine parsefunction(y, nodes, minidx, positive)
! parses the function y, returns:
! nodes: the number of intersection with the x-axis, not counting
!   the beginning and infinity
! minidx: the index of the last minimum, i.e. the place, where the
!   function was last closest to the x-axis (in absolute value), so for
!   indexes > minidx, the function goes to +- infinity, or possibly to
!   zero in infinity
! positive: true or false, depending if the y is approaching the x-axis
!   in the infinity from above (positive) or below (negative).
! This information is is used in the routine checke to determine, if the
! function lies below or above a certain energy.
real(dp), intent(in) :: y(:)
integer, intent(out) :: nodes, minidx
logical, intent(out) :: positive

nodes = get_n_nodes(y)
minidx = get_min_idx(y)
positive = y(size(y)) > 0
end subroutine

integer function get_n_nodes(y) result(nodes)
! Returns the number of nodes of the function 'y'
real(dp), intent(in) :: y(:)

integer :: last_sign, last_i, i, isy
nodes = 0
last_sign = int(sign(1.0_dp, y(1)))
last_i = -1

do i = 2, size(y)
  isy = int(sign(1.0_dp, y(i)))
  if (isy == -last_sign) then
      last_sign = isy
      last_i = i - 1
      nodes = nodes + 1
  end if
end do
end function

integer function get_min_idx(y) result(k)
! Returns the index of the last minimum of the function 'y'
real(dp), intent(in) :: y(:)
k = size(y)
do while (abs(y(k-1)) < abs(y(k)))
  k = k-1
  if (k == 1) exit
end do
k = k - 1
end function

real(dp) function adams_extrapolation_outward(y, i) result(r)
! Adams extrapolation formula
real(dp), intent(in) :: y(:)
integer, intent(in) :: i
r = +(55*y(i) - 59*y(i-1) + 37*y(i-2) - 9*y(i-3)) / 24
end function

real(dp) function adams_interp_outward(y, i) result(r)
! Adams interpolation formula
real(dp), intent(in) :: y(:)
integer, intent(in) :: i
r = +(9*y(i+1) + 19*y(i) - 5*y(i-1) + y(i-2)) / 24
end function

real(dp) function adams_interp_outward_implicit(y, i) result(r)
! Adams interpolation formula for implicit method
real(dp), intent(in) :: y(:)
integer, intent(in) :: i
r = +(19*y(i) - 5*y(i-1) + y(i-2)) / 24
end function

real(dp) function adams_interp_inward_implicit(y, i) result(r)
! Adams interpolation formula for implicit method
real(dp), intent(in) :: y(:)
integer, intent(in) :: i
r = -(19*y(i) - 5*y(i+1) + y(i+2)) / 24
end function

subroutine interp(t, X, n, Y, val)
!     Interpolates the x, y points to estimate the value at the point "t".
!     val (out) ...... the estimated function value at the point "t".
!     t (in).......... the "x" value at which to estimate the value
!     X (array, in) .. the x-values of the points
!     Y (array, in) .. the y-values of the points
!     n (in) ......... the length of the arrays X and Y
real(dp), intent(in) :: t
integer, intent(in) :: n
real(dp), intent(in) :: X(n), Y(n)
real(dp), intent(out) :: val
real(dp) :: f, denum
integer :: i, j
val = 0
do j = 1, n
    f = 1
    denum = 1
    do i=1, n
        if (i == j) cycle
        f = f * (t-X(i))
        denum = denum * (X(j)-X(i))
    end do
    val = val + Y(j) * f / denum
end do
end subroutine


subroutine get_val(f, x, R, n, V, i)
! returns the interpolated value of f(x), where f is defined on the
! grid R
! input parameters
! R ... grid
! n ... length of the grid
! f ... function defined on the grid R
! x ... point at which to interpolate
! i ... the integer number of the radial point at which "x" lies
! output parameters
! V ... the interpolated function value
integer, intent(in) :: n
real(dp), intent(in) :: f(n), x, R(n)
real(dp), intent(out) :: V
integer, intent(in) :: i

integer :: j1, j2, n1, n2
if (n < 4) call stop_error("get_val: n >= 4 required")
j1 = i-1
j2 = j1+1

n1 = j1-1
n2 = j2+1
if (n1 < 1) then
    n2 = n2-n1+1
    n1 = 1
end if
if (n2 > n) then
    n1 = n1-(n2-n)
    n2 = n
end if
call interp(x, r(n1:n2), n2-n1+1, f(n1:n2), V)
end subroutine

function get_midpoints(R, V) result(Vmid)
real(dp), intent(in) :: R(:), V(:)
real(dp) :: Vmid(size(R)-1)
integer :: i
if (.not.(size(R) == size(V))) then
    call stop_error("get_midpoints: incorrect array sizes")
end if
do i = 1, size(R) - 1
    call get_val(V, (R(i) + R(i+1))/2, R, size(R), Vmid(i), i+1)
end do
end function

subroutine rk4_integrate3(R, y0, C1, C2, C1mid, C2mid, max_val, y1, y2, imax)
! Integrates the following set of equations outwards:
! dy1/dx =           y2
! dy2/dx = C1 + C2 * y2
! The above system can be equivalently written as a second order ODE:
! y1'' - C2 * y1' = C1
! The coefficients C1 and C2 are passed in as arrays, so they can have any
! dependence on R. For example for a Poisson equation of the form:
! V'' + 2 * V' / R = -4*pi*n
! we would get C1 = -4*pi*n, C2 = -2/R
real(dp), intent(in) :: R(:) ! Grid
real(dp), intent(in) :: y0(:) ! Initial condition
! Coefficients C1 and C2 at grid points and midpoints:
real(dp), intent(in) :: C1(:), C2(:), C1mid(:), C2mid(:)
! Maximum value (if y1 > max_val, the integration stops)
real(dp), intent(in) :: max_val
! Solution y1 and y2
real(dp), intent(out) :: y1(:), y2(:)
! The integration stops at R(imax)
integer, intent(out) :: imax

integer :: i
integer :: n
real(dp), dimension(size(y0)) :: dym, dyt, yt, dydx, y
real(dp) :: h

n = size(R)
y = y0
y1(1) = y(1)
y2(1) = y(2)
do i = 2, n
    ! rk4 step size
    h = R(i)-R(i-1)

    ! Do rk4 step:
    dydx(1) =                      y(2)
    dydx(2) = C1(i-1)  + C2(i-1) * y(2)
    yt = y + h/2 * dydx
    dyt(1) =                           yt(2)
    dyt(2) = C1mid(i-1) + C2mid(i-1) * yt(2)
    yt = y + h/2 * dyt
    dym(1) =                           yt(2)
    dym(2) = C1mid(i-1) + C2mid(i-1) * yt(2)
    yt = y + h * dym
    dym = dyt + dym
    dyt(1) =                 yt(2)
    dyt(2) = C1(i) + C2(i) * yt(2)
    y = y + h/6 * (dydx + dyt + 2*dym)

    y1(i) = y(1)
    y2(i) = y(2)
    if (abs(y(1)) >= max_val) then
        imax = i
        return
    end if
end do
imax = n
end subroutine

subroutine rk4_integrate4(R, y0, C, Cmid, max_val, y1, y2, imax)
! Integrates the following set of equations outwards:
! dy1/dx = C(:, 1, 1) * y1 + C(:, 1, 2) * y2
! dy2/dx = C(:, 2, 1) * y1 + C(:, 2, 2) * y2
real(dp), intent(in) :: R(:) ! Grid
real(dp), intent(in) :: y0(:) ! Initial condition
! Coefficients C1 and C2 at grid points and midpoints:
real(dp), intent(in) :: C(:, :, :), Cmid(:, :, :)
! Maximum value (if y1 > max_val, the integration stops)
real(dp), intent(in) :: max_val
! Solution y1 and y2
real(dp), intent(out) :: y1(:), y2(:)
! The integration stops at R(imax)
integer, intent(out) :: imax

integer :: i
integer :: n
real(dp), dimension(size(y0)) :: dym, dyt, yt, dydx, y
real(dp) :: h

n = size(R)
y = y0
y1(1) = y(1)
y2(1) = y(2)
do i = 2, n
    ! rk4 step size
    h = R(i)-R(i-1)

    ! Do rk4 step:
    dydx(1) = C(i-1, 1, 1) * y(1) + C(i-1, 1, 2) * y(2)
    dydx(2) = C(i-1, 2, 1) * y(1) + C(i-1, 2, 2) * y(2)
    !dydx = matmul(C(i-1, :, :), y)
    yt = y + h/2 * dydx
    dyt(1) = Cmid(i-1, 1, 1) * yt(1) + Cmid(i-1, 1, 2) * yt(2)
    dyt(2) = Cmid(i-1, 2, 1) * yt(1) + Cmid(i-1, 2, 2) * yt(2)
    !dyt = matmul(Cmid(i-1, :, :), yt)
    yt = y + h/2 * dyt
    dym(1) = Cmid(i-1, 1, 1) * yt(1) + Cmid(i-1, 1, 2) * yt(2)
    dym(2) = Cmid(i-1, 2, 1) * yt(1) + Cmid(i-1, 2, 2) * yt(2)
    !dym = matmul(Cmid(i-1, :, :), yt)
    yt = y + h * dym
    dym = dyt + dym
    dyt(1) = C(i, 1, 1) * yt(1) + C(i, 1, 2) * yt(2)
    dyt(2) = C(i, 2, 1) * yt(1) + C(i, 2, 2) * yt(2)
    !dyt = matmul(C(i, :, :), yt)
    y = y + h/6 * (dydx + dyt + 2*dym)

    y1(i) = y(1)
    y2(i) = y(2)
    if (abs(y(1)) >= max_val .or. abs(y(2)) >= max_val) then
        imax = i
        return
    end if
end do
imax = n
end subroutine

subroutine rk4_integrate(R, y0, C1, C2, C1mid, C2mid, max_val, y1, y2, imax)
! Integrates the following set of equations outwards:
! dy1/dx =                y2
! dy2/dx = C1 * y1 + C2 * y2
real(dp), intent(in) :: R(:) ! Grid
real(dp), intent(in) :: y0(:) ! Initial condition
! Coefficients C1 and C2 at grid points and midpoints:
real(dp), intent(in) :: C1(:), C2(:), C1mid(:), C2mid(:)
! Maximum value (if y1 > max_val, the integration stops)
real(dp), intent(in) :: max_val
! Solution y1 and y2
real(dp), intent(out) :: y1(:), y2(:)
! The integration stops at R(imax)
integer, intent(out) :: imax

integer :: i
integer :: n
real(dp), dimension(size(y0)) :: dym, dyt, yt, dydx, y
real(dp) :: h

n = size(R)
y = y0
y1(1) = y(1)
y2(1) = y(2)
do i = 2, n
    ! rk4 step size
    h = R(i)-R(i-1)

    ! Do rk4 step:
    dydx(1) =                            y(2)
    dydx(2) = C1(i-1) * y(1) + C2(i-1) * y(2)
    yt = y + h/2 * dydx
    dyt(1) =                                   yt(2)
    dyt(2) = C1mid(i-1) * yt(1) + C2mid(i-1) * yt(2)
    yt = y + h/2 * dyt
    dym(1) =                                   yt(2)
    dym(2) = C1mid(i-1) * yt(1) + C2mid(i-1) * yt(2)
    yt = y + h * dym
    dym = dyt + dym
    dyt(1) =                         yt(2)
    dyt(2) = C1(i) * yt(1) + C2(i) * yt(2)
    y = y + h/6 * (dydx + dyt + 2*dym)

    y1(i) = y(1)
    y2(i) = y(2)
    if (abs(y(1)) >= max_val) then
        imax = i
        return
    end if
end do
imax = n
end subroutine

end module
module energies

! Calculates Hydrogen nonrelativistic and relativistic energies (exact),
! Thomas-Fermi (TF) energies (only very approximate), TF potential and charge
! density (very accurate).

use types, only: dp
use utils, only: stop_error
use constants, only: pi
implicit none
private
public E_nl, thomas_fermi_potential, get_tf_energies, get_hydrogen_energies, &
    thomas_fermi_density

contains

real(dp) function E_nl(c, n, l, Z, relat)
! Calculates exact energy for the radial Schroedinger/Dirac equations
real(dp), intent(in) :: c ! speed of light in atomic units
integer, intent(in) :: n, l, Z, relat
! quantum numbers (n, l), atomic number (z)
! relat == 0 ... Schroedinger equation
! relat == 2 ... Dirac equation, spin up
! relat == 3 ... Dirac equation, spin down

integer :: kappa
real(dp) :: beta
if (.not. (l >= 0)) call stop_error("'l' must be positive or zero")
if (.not. (n > l)) call stop_error("'n' must be greater than 'l'")
if (l == 0 .and. relat == 3) call stop_error("Spin must be up for l==0.")
if (relat == 0) then
    E_nl = - Z**2 / (2.0_dp * n**2)
else
    if (relat == 2) then
        kappa = -l - 1
    else
        kappa = l
    end if
    beta = sqrt(kappa**2 - (Z/c)**2)
    E_nl = c**2/sqrt(1 + (Z/c)**2/(n - abs(kappa) + beta)**2) - c**2
end if
end function

function thomas_fermi_potential(R, Z, cut) result(V)
! Generalized Thomas-Fermi atomic potential
real(dp), intent(in) :: R(:) ! Radial grid
integer, intent(in) :: Z     ! Atomic number
logical, intent(in), optional :: cut ! Cut the potential, default .true.
real(dp) :: x(size(R)), Z_eff(size(R)), V(size(R))
real(dp) :: alpha, beta, gamma

x = R * (128*Z/(9*pi**2)) ** (1.0_dp/3)
! Z_eff(x) = Z * phi(x), where phi(x) satisfies the Thomas-Fermi equation:
!   phi'' = phi**(3/2) / sqrt(x)
! with boundary conditions:
!   phi(0)  = 1
!   phi(oo) = 0
! There is no analytic solution, but one can solve this approximately. We use:
! http://arxiv.org/abs/physics/0511017
alpha = 0.7280642371_dp
beta = -0.5430794693_dp
gamma = 0.3612163121_dp
Z_eff = Z * (1 + alpha*sqrt(x) + beta*x*exp(-gamma*sqrt(x)))**2 * &
    exp(-2*alpha*sqrt(x))
! This keeps all the eigenvalues of the radial problem negative:
if (.not. present(cut)) where (Z_eff < 1) Z_eff = 1
V = -Z_eff / r
end function

function thomas_fermi_density(R, Z) result(rho)
! Generalized Thomas-Fermi atomic potential
real(dp), intent(in) :: R(:) ! Radial grid
integer, intent(in) :: Z     ! Atomic number
real(dp) :: V(size(R)), rho(size(R))
V = thomas_fermi_potential(R, Z, .false.)
rho = -1 / (3*pi**2) * (-2*V)**(3._dp/2)
end function

function get_tf_energies(Z, no, fo) result(E)
integer, intent(in) :: Z, no(:)
real(dp), intent(in) :: fo(:)
real(dp) :: E(size(no))

integer :: Zeff, i
Zeff = Z + 1
do i = 1, size(no)
    if (i > 1) then
        if (no(i) < no(i-1)) call stop_error("State order wrong")
    end if
    Zeff = Zeff - int(fo(i))
    if (Zeff <= 0) call stop_error("Negative ions not allowed")
    E(i) = -(1.0_dp * Zeff / no(i))**2/2
end do
end function

function get_hydrogen_energies(Z, no) result(E)
integer, intent(in) :: Z, no(:)
real(dp) :: E(size(no))
integer :: i
do i = 1, size(no)
    E(i) = -1.0_dp * Z**2 / (2*no(i)**2)
end do
end function

end module
module rpoisson

! Routines in this module solve the radial Poisson equation outward using
! the predictor-corrector method (with Adams extrapolation/interpolation).

use types, only: dp
use utils, only: stop_error
use constants, only: pi
use ode1d, only: adams_extrapolation_outward, adams_interp_outward
use ode1d, only: integrate, get_midpoints, rk4_integrate3

implicit none

private
public rpoisson_outward_pc

contains

function rpoisson_outward_pc(R, Rp, rho) result(V)
! Solves the equation V''(r) + 2/r*V'(r) = -4*pi*rho
!
! Uses predictor corrector Adams method.
!
! It rewrites it to the equivalent system of first order ODEs on a uniform
! grid:
!   u1 = V
!   u2 = V'
!   u1p = u2 * Rp
!   u2p = -(4*pi*rho + 2*u2/r) * Rp
! and integrates outward using Adams method. The initial conditions are:
!   V (R(1)) = u1(1) = 4*pi * \int r * rho(r) dr
!   V'(R(1)) = u2(1) = 0
real(dp), intent(in) :: R(:), Rp(:), rho(:)
real(dp) :: V(size(R))

real(dp), dimension(size(R)) :: u1, u2, u1p, u2p
integer :: N, i, it
integer, parameter :: max_it = 2
real(dp) :: rho_mid(3)

N = size(R)
rho_mid = get_midpoints(R(:4), rho(:4))
call rpoisson_outward_rk4(rho(:4), rho_mid, R(:4), &
    4*pi*integrate(Rp, rho*R), &
    0.0_dp, &
    u1(:4), u2(:4))

u1p(:4) = u2(:4) * Rp(:4)
u2p(:4) = -(4*pi*rho(:4) + 2*u2(:4)/R(:4)) * Rp(:4)

do i = 4, N-1
    u1(i+1)  = u1(i)  + adams_extrapolation_outward(u1p, i)
    u2(i+1)  = u2(i)  + adams_extrapolation_outward(u2p, i)
    do it = 1, max_it
        u1p(i+1) = +Rp(i+1) * u2(i+1)
        u2p(i+1) = -Rp(i+1) * (4*pi*rho(i+1) + 2*u2(i+1)/R(i+1))
        u1(i+1)  = u1(i)  + adams_interp_outward(u1p, i)
        u2(i+1)  = u2(i)  + adams_interp_outward(u2p, i)
    end do
end do
V = u1
end function

subroutine rpoisson_outward_rk4(density, density_mid, R, V0, V0d, V, Vd)
! Solves V''(r) + 2/r*V'(r) = -4*pi*density (in this form) with initial
! conditions V(R(1)) = V0 and V'(R(1)) = V0d using 4th order Runge-Kutta method
! by rewriting it to the equivalent first order ODEs (see the documentation
! of rk4_integrate3() for more details). Returns V (value) and Vd (derivative).
real(dp), intent(in), dimension(:) :: density, density_mid ! density at the
    ! mesh points R and at midpoints
real(dp), intent(in), dimension(:) :: R ! radial grid
real(dp), intent(in) :: V0  ! value of V(r) at r=R(1)
real(dp), intent(in) :: V0d ! value of V'(r) at r=R(1)
real(dp), intent(out), dimension(:) :: V, Vd  ! V(r) and V'(r) on the grid R

real(dp) :: y(2)
real(dp), dimension(size(R)) :: C1, C2
real(dp), dimension(size(R)-1) :: C1mid, C2mid
real(dp), dimension(size(R)-1) :: Rmid
integer :: imax

y(1) = V0
y(2) = V0d

C1 = -4*pi*density
C2 = -2 / R
Rmid = (R(:size(R)-1) + R(2:)) / 2
C1mid = -4*pi*density_mid
C2mid = -2 / Rmid
call rk4_integrate3(R, y, C1, C2, C1mid, C2mid, 1e10_dp, V, Vd, imax)
if (imax /= size(R)) call stop_error("Poisson solver diverged.")
end subroutine

end module
module rschroed

! Routines in this module solve the radial Schroedinger equation outward and
! inward using the implicit Adams method.

use types, only: dp
use ode1d, only: adams_interp_outward_implicit, &
    adams_interp_inward_implicit, get_midpoints, rk4_integrate
use utils, only: stop_error

implicit none
private
public schroed_outward_adams, schroed_inward_adams

contains

subroutine schroed_outward_adams(l, Z, E, R, Rp, V, P, Q, imax)
! Integrates the Schrodinger equation outward using Adams 4th order method
!
! It integrates the Schroedinger equation in the P(r), Q(r) form outwards using
! predictor-corrector:
! P' = Q
! Q' = P'' = C * P
! where C = 2*(V-E) + l*(l+1)/R**2
!
! Returns P(r), Q(r).
!
! It tranforms the problem to a uniform mesh 1 <= t <= N + 1, defined by
! R(t) and Rp(t) = dR/dt and Rpp(t) = d^2R/dt^2:
!
! u(t)   = P(R(t))
! up(t)  = du/dt  = dP/dR * dR/dt             = Q * Rp
! upp(t) = dup/dt = dQ/dR * Rp^2 + Q * dRp/dt = C*P*Rp^2 + Q * Rpp
!
! So
!
! up  = u * Rp
! upp = u * C * Rp^2 + up * Rpp / Rp
!
! For example if Rp = al*R, Rpp = al^2 * R, we get:
!
! up  = u * al * R
! upp = u * C * al^2 * R^2 + up * al

integer, intent(in) :: l
integer, intent(in) :: Z
real(dp), intent(in) :: E
real(dp), intent(in) :: R(:), Rp(:)
real(dp), intent(in) :: V(:)
real(dp), intent(out) :: P(:), Q(:)
real(dp), parameter :: max_val = 1e6_dp
integer, intent(out) :: imax ! The integration was carried to R(imax)

real(dp), dimension(size(R)) :: C, u1, u2, u1p, u2p, Vmid
integer :: i
real(dp) :: lambda, Delta, M(2, 2), u1_tmp, u2_tmp

if (size(R) < 5) call stop_error("size(R) < 5")
if (.not. (size(R) == size(Rp) .and. size(R) == size(V) .and. &
    size(R) == size(P) .and. size(R) == size(P) .and. size(R) == size(Q))) then
    call stop_error("Array sizes mismatch")
end if
C = (l*(l+1)/R**2 + 2 * (V-E))
Vmid(:3) = get_midpoints(R(:4), V(:4))
call integrate_rschroed_rk4(l, Z, E, R(:4), V(:4), Vmid(:3), &
    u1(:4), u2(:4), imax)
!u1(1:4) = R(1:4) ** (l+1)
!u2(1:4) = (l+1) * R(1:4) ** l
u1p(1:4) = Rp(1:4)          * u2(1:4)
u2p(1:4) = Rp(1:4) * C(1:4) * u1(1:4)

do i = 4, size(R)-1
    u1p(i) = Rp(i)        * u2(i)
    u2p(i) = Rp(i) * C(i) * u1(i)
    u1_tmp  = u1(i) + adams_interp_outward_implicit(u1p, i)
    u2_tmp  = u2(i) + adams_interp_outward_implicit(u2p, i)

    lambda = 9.0_dp / 24
    Delta = 1 - lambda**2 * C(i+1) * Rp(i+1)**2
    M(1, 1) = 1 / Delta
    M(2, 1) = lambda * C(i+1) * Rp(i+1) / Delta
    M(1, 2) = lambda * Rp(i+1) / Delta
    M(2, 2) = 1 / Delta

    u1(i+1) = M(1, 1) * u1_tmp + M(1, 2) * u2_tmp
    u2(i+1) = M(2, 1) * u1_tmp + M(2, 2) * u2_tmp
    if (abs(u1(i+1)) >= max_val .or. abs(u2(i+1)) >= max_val) then
        P = u1
        Q = u2
        imax = i
        return
    end if
end do
P = u1
Q = u2
imax = size(R)
end subroutine

subroutine schroed_inward_adams(l, E, R, Rp, V, P, Q, imin)
! Integrates the Schrodinger equation inward using Adams 4th order method
!
! It integrates the Schroedinger equation in the P(r), Q(r) form inwards using
! predictor-corrector:
! P' = Q
! Q' = P'' = (2*(V-E) + l*(l+1)/R**2) * P
!
! Returns P(r), Q(r).
!
! Important note: This only works for exponential meshes, where the mesh
! marameter (as defined by mesh_exp()) is equal to "a = (rmax/rmin)**((N-1)/N)".
! Otherwise it will produce wrong answer.
integer, intent(in) :: l
real(dp), intent(in) :: E
real(dp), intent(in) :: R(:), Rp(:)
real(dp), intent(in) :: V(:)
real(dp), intent(out) :: P(:), Q(:)
real(dp), parameter :: max_val = 1e300_dp
integer, intent(out) :: imin

real(dp), dimension(size(R)) :: C, u1, u2, u1p, u2p
integer :: i, i_max
real(dp) :: lambda, Delta, M(2, 2), u1_tmp, u2_tmp
real(dp) :: R_max

C = (l*(l+1)/R**2 + 2 * (V-E))

i_max = size(R)-4
if (i_max < 4) call stop_error("imax < 4")
lambda = sqrt(-2*E)
! We require that exp(-lambda*(R-R(1)) ~ epsilon(1.0_dp),
! if we start further from
! the origin, it might sometimes blow up, if we start closer, we might not get
! as precise asymptotic.
! It follows that R ~ R(1)-log(epsilon(1.0_dp)) / lambda
R_max = R(1)-log(epsilon(1.0_dp))/lambda
do while (R(i_max) > R_max)
    if (i_max == 2) then
        call stop_error("Can't start the inward integration")
    end if
    i_max = i_max - 1
end do

u1(i_max:i_max+4) = exp(-lambda * (R(i_max:i_max+4)-R(1)))
u2(i_max:i_max+4) = - lambda * u1(i_max:i_max+4)
u1p(i_max:i_max+4) = Rp(i_max:i_max+4)                * u2(i_max:i_max+4)
u2p(i_max:i_max+4) = Rp(i_max:i_max+4) * C(i_max:i_max+4) * u1(i_max:i_max+4)

do i = i_max, 2, -1
    u1p(i) = Rp(i)        * u2(i)
    u2p(i) = Rp(i) * C(i) * u1(i)
    u1_tmp  = u1(i) + adams_interp_inward_implicit(u1p, i)
    u2_tmp  = u2(i) + adams_interp_inward_implicit(u2p, i)

    lambda = -9.0_dp / 24
    Delta = 1 - lambda**2 * C(i-1) * Rp(i-1)**2
    M(1, 1) = 1 / Delta
    M(2, 1) = lambda * C(i-1) * Rp(i-1) / Delta
    M(1, 2) = lambda * Rp(i-1) / Delta
    M(2, 2) = 1 / Delta

    u1(i-1) = M(1, 1) * u1_tmp + M(1, 2) * u2_tmp
    u2(i-1) = M(2, 1) * u1_tmp + M(2, 2) * u2_tmp
    if (abs(u1(i-1)) >= max_val .or. abs(u2(i-1)) >= max_val) then
        P = u1
        Q = u2
        P(i_max+1:) = 0
        Q(i_max+1:) = 0
        imin = i
        return
    end if
end do
P = u1
Q = u2
P(i_max+4:) = 0
Q(i_max+4:) = 0
imin = 1
end subroutine

subroutine integrate_rschroed_rk4(l, Z, E, R, V, Vmid, P, Q, imax)
! Integrates the Schrodinger equation outward using Runge-Kutta 4th order method
!
! It integrates the Schroedinger equation in the R(r) form outwards:
! R'' = -2/R * R' + (2*(V-E) + l*(l+1)/R**2) * R
!
! Returns P(r), Q(r), where these are defined as:
! P(r) = r*R(r)
! Q(r) = P'(r) = r * R'(r) + R(r)
! where R(r) is the radial solution.
integer, intent(in) :: l
integer, intent(in) :: Z
real(dp), intent(in) :: E
real(dp), intent(in) :: R(:)
real(dp), intent(in) :: V(:), Vmid(:)
real(dp), intent(out) :: P(:), Q(:)
integer, intent(out) :: imax ! The integration was carried to R(imax)

real(dp), parameter :: max_val = 1e6_dp
real(dp) :: y0(2), y1(size(R)), y2(size(R))
real(dp), dimension(size(R)) :: C1, C2
real(dp), dimension(size(R)-1) :: C1mid, C2mid
real(dp), dimension(size(R)-1) :: Rmid

! y(:) are values of the components (2) of the equation, in our case:
! y(1) = R, y(2) = R'
! dydx(:) are the derivatives of the components (2) of the equation

if (l == 0) then
    y0(1) = 1-Z*R(1)
    y0(2) = -Z
else
    y0(1) = R(1)**l
    y0(2) = l*R(1)**(l-1)
end if
if (size(V) /= size(Vmid) + 1) call stop_error("Vmid size is wrong")

C1 = 2*(V-E) + l*(l+1)/R**2
C2 = -2/R
Rmid = (R(:size(R)-1) + R(2:)) / 2
C1mid = 2*(Vmid-E) + l*(l+1)/Rmid**2
C2mid = -2/Rmid
call rk4_integrate(R, y0, C1, C2, C1mid, C2mid, max_val, y1, y2, imax)
P(:imax) = y1(:imax)*R(:imax) ! P(r) = r * R(r)
Q(:imax) = y2(:imax)*R(:imax) + y1(:imax) ! Q(r) = P'(r) = r * R'(r) + R(r)
end subroutine

end module
module rdirac

! Routines in this module solve the radial Dirac equation outward and
! inward using the implicit Adams method.

use types, only: dp
use ode1d, only: adams_interp_outward_implicit, &
    adams_interp_inward_implicit, get_midpoints, rk4_integrate4
use utils, only: stop_error

implicit none
private
public dirac_outward_adams, dirac_inward_adams


contains

subroutine dirac_outward_adams(c, kappa, Z, E, R, Rp, V, P, Q, imax)
!integrates the Dirac eq, returns r*R, where R is the radial
!solution.
! input parameters:
! kappa .... the kappa in the Dirac eq.
! Z .... the nucleus charge in Hartree atomic units
! E .... the energy at which to integration the equation
! R .... radial grid
! V .... potential on the radial grid
! c .... speed of light
! output parameters:
! Q .... f-component of the radial dirac wave function
! P .... g-component of the radial dirac wave function
real(dp), intent(in) :: c
integer, intent(in) :: kappa
integer, intent(in) :: Z
real(dp), intent(in) :: E
real(dp), intent(in) :: R(:), Rp(:)
real(dp), intent(in) :: V(:)
real(dp), intent(out) :: Q(:)
real(dp), intent(out) :: P(:)
integer, intent(out) :: imax

real(dp), parameter :: max_val = 1e6_dp
real(dp), dimension(size(R), 2, 2) :: Ctot

real(dp), dimension(size(R)) :: u1, u2, u1p, u2p
integer :: i
real(dp) :: lambda, Delta, M(2, 2), u1_tmp, u2_tmp
real(dp) :: Vmid(3)

if (size(R) < 4) call stop_error("size(R) <= 4")
Vmid = get_midpoints(R(:4), V(:4))
call integrate_radial_dirac_r_rk4(c, kappa, Z, E, R(:4), V(:4), Vmid, &
    u1(:4), u2(:4), imax)
if (imax /= 4) call stop_error("rk4 failed")

Ctot(:, 1, 1) = -kappa / R
Ctot(:, 2, 2) = +kappa / R
Ctot(:, 1, 2) = +(E-V)/c + 2*c
Ctot(:, 2, 1) = -(E-V)/c

u1p(:4) = Rp(:4) * (Ctot(:4, 1, 1) * u1(:4) + Ctot(:4, 1, 2) * u2(:4))
u2p(:4) = Rp(:4) * (Ctot(:4, 2, 1) * u1(:4) + Ctot(:4, 2, 2) * u2(:4))

do i = 4, size(R)-1
    u1p(i) = Rp(i) * (Ctot(i, 1, 1)*u1(i) + Ctot(i, 1, 2)*u2(i))
    u2p(i) = Rp(i) * (Ctot(i, 2, 1)*u1(i) + Ctot(i, 2, 2)*u2(i))
    u1_tmp  = u1(i) + adams_interp_outward_implicit(u1p, i)
    u2_tmp  = u2(i) + adams_interp_outward_implicit(u2p, i)

    lambda = 9.0_dp / 24
    Delta = 1 - lambda**2 * Rp(i+1)**2 * (Ctot(i+1, 1, 2) * Ctot(i+1, 2, 1) &
        -Ctot(i+1, 1, 1) * Ctot(i+1, 2, 2))
    M(1, 1) = (1 - lambda * Rp(i+1) * Ctot(i+1, 2, 2)) / Delta
    M(2, 1) = lambda * Rp(i+1) * Ctot(i+1, 2, 1) / Delta
    M(1, 2) = lambda * Rp(i+1) * Ctot(i+1, 1, 2) / Delta
    M(2, 2) = (1 - lambda * Rp(i+1) * Ctot(i+1, 1, 1)) / Delta

    u1(i+1) = M(1, 1) * u1_tmp + M(1, 2) * u2_tmp
    u2(i+1) = M(2, 1) * u1_tmp + M(2, 2) * u2_tmp
    if (abs(u1(i+1)) >= max_val .or. abs(u2(i+1)) >= max_val) then
        P = u1
        Q = u2
        imax = i
        return
    end if
end do
P = u1
Q = u2
imax = size(R)
end subroutine

subroutine dirac_inward_adams(c, kappa, E, R, Rp, V, P, Q, imin)
!integrates the Dirac eq. inwards, returns r*R, where R is the radial
!solution.
! input parameters:
! kappa .... the kappa in the Dirac eq.
! E .... the energy at which to integration the equation
! R .... radial grid
! V .... potential on the radial grid
! c .... speed of light
! output parameters:
! f .... f-component of the radial dirac wave function
! P .... g-component of the radial dirac wave function
real(dp), intent(in) :: c
integer, intent(in) :: kappa
real(dp), intent(in) :: E
real(dp), intent(in) :: R(:), Rp(:)
real(dp), intent(in) :: V(:)
real(dp), intent(out) :: Q(:)
real(dp), intent(out) :: P(:)
integer, intent(out) :: imin

integer :: nr
integer :: i_max
real(dp), parameter :: max_val = 1e20_dp
real(dp) :: lambda
real(dp), dimension(size(R), 2, 2) :: Ctot
real(dp), dimension(size(R)) :: u1, u2, u1p, u2p
integer :: i
real(dp) :: Delta, M(2, 2), u1_tmp, u2_tmp
real(dp) :: R_max

nr = size(R)

if (E > 0) call stop_error("E < 0 required")

i_max = nr-4
if (i_max < 2) call stop_error("size(R) too small to start inward integraion")
lambda = sqrt(-2*E-E**2/c**2)
! We require that exp(-lambda*(R-R(1)) ~ epsilon(1.0_dp),
! if we start further from
! the origin, it might sometimes blow up, if we start closer, we might not get
! as precise asymptotic.
! It follows that R ~ R(1)-log(epsilon(1.0_dp)) / lambda
R_max = R(1)-log(epsilon(1.0_dp))/lambda
do while (R(i_max) > R_max)
    if (i_max == 2) then
        print *, "E =", E, "lambda =", lambda
        call stop_error("Can't start the inward integration")
    end if
    i_max = i_max - 1
end do

u1(i_max+4:) = 0
u2(i_max+4:) = 0

u1(i_max:i_max+4) = exp(-lambda * (R(i_max:i_max+4)-R(1))) / sqrt(-E/(E+2*c**2))
u2(i_max:i_max+4) = -exp(-lambda * (R(i_max:i_max+4)-R(1)))

Ctot(:, 1, 1) = -kappa / R
Ctot(:, 2, 2) = +kappa / R
Ctot(:, 1, 2) = +(E-V)/c + 2*c
Ctot(:, 2, 1) = -(E-V)/c

u1p(i_max:i_max+4) = Rp(i_max:i_max+4) * &
    (Ctot(i_max:i_max+4, 1, 1)*u1(i_max:i_max+4) &
        + Ctot(i_max:i_max+4, 1, 2) * u2(i_max:i_max+4))
u2p(i_max:i_max+4) = Rp(i_max:i_max+4) * &
    (Ctot(i_max:i_max+4, 2, 1)*u1(i_max:i_max+4) &
        + Ctot(i_max:i_max+4, 2, 2) * u2(i_max:i_max+4))

do i = i_max, 2, -1
    u1p(i) = Rp(i) * (Ctot(i, 1, 1)*u1(i) + Ctot(i, 1, 2)*u2(i))
    u2p(i) = Rp(i) * (Ctot(i, 2, 1)*u1(i) + Ctot(i, 2, 2)*u2(i))
    u1_tmp  = u1(i) + adams_interp_inward_implicit(u1p, i)
    u2_tmp  = u2(i) + adams_interp_inward_implicit(u2p, i)

    lambda = -9.0_dp / 24
    Delta = 1 - lambda**2 * Rp(i-1)**2 * (Ctot(i-1, 1, 2) * Ctot(i-1, 2, 1) &
        -Ctot(i-1, 1, 1) * Ctot(i-1, 2, 2))
    M(1, 1) = (1 - lambda * Rp(i-1) * Ctot(i-1, 2, 2)) / Delta
    M(2, 1) = lambda * Rp(i-1) * Ctot(i-1, 2, 1) / Delta
    M(1, 2) = lambda * Rp(i-1) * Ctot(i-1, 1, 2) / Delta
    M(2, 2) = (1 - lambda * Rp(i-1) * Ctot(i-1, 1, 1)) / Delta

    u1(i-1) = M(1, 1) * u1_tmp + M(1, 2) * u2_tmp
    u2(i-1) = M(2, 1) * u1_tmp + M(2, 2) * u2_tmp
    if (abs(u1(i-1)) >= max_val .or. abs(u2(i-1)) >= max_val) then
        P = u1
        Q = u2
        imin = i
        return
    end if
end do
P = u1
Q = u2
imin = 1
end subroutine

real(dp) recursive function a_k(n, lambda, sigma, zeta, kappa, c) result(r)
integer, intent(in) :: n, kappa
real(dp), intent(in) :: lambda, sigma, c, zeta
if (n < 1) then
    r = 0
    call stop_error("a_k: n >= 1 required")
else
    r = c/(n*lambda) * (kappa + (n-sigma)*sigma*lambda/zeta - zeta*lambda/c**2)
    r = r * b_k(n, lambda, sigma, zeta, kappa, c)
end if
end function

real(dp) recursive function b_k(k, lambda, sigma, zeta, kappa, c) result(r)
integer, intent(in) :: k, kappa
real(dp), intent(in) :: lambda, sigma, c, zeta
integer :: n
if (k < 1) then
    r = 0
    call stop_error("b_k: n >=1 required")
else if (k == 1) then
    r = 1/(2*c) * (kappa + zeta/lambda)
else
    n = k-1
    r = 1/(2*n*lambda) * (kappa**2 - (n-sigma)**2 - zeta**2/c**2) * &
        b_k(n, lambda, sigma, zeta, kappa, c)
end if
end function

function get_asymptotic(r, E, c, kappa, zeta, n_terms, norm)
! Calculates the Dirac asymptotic with 'n_terms' terms
! n_terms ... 0, 1, 2, 3, ...
! With n_terms=0, we get the simplest asymptotic, with high n_terms, we get a
! very precise value
!
! Example (calculate 20 terms):
!    zeta = -V(i_max)*R(i_max)
!    Y = get_asymptotic(R(i_max), E, c, kappa, zeta, 20, .true.)
real(dp), intent(in) :: r, E, c, zeta
integer, intent(in) :: kappa, n_terms
logical, intent(in) :: norm ! .true. ... normalize the asymptotics
real(dp) :: get_asymptotic(2)

real(dp) :: lambda, sigma, a_term, b_term
real(dp), parameter :: norm_constant = 1e-12_dp
integer :: i
lambda = sqrt(c**2 - E**2/c**2)
sigma = E*zeta/(c**2*lambda)
a_term = 1
b_term = 0
do i = 1, n_terms
    a_term = a_term + a_k(i, lambda, sigma, zeta, kappa, c) / r**i
    b_term = b_term + b_k(i, lambda, sigma, zeta, kappa, c) / r**i
end do
a_term = a_term * sqrt((c**2+E)/(2*c**2))
b_term = b_term * sqrt((c**2-E)/(2*c**2))
get_asymptotic(1) = (a_term + b_term)
get_asymptotic(2) = (a_term - b_term)
if (norm) then
    ! Normalized, so that P(r) = norm_constant:
    get_asymptotic = get_asymptotic / get_asymptotic(1) * norm_constant
else
    ! Correct asymptotic form:
    get_asymptotic = get_asymptotic * r**sigma * exp(-lambda*r)
end if
end function

subroutine integrate_radial_dirac_r_rk4(c, kappa, Z, E, R, V, Vmid, P, Q, imax)
!integrates the Dirac eq, returns r*R, where R is the radial
!solution.
! input parameters:
! kappa .... the kappa in the Dirac eq.
! Z .... the nucleus charge in Hartree atomic units
! E .... the energy at which to integration the equation
! R .... radial grid
! V .... potential on the radial grid
! c .... speed of light
! output parameters:
! Q .... f-component of the radial dirac wave function
! P .... g-component of the radial dirac wave function
real(dp), intent(in) :: c
integer, intent(in) :: kappa
integer, intent(in) :: Z
real(dp), intent(in) :: E
real(dp), intent(in) :: R(:)
real(dp), intent(in) :: V(:), Vmid(:)
real(dp), intent(out) :: Q(:)
real(dp), intent(out) :: P(:)
integer, intent(out) :: imax

real(dp), parameter :: max_val = 1e6_dp
real(dp) :: y(2)
real(dp), dimension(size(R), 2, 2) :: Ctot
real(dp), dimension(size(R)-1, 2, 2) :: Cmid
real(dp), dimension(size(R)-1) :: Rmid

real(dp) :: beta, Z1
integer :: l

beta = sqrt(kappa**2-(Z/c)**2)
if (Z /= 0) then
    y(1) = R(1)**beta
    y(2) = R(1)**beta * c * (beta + kappa) / Z
else
    Z1 = V(1)
    if (kappa < 0) then
        l = -kappa-1
        y(1) = +R(1)**(l+1)
        y(2) = +R(1)**(l+2) * (E + Z1) / (c*(2*l+3))
    else
        l = kappa
        y(1) = -R(1)**(l+2) * (E + Z1) / (c*(2*l+1))
        y(2) = +R(1)**(l+1)
    end if
end if

Ctot(:, 1, 1) = -kappa / R
Ctot(:, 2, 2) = +kappa / R
Ctot(:, 1, 2) = +(E-V)/c + 2*c
Ctot(:, 2, 1) = -(E-V)/c

Rmid = (R(:size(R)-1) + R(2:)) / 2
Cmid(:, 1, 1) = -kappa / Rmid
Cmid(:, 2, 2) = +kappa / Rmid
Cmid(:, 1, 2) = +(E-Vmid)/c + 2*c
Cmid(:, 2, 1) = -(E-Vmid)/c
call rk4_integrate4(R, y, Ctot, Cmid, max_val, P, Q, imax)
end subroutine


end module
module states

! This module lists nonrelativistic and relativistic atomic configurations.
! The nonrelativistic configurations are the same as at NIST [1] and are simply
! hardcoded in the subroutine for each atom. The relativistic configuration is
! then calculated from the nonrelativistic by splitting the occupancy according
! to the degeneracy (see the soubroutine for more info).
!
! [1] "Local-density-functional calculations of the energy of atoms,"
! S. Kotochigova, Z.H. Levine, E.L. Shirley, M.D. Stiles, and C.W. Clark,
! Phys. Rev.  A 55, 191-199 (1997).

use types, only: dp
use utils, only: stop_error
implicit none
private
public get_atomic_states_nonrel, get_atomic_states_rel

contains

subroutine get_atomic_states_nonrel(Z, no, lo, fo)
! Returns all electron states of the form (n, l, f) for a given Z
integer, intent(in) :: Z ! atomic number
integer, pointer :: no(:), lo(:) ! quantum numbers "n" and "l"
real(dp), pointer :: fo(:) ! occupancy of the (n, l) state
! Note: sum(fo) == Z

integer :: n

select case (Z)

    case (1)
        n = 1
        allocate(no(n), lo(n), fo(n))
        no = (/ 1 /)
        lo = (/ 0 /)
        fo = (/ 1 /)

    case (2)
        n = 1
        allocate(no(n), lo(n), fo(n))
        no = (/ 1 /)
        lo = (/ 0 /)
        fo = (/ 2 /)

    case (3)
        n = 2
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2 /)
        lo = (/ 0, 0 /)
        fo = (/ 2, 1 /)

    case (4)
        n = 2
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2 /)
        lo = (/ 0, 0 /)
        fo = (/ 2, 2 /)

    case (5)
        n = 3
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2 /)
        lo = (/ 0, 0, 1 /)
        fo = (/ 2, 2, 1 /)

    case (6)
        n = 3
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2 /)
        lo = (/ 0, 0, 1 /)
        fo = (/ 2, 2, 2 /)

    case (7)
        n = 3
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2 /)
        lo = (/ 0, 0, 1 /)
        fo = (/ 2, 2, 3 /)

    case (8)
        n = 3
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2 /)
        lo = (/ 0, 0, 1 /)
        fo = (/ 2, 2, 4 /)

    case (9)
        n = 3
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2 /)
        lo = (/ 0, 0, 1 /)
        fo = (/ 2, 2, 5 /)

    case (10)
        n = 3
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2 /)
        lo = (/ 0, 0, 1 /)
        fo = (/ 2, 2, 6 /)

    case (11)
        n = 4
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3 /)
        lo = (/ 0, 0, 1, 0 /)
        fo = (/ 2, 2, 6, 1 /)

    case (12)
        n = 4
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3 /)
        lo = (/ 0, 0, 1, 0 /)
        fo = (/ 2, 2, 6, 2 /)

    case (13)
        n = 5
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3 /)
        lo = (/ 0, 0, 1, 0, 1 /)
        fo = (/ 2, 2, 6, 2, 1 /)

    case (14)
        n = 5
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3 /)
        lo = (/ 0, 0, 1, 0, 1 /)
        fo = (/ 2, 2, 6, 2, 2 /)

    case (15)
        n = 5
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3 /)
        lo = (/ 0, 0, 1, 0, 1 /)
        fo = (/ 2, 2, 6, 2, 3 /)

    case (16)
        n = 5
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3 /)
        lo = (/ 0, 0, 1, 0, 1 /)
        fo = (/ 2, 2, 6, 2, 4 /)

    case (17)
        n = 5
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3 /)
        lo = (/ 0, 0, 1, 0, 1 /)
        fo = (/ 2, 2, 6, 2, 5 /)

    case (18)
        n = 5
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3 /)
        lo = (/ 0, 0, 1, 0, 1 /)
        fo = (/ 2, 2, 6, 2, 6 /)

    case (19)
        n = 6
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 4 /)
        lo = (/ 0, 0, 1, 0, 1, 0 /)
        fo = (/ 2, 2, 6, 2, 6, 1 /)

    case (20)
        n = 6
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 4 /)
        lo = (/ 0, 0, 1, 0, 1, 0 /)
        fo = (/ 2, 2, 6, 2, 6, 2 /)

    case (21)
        n = 7
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 3, 4 /)
        lo = (/ 0, 0, 1, 0, 1, 2, 0 /)
        fo = (/ 2, 2, 6, 2, 6, 1, 2 /)

    case (22)
        n = 7
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 3, 4 /)
        lo = (/ 0, 0, 1, 0, 1, 2, 0 /)
        fo = (/ 2, 2, 6, 2, 6, 2, 2 /)

    case (23)
        n = 7
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 3, 4 /)
        lo = (/ 0, 0, 1, 0, 1, 2, 0 /)
        fo = (/ 2, 2, 6, 2, 6, 3, 2 /)

    case (24)
        n = 7
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 3, 4 /)
        lo = (/ 0, 0, 1, 0, 1, 2, 0 /)
        fo = (/ 2, 2, 6, 2, 6, 5, 1 /)

    case (25)
        n = 7
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 3, 4 /)
        lo = (/ 0, 0, 1, 0, 1, 2, 0 /)
        fo = (/ 2, 2, 6, 2, 6, 5, 2 /)

    case (26)
        n = 7
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 3, 4 /)
        lo = (/ 0, 0, 1, 0, 1, 2, 0 /)
        fo = (/ 2, 2, 6, 2, 6, 6, 2 /)

    case (27)
        n = 7
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 3, 4 /)
        lo = (/ 0, 0, 1, 0, 1, 2, 0 /)
        fo = (/ 2, 2, 6, 2, 6, 7, 2 /)

    case (28)
        n = 7
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 3, 4 /)
        lo = (/ 0, 0, 1, 0, 1, 2, 0 /)
        fo = (/ 2, 2, 6, 2, 6, 8, 2 /)

    case (29)
        n = 7
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 3, 4 /)
        lo = (/ 0, 0, 1, 0, 1, 2, 0 /)
        fo = (/ 2, 2, 6, 2, 6, 10, 1 /)

    case (30)
        n = 7
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 3, 4 /)
        lo = (/ 0, 0, 1, 0, 1, 2, 0 /)
        fo = (/ 2, 2, 6, 2, 6, 10, 2 /)

    case (31)
        n = 8
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 3, 4, 4 /)
        lo = (/ 0, 0, 1, 0, 1, 2, 0, 1 /)
        fo = (/ 2, 2, 6, 2, 6, 10, 2, 1 /)

    case (32)
        n = 8
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 3, 4, 4 /)
        lo = (/ 0, 0, 1, 0, 1, 2, 0, 1 /)
        fo = (/ 2, 2, 6, 2, 6, 10, 2, 2 /)

    case (33)
        n = 8
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 3, 4, 4 /)
        lo = (/ 0, 0, 1, 0, 1, 2, 0, 1 /)
        fo = (/ 2, 2, 6, 2, 6, 10, 2, 3 /)

    case (34)
        n = 8
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 3, 4, 4 /)
        lo = (/ 0, 0, 1, 0, 1, 2, 0, 1 /)
        fo = (/ 2, 2, 6, 2, 6, 10, 2, 4 /)

    case (35)
        n = 8
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 3, 4, 4 /)
        lo = (/ 0, 0, 1, 0, 1, 2, 0, 1 /)
        fo = (/ 2, 2, 6, 2, 6, 10, 2, 5 /)

    case (36)
        n = 8
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 3, 4, 4 /)
        lo = (/ 0, 0, 1, 0, 1, 2, 0, 1 /)
        fo = (/ 2, 2, 6, 2, 6, 10, 2, 6 /)

    case (37)
        n = 9
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 3, 4, 4, 5 /)
        lo = (/ 0, 0, 1, 0, 1, 2, 0, 1, 0 /)
        fo = (/ 2, 2, 6, 2, 6, 10, 2, 6, 1 /)

    case (38)
        n = 9
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 3, 4, 4, 5 /)
        lo = (/ 0, 0, 1, 0, 1, 2, 0, 1, 0 /)
        fo = (/ 2, 2, 6, 2, 6, 10, 2, 6, 2 /)

    case (39)
        n = 10
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 3, 4, 4, 4, 5 /)
        lo = (/ 0, 0, 1, 0, 1, 2, 0, 1, 2, 0 /)
        fo = (/ 2, 2, 6, 2, 6, 10, 2, 6, 1, 2 /)

    case (40)
        n = 10
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 3, 4, 4, 4, 5 /)
        lo = (/ 0, 0, 1, 0, 1, 2, 0, 1, 2, 0 /)
        fo = (/ 2, 2, 6, 2, 6, 10, 2, 6, 2, 2 /)

    case (41)
        n = 10
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 3, 4, 4, 4, 5 /)
        lo = (/ 0, 0, 1, 0, 1, 2, 0, 1, 2, 0 /)
        fo = (/ 2, 2, 6, 2, 6, 10, 2, 6, 4, 1 /)

    case (42)
        n = 10
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 3, 4, 4, 4, 5 /)
        lo = (/ 0, 0, 1, 0, 1, 2, 0, 1, 2, 0 /)
        fo = (/ 2, 2, 6, 2, 6, 10, 2, 6, 5, 1 /)

    case (43)
        n = 10
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 3, 4, 4, 4, 5 /)
        lo = (/ 0, 0, 1, 0, 1, 2, 0, 1, 2, 0 /)
        fo = (/ 2, 2, 6, 2, 6, 10, 2, 6, 5, 2 /)

    case (44)
        n = 10
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 3, 4, 4, 4, 5 /)
        lo = (/ 0, 0, 1, 0, 1, 2, 0, 1, 2, 0 /)
        fo = (/ 2, 2, 6, 2, 6, 10, 2, 6, 7, 1 /)

    case (45)
        n = 10
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 3, 4, 4, 4, 5 /)
        lo = (/ 0, 0, 1, 0, 1, 2, 0, 1, 2, 0 /)
        fo = (/ 2, 2, 6, 2, 6, 10, 2, 6, 8, 1 /)

    case (46)
        n = 9
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 3, 4, 4, 4 /)
        lo = (/ 0, 0, 1, 0, 1, 2, 0, 1, 2 /)
        fo = (/ 2, 2, 6, 2, 6, 10, 2, 6, 10 /)

    case (47)
        n = 10
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 3, 4, 4, 4, 5 /)
        lo = (/ 0, 0, 1, 0, 1, 2, 0, 1, 2, 0 /)
        fo = (/ 2, 2, 6, 2, 6, 10, 2, 6, 10, 1 /)

    case (48)
        n = 10
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 3, 4, 4, 4, 5 /)
        lo = (/ 0, 0, 1, 0, 1, 2, 0, 1, 2, 0 /)
        fo = (/ 2, 2, 6, 2, 6, 10, 2, 6, 10, 2 /)

    case (49)
        n = 11
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 3, 4, 4, 4, 5, 5 /)
        lo = (/ 0, 0, 1, 0, 1, 2, 0, 1, 2, 0, 1 /)
        fo = (/ 2, 2, 6, 2, 6, 10, 2, 6, 10, 2, 1 /)

    case (50)
        n = 11
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 3, 4, 4, 4, 5, 5 /)
        lo = (/ 0, 0, 1, 0, 1, 2, 0, 1, 2, 0, 1 /)
        fo = (/ 2, 2, 6, 2, 6, 10, 2, 6, 10, 2, 2 /)

    case (51)
        n = 11
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 3, 4, 4, 4, 5, 5 /)
        lo = (/ 0, 0, 1, 0, 1, 2, 0, 1, 2, 0, 1 /)
        fo = (/ 2, 2, 6, 2, 6, 10, 2, 6, 10, 2, 3 /)

    case (52)
        n = 11
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 3, 4, 4, 4, 5, 5 /)
        lo = (/ 0, 0, 1, 0, 1, 2, 0, 1, 2, 0, 1 /)
        fo = (/ 2, 2, 6, 2, 6, 10, 2, 6, 10, 2, 4 /)

    case (53)
        n = 11
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 3, 4, 4, 4, 5, 5 /)
        lo = (/ 0, 0, 1, 0, 1, 2, 0, 1, 2, 0, 1 /)
        fo = (/ 2, 2, 6, 2, 6, 10, 2, 6, 10, 2, 5 /)

    case (54)
        n = 11
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 3, 4, 4, 4, 5, 5 /)
        lo = (/ 0, 0, 1, 0, 1, 2, 0, 1, 2, 0, 1 /)
        fo = (/ 2, 2, 6, 2, 6, 10, 2, 6, 10, 2, 6 /)

    case (55)
        n = 12
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 3, 4, 4, 4, 5, 5, 6 /)
        lo = (/ 0, 0, 1, 0, 1, 2, 0, 1, 2, 0, 1, 0 /)
        fo = (/ 2, 2, 6, 2, 6, 10, 2, 6, 10, 2, 6, 1 /)

    case (56)
        n = 12
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 3, 4, 4, 4, 5, 5, 6 /)
        lo = (/ 0, 0, 1, 0, 1, 2, 0, 1, 2, 0, 1, 0 /)
        fo = (/ 2, 2, 6, 2, 6, 10, 2, 6, 10, 2, 6, 2 /)

    case (57)
        n = 13
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 3, 4, 4, 4, 5, 5, 5, 6 /)
        lo = (/ 0, 0, 1, 0, 1, 2, 0, 1, 2, 0, 1, 2, 0 /)
        fo = (/ 2, 2, 6, 2, 6, 10, 2, 6, 10, 2, 6, 1, 2 /)

    case (58)
        n = 14
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 3, 4, 4, 4, 4, 5, 5, 5, 6 /)
        lo = (/ 0, 0, 1, 0, 1, 2, 0, 1, 2, 3, 0, 1, 2, 0 /)
        fo = (/ 2, 2, 6, 2, 6, 10, 2, 6, 10, 1, 2, 6, 1, 2 /)

    case (59)
        n = 13
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 3, 4, 4, 4, 4, 5, 5, 6 /)
        lo = (/ 0, 0, 1, 0, 1, 2, 0, 1, 2, 3, 0, 1, 0 /)
        fo = (/ 2, 2, 6, 2, 6, 10, 2, 6, 10, 3, 2, 6, 2 /)

    case (60)
        n = 13
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 3, 4, 4, 4, 4, 5, 5, 6 /)
        lo = (/ 0, 0, 1, 0, 1, 2, 0, 1, 2, 3, 0, 1, 0 /)
        fo = (/ 2, 2, 6, 2, 6, 10, 2, 6, 10, 4, 2, 6, 2 /)

    case (61)
        n = 13
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 3, 4, 4, 4, 4, 5, 5, 6 /)
        lo = (/ 0, 0, 1, 0, 1, 2, 0, 1, 2, 3, 0, 1, 0 /)
        fo = (/ 2, 2, 6, 2, 6, 10, 2, 6, 10, 5, 2, 6, 2 /)

    case (62)
        n = 13
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 3, 4, 4, 4, 4, 5, 5, 6 /)
        lo = (/ 0, 0, 1, 0, 1, 2, 0, 1, 2, 3, 0, 1, 0 /)
        fo = (/ 2, 2, 6, 2, 6, 10, 2, 6, 10, 6, 2, 6, 2 /)

    case (63)
        n = 13
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 3, 4, 4, 4, 4, 5, 5, 6 /)
        lo = (/ 0, 0, 1, 0, 1, 2, 0, 1, 2, 3, 0, 1, 0 /)
        fo = (/ 2, 2, 6, 2, 6, 10, 2, 6, 10, 7, 2, 6, 2 /)

    case (64)
        n = 14
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 3, 4, 4, 4, 4, 5, 5, 5, 6 /)
        lo = (/ 0, 0, 1, 0, 1, 2, 0, 1, 2, 3, 0, 1, 2, 0 /)
        fo = (/ 2, 2, 6, 2, 6, 10, 2, 6, 10, 7, 2, 6, 1, 2 /)

    case (65)
        n = 13
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 3, 4, 4, 4, 4, 5, 5, 6 /)
        lo = (/ 0, 0, 1, 0, 1, 2, 0, 1, 2, 3, 0, 1, 0 /)
        fo = (/ 2, 2, 6, 2, 6, 10, 2, 6, 10, 9, 2, 6, 2 /)

    case (66)
        n = 13
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 3, 4, 4, 4, 4, 5, 5, 6 /)
        lo = (/ 0, 0, 1, 0, 1, 2, 0, 1, 2, 3, 0, 1, 0 /)
        fo = (/ 2, 2, 6, 2, 6, 10, 2, 6, 10, 10, 2, 6, 2 /)

    case (67)
        n = 13
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 3, 4, 4, 4, 4, 5, 5, 6 /)
        lo = (/ 0, 0, 1, 0, 1, 2, 0, 1, 2, 3, 0, 1, 0 /)
        fo = (/ 2, 2, 6, 2, 6, 10, 2, 6, 10, 11, 2, 6, 2 /)

    case (68)
        n = 13
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 3, 4, 4, 4, 4, 5, 5, 6 /)
        lo = (/ 0, 0, 1, 0, 1, 2, 0, 1, 2, 3, 0, 1, 0 /)
        fo = (/ 2, 2, 6, 2, 6, 10, 2, 6, 10, 12, 2, 6, 2 /)

    case (69)
        n = 13
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 3, 4, 4, 4, 4, 5, 5, 6 /)
        lo = (/ 0, 0, 1, 0, 1, 2, 0, 1, 2, 3, 0, 1, 0 /)
        fo = (/ 2, 2, 6, 2, 6, 10, 2, 6, 10, 13, 2, 6, 2 /)

    case (70)
        n = 13
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 3, 4, 4, 4, 4, 5, 5, 6 /)
        lo = (/ 0, 0, 1, 0, 1, 2, 0, 1, 2, 3, 0, 1, 0 /)
        fo = (/ 2, 2, 6, 2, 6, 10, 2, 6, 10, 14, 2, 6, 2 /)

    case (71)
        n = 14
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 3, 4, 4, 4, 4, 5, 5, 5, 6 /)
        lo = (/ 0, 0, 1, 0, 1, 2, 0, 1, 2, 3, 0, 1, 2, 0 /)
        fo = (/ 2, 2, 6, 2, 6, 10, 2, 6, 10, 14, 2, 6, 1, 2 /)

    case (72)
        n = 14
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 3, 4, 4, 4, 4, 5, 5, 5, 6 /)
        lo = (/ 0, 0, 1, 0, 1, 2, 0, 1, 2, 3, 0, 1, 2, 0 /)
        fo = (/ 2, 2, 6, 2, 6, 10, 2, 6, 10, 14, 2, 6, 2, 2 /)

    case (73)
        n = 14
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 3, 4, 4, 4, 4, 5, 5, 5, 6 /)
        lo = (/ 0, 0, 1, 0, 1, 2, 0, 1, 2, 3, 0, 1, 2, 0 /)
        fo = (/ 2, 2, 6, 2, 6, 10, 2, 6, 10, 14, 2, 6, 3, 2 /)

    case (74)
        n = 14
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 3, 4, 4, 4, 4, 5, 5, 5, 6 /)
        lo = (/ 0, 0, 1, 0, 1, 2, 0, 1, 2, 3, 0, 1, 2, 0 /)
        fo = (/ 2, 2, 6, 2, 6, 10, 2, 6, 10, 14, 2, 6, 4, 2 /)

    case (75)
        n = 14
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 3, 4, 4, 4, 4, 5, 5, 5, 6 /)
        lo = (/ 0, 0, 1, 0, 1, 2, 0, 1, 2, 3, 0, 1, 2, 0 /)
        fo = (/ 2, 2, 6, 2, 6, 10, 2, 6, 10, 14, 2, 6, 5, 2 /)

    case (76)
        n = 14
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 3, 4, 4, 4, 4, 5, 5, 5, 6 /)
        lo = (/ 0, 0, 1, 0, 1, 2, 0, 1, 2, 3, 0, 1, 2, 0 /)
        fo = (/ 2, 2, 6, 2, 6, 10, 2, 6, 10, 14, 2, 6, 6, 2 /)

    case (77)
        n = 14
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 3, 4, 4, 4, 4, 5, 5, 5, 6 /)
        lo = (/ 0, 0, 1, 0, 1, 2, 0, 1, 2, 3, 0, 1, 2, 0 /)
        fo = (/ 2, 2, 6, 2, 6, 10, 2, 6, 10, 14, 2, 6, 7, 2 /)

    case (78)
        n = 14
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 3, 4, 4, 4, 4, 5, 5, 5, 6 /)
        lo = (/ 0, 0, 1, 0, 1, 2, 0, 1, 2, 3, 0, 1, 2, 0 /)
        fo = (/ 2, 2, 6, 2, 6, 10, 2, 6, 10, 14, 2, 6, 9, 1 /)

    case (79)
        n = 14
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 3, 4, 4, 4, 4, 5, 5, 5, 6 /)
        lo = (/ 0, 0, 1, 0, 1, 2, 0, 1, 2, 3, 0, 1, 2, 0 /)
        fo = (/ 2, 2, 6, 2, 6, 10, 2, 6, 10, 14, 2, 6, 10, 1 /)

    case (80)
        n = 14
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 3, 4, 4, 4, 4, 5, 5, 5, 6 /)
        lo = (/ 0, 0, 1, 0, 1, 2, 0, 1, 2, 3, 0, 1, 2, 0 /)
        fo = (/ 2, 2, 6, 2, 6, 10, 2, 6, 10, 14, 2, 6, 10, 2 /)

    case (81)
        n = 15
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 3, 4, 4, 4, 4, 5, 5, 5, 6, 6 /)
        lo = (/ 0, 0, 1, 0, 1, 2, 0, 1, 2, 3, 0, 1, 2, 0, 1 /)
        fo = (/ 2, 2, 6, 2, 6, 10, 2, 6, 10, 14, 2, 6, 10, 2, 1 /)

    case (82)
        n = 15
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 3, 4, 4, 4, 4, 5, 5, 5, 6, 6 /)
        lo = (/ 0, 0, 1, 0, 1, 2, 0, 1, 2, 3, 0, 1, 2, 0, 1 /)
        fo = (/ 2, 2, 6, 2, 6, 10, 2, 6, 10, 14, 2, 6, 10, 2, 2 /)

    case (83)
        n = 15
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 3, 4, 4, 4, 4, 5, 5, 5, 6, 6 /)
        lo = (/ 0, 0, 1, 0, 1, 2, 0, 1, 2, 3, 0, 1, 2, 0, 1 /)
        fo = (/ 2, 2, 6, 2, 6, 10, 2, 6, 10, 14, 2, 6, 10, 2, 3 /)

    case (84)
        n = 15
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 3, 4, 4, 4, 4, 5, 5, 5, 6, 6 /)
        lo = (/ 0, 0, 1, 0, 1, 2, 0, 1, 2, 3, 0, 1, 2, 0, 1 /)
        fo = (/ 2, 2, 6, 2, 6, 10, 2, 6, 10, 14, 2, 6, 10, 2, 4 /)

    case (85)
        n = 15
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 3, 4, 4, 4, 4, 5, 5, 5, 6, 6 /)
        lo = (/ 0, 0, 1, 0, 1, 2, 0, 1, 2, 3, 0, 1, 2, 0, 1 /)
        fo = (/ 2, 2, 6, 2, 6, 10, 2, 6, 10, 14, 2, 6, 10, 2, 5 /)

    case (86)
        n = 15
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 3, 4, 4, 4, 4, 5, 5, 5, 6, 6 /)
        lo = (/ 0, 0, 1, 0, 1, 2, 0, 1, 2, 3, 0, 1, 2, 0, 1 /)
        fo = (/ 2, 2, 6, 2, 6, 10, 2, 6, 10, 14, 2, 6, 10, 2, 6 /)

    case (87)
        n = 16
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 3, 4, 4, 4, 4, 5, 5, 5, 6, 6, 7 /)
        lo = (/ 0, 0, 1, 0, 1, 2, 0, 1, 2, 3, 0, 1, 2, 0, 1, 0 /)
        fo = (/ 2, 2, 6, 2, 6, 10, 2, 6, 10, 14, 2, 6, 10, 2, 6, 1 /)

    case (88)
        n = 16
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 3, 4, 4, 4, 4, 5, 5, 5, 6, 6, 7 /)
        lo = (/ 0, 0, 1, 0, 1, 2, 0, 1, 2, 3, 0, 1, 2, 0, 1, 0 /)
        fo = (/ 2, 2, 6, 2, 6, 10, 2, 6, 10, 14, 2, 6, 10, 2, 6, 2 /)

    case (89)
        n = 17
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 3, 4, 4, 4, 4, 5, 5, 5, 6, 6, 6, 7 /)
        lo = (/ 0, 0, 1, 0, 1, 2, 0, 1, 2, 3, 0, 1, 2, 0, 1, 2, 0 /)
        fo = (/ 2, 2, 6, 2, 6, 10, 2, 6, 10, 14, 2, 6, 10, 2, 6, 1, 2 /)

    case (90)
        n = 17
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 3, 4, 4, 4, 4, 5, 5, 5, 6, 6, 6, 7 /)
        lo = (/ 0, 0, 1, 0, 1, 2, 0, 1, 2, 3, 0, 1, 2, 0, 1, 2, 0 /)
        fo = (/ 2, 2, 6, 2, 6, 10, 2, 6, 10, 14, 2, 6, 10, 2, 6, 2, 2 /)

    case (91)
        n = 18
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 3, 4, 4, 4, 4, 5, 5, 5, 5, 6, 6, 6, 7 /)
        lo = (/ 0, 0, 1, 0, 1, 2, 0, 1, 2, 3, 0, 1, 2, 3, 0, 1, 2, 0 /)
        fo = (/ 2, 2, 6, 2, 6, 10, 2, 6, 10, 14, 2, 6, 10, 2, 2, 6, 1, 2 /)

    case (92)
        n = 18
        allocate(no(n), lo(n), fo(n))
        no = (/ 1, 2, 2, 3, 3, 3, 4, 4, 4, 4, 5, 5, 5, 5, 6, 6, 6, 7 /)
        lo = (/ 0, 0, 1, 0, 1, 2, 0, 1, 2, 3, 0, 1, 2, 3, 0, 1, 2, 0 /)
        fo = (/ 2, 2, 6, 2, 6, 10, 2, 6, 10, 14, 2, 6, 10, 3, 2, 6, 1, 2 /)

    case default
        print *, "Z =", Z
        call stop_error("Z not supported.")
end select
end subroutine

subroutine get_atomic_states_rel(Z, no, lo, so, fo)
! Returns all relativistic electron states of the form
! (n, l, s, f) for a given Z
! We just take the non-relativistic occupation fo(:) for each l-level and
! in the relativistic case, each l-level for l > 0 is split into j=l+1/2 (so=1,
! degeneracy 2l+2) and j=l-1/2 (so=0, degeneracy 2l) sublevels. The occupancy
! is split according to the degeneracy, so fo*(2l+2)/(2l+2+2l) goes into the
! so=1 sublevel and fo*2l/(2l+2+2l) goes into the so=0 sublevel.
integer, intent(in) :: Z ! atomic number
integer, pointer :: no(:), lo(:) ! quantum numbers "n" and "l"
integer, pointer :: so(:) ! spin (1..up or 0..down)
real(dp), pointer :: fo(:) ! occupancy of the (n, l, s) state
! Note: sum(fo) == Z

integer, pointer :: no2(:), lo2(:)
real(dp), pointer :: fo2(:)
! This needs to hold all atomic states (29 for Uranium), so 100 should be a
! very safe value for all purposes (the subroutine will ask to increase this
! value if it is too low):
integer, parameter :: MAX_STATES=100
integer :: no_tmp(MAX_STATES), lo_tmp(MAX_STATES), so_tmp(MAX_STATES)
real(dp) :: fo_tmp(MAX_STATES)
integer :: i, j
call get_atomic_states_nonrel(Z, no2, lo2, fo2)
j = 1
do i = 1, size(no2)
    ! In the l > 0 case below, we are filling "j" and "j+1" elements of the
    ! arrays, so we need to make sure we fit into the preallocated arrays:
    if (j + 1 > MAX_STATES) then
        call stop_error("get_atomic_states_rel: increase MAX_STATES")
    end if
    if (lo2(i) == 0) then
        no_tmp(j) = no2(i)
        lo_tmp(j) = lo2(i)
        fo_tmp(j) = fo2(i)
        so_tmp(j) = 1
    else
        no_tmp(j) = no2(i)
        lo_tmp(j) = lo2(i)
        fo_tmp(j) = fo2(i) * (2*lo2(i)) / (2*(2*lo2(i)+1))
        so_tmp(j) = 0
        j = j + 1
        no_tmp(j) = no2(i)
        lo_tmp(j) = lo2(i)
        fo_tmp(j) = fo2(i) * (2*lo2(i)+2) / (2*(2*lo2(i)+1))
        so_tmp(j) = 1
    end if
    j = j + 1
end do
j = j - 1
allocate(no(j), lo(j), fo(j), so(j))
no(:) = no_tmp(:j)
lo(:) = lo_tmp(:j)
fo(:) = fo_tmp(:j)
so(:) = so_tmp(:j)
deallocate(no2, lo2, fo2)
end subroutine

end module
module mixings

! This module contains SCF mixing algorithms.

use types, only: dp
use constants, only: pi
use dft_data, only: dft_data_t
use utils, only: stop_error
use ode1d, only: integrate
implicit none
private
public mixing_linear, mixing_linear_adapt, mixing_anderson

contains

function mixing_linear(R, x0, max_iter, alpha, d)
! Finds "x" so that R(x) = 0, uses x0 as the initial estimate
real(dp), intent(in) :: x0(:), alpha
integer, intent(in) :: max_iter
type(dft_data_t), intent(inout) :: d ! Data passed to "F"
real(dp) :: mixing_linear(size(x0))
interface
    function R(x, i, d)
    use types
    use dft_data
    implicit none
    real(dp), intent(in) :: x(:) ! "x"
    integer, intent(in) :: i ! iteration #
    type(dft_data_t), intent(inout) :: d ! F's data
    real(dp) :: R(size(x))
    end function
end interface

real(dp), dimension(size(x0)) :: x_i
integer :: i
x_i = x0
do i = 1, max_iter
    x_i = x_i + alpha * R(x_i, i, d)
end do
mixing_linear = x_i
end function

function mixing_linear_adapt(R, x0, max_iter, alpha, d)
! Finds "x" so that F(x) = 0, uses x0 as the initial estimate
real(dp), intent(in) :: x0(:)
type(dft_data_t), intent(inout) :: d ! Data passed to "F"
integer, intent(in) :: max_iter
real(dp) :: mixing_linear_adapt(size(x0)), alpha
interface
    function R(x, i, d)
    use types
    use dft_data
    implicit none
    real(dp), intent(in) :: x(:) ! "x"
    integer, intent(in) :: i ! iteration #
    type(dft_data_t), intent(inout) :: d ! F's data
    real(dp) :: R(size(x))
    end function
end interface

real(dp), parameter :: alpha_max = 1.0_dp ! mixing parameter
real(dp), dimension(size(x0)) :: x_m, R_m, R_mm1, beta
integer :: i, j
x_m = x0
beta(:) = alpha
do i = 1, max_iter
    R_m = R(x_m, i, d)
    x_m = x_m + beta * R_m
    if (i > 1) then
        do j = 1, size(beta)
            if (R_mm1(j) * R_m(j) > 0) then
                beta(j) = beta(j) + alpha
                if (beta(j) > alpha_max) beta(j) = alpha_max
            else
                beta(j) = alpha
            end if
        end do
    end if
    R_mm1 = R_m
end do
mixing_linear_adapt = x_m
end function

function mixing_anderson(R, x0, max_iter, energy_crit, d, alpha, eps)
! Finds "x" so that R(x) = 0, uses x0 as the initial estimate
real(dp), intent(in) :: x0(:)
integer, intent(in) :: max_iter
logical, intent(in) :: energy_crit
type(dft_data_t), intent(inout) :: d ! Data passed to "F"
real(dp), intent(in) :: alpha
real(dp), intent(in) :: eps
real(dp) :: mixing_anderson(size(x0))
interface
    function R(x, i, d)
    use types
    use dft_data
    implicit none
    real(dp), intent(in) :: x(:) ! "x"
    integer, intent(in) :: i ! iteration #
    type(dft_data_t), intent(inout) :: d ! F's data
    real(dp) :: R(size(x))
    end function
end interface

real(dp), dimension(size(x0)) :: x_i, x1_i, R_i, R1_i, delta_R, delta_x
real(dp) :: beta
real(dp) :: sn, sd
real(dp) :: ks_energies(size(d%ks_energies))
real(dp) :: x_i_norm, R_i_norm
real(dp) :: err_old, err, L2_err
integer :: i
x_i = x0
if (energy_crit) then
    ks_energies = d%ks_energies
    err_old = 1e12_dp
end if
do i = 1, max_iter
    R_i = R(x_i, i, d)
    if (energy_crit) then
        ! L2 norm of the "input" potential:
        x_i_norm = sqrt(4*pi*integrate(d%Rp, x_i**2 * d%R**2))
        ! L2 norm of the "output-input" potential:
        R_i_norm = sqrt(4*pi*integrate(d%Rp, R_i**2 * d%R**2))
        if (x_i_norm < 1e-12_dp) x_i_norm = 1e-12_dp
        L2_err = R_i_norm / x_i_norm
        err = maxval(abs(ks_energies - d%ks_energies))
        !print *, i, L2_err, err
        ! Do at least 3 iterations
        if (i >= 3 .and. L2_err < 5e-5_dp) then
            if (err < eps .and. err_old < eps) then
                mixing_anderson = x_i
                return
            end if
        end if
        ks_energies = d%ks_energies
        err_old = err
    end if

    if (i > 1) then
        delta_x = x_i - x1_i
        delta_R = R_i - R1_i
    end if
    x1_i = x_i
    R1_i = R_i
    x_i = x_i + alpha * R_i
    if (i > 1) then
        sn = sum(R_i * delta_R * d%R**2)
        sd = sum(delta_R**2 * d%R**2)
        beta = sn / sd
        x_i = x_i - beta * (delta_x + alpha * delta_R)
    end if
end do
mixing_anderson = x_i
if (energy_crit) call stop_error("SCF didn't converge")
end function

end module
module reigen

! Solves the radial Schroedinger/Dirac eigenproblem

use types, only: dp
use ode1d, only: integrate, normalize, parsefunction, get_n_nodes, get_min_idx
use rschroed, only: schroed_outward_adams, schroed_inward_adams
use rdirac, only: dirac_outward_adams, dirac_inward_adams
use utils, only: stop_error

implicit none
private
public solve_radial_eigenproblem, integrate_rproblem_outward


contains

subroutine integrate_rproblem_outward(l, E, R, Rp, V, Z, c, relat, &
    P, Q, imax)
! Integrates the radial Schroedinger/Dirac equations outward for the given E
!
! Input parameters:
! l .... the quantum number l
! E .... the energy at which to integration the equation
! R(:) .... radial grid
! V(:) .... potential on the radial grid
! Z .... the nucleus charge
! c .... speed of light
! relat ... the relativistic mode (1, 2 or 3), see solve_radial_eigenproblem()
!           for more information
!
! Output parameters:
! P(:), Q(:) ..... The P and Q components.
! For Schroedinger equation P(r) = r*R(r), Q(r) = P'(r), for Dirac equation,
! P(r) = r*g(r), Q(r) = r*f(r), where "g" and "f" are the large and small
! components of the Dirac equation
!
! The components are not normalized.

integer, intent(in) :: l, relat, Z
real(dp), intent(in) :: E, c, R(:), Rp(:), V(:)
real(dp), intent(out) :: P(:), Q(:)
integer, intent(out) :: imax

integer :: kappa

if (relat == 0) then
    call schroed_outward_adams(l, Z, E, R, Rp, V, P, Q, imax)
else if (relat == 1) then
    call stop_error("Scalar relativistic case not implemented")
else if (relat == 2 .or. relat == 3) then
    if (relat == 3) then
        if (l == 0) then
              call stop_error("for l=0 only spin up (relat=2) is allowed")
        end if
        kappa = l
    else
        kappa = -l-1
    end if
    call dirac_outward_adams(c, kappa, Z, E, R, Rp, V, P, Q, imax)
else
    call stop_error("wrong value of relat.")
end if
end subroutine

subroutine integrate_radial_problem_inward(l, E, R, Rp, V, c, &
    relat, P, Q, imin)
! Integrates the radial Schroedinger/Dirac equations inward for the given E
!
! Input parameters:
! l .... the quantum number l
! E .... the energy at which to integration the equation
! R(:) .... radial grid
! V(:) .... potential on the radial grid
! c .... speed of light
! relat ... the relativistic mode (1, 2 or 3), see solve_radial_eigenproblem()
!           for more information
!
! Output parameters:
! P(:), Q(:) ..... The P and Q components.
! For Schroedinger equation P(r) = r*R(r), Q(r) = P'(r), for Dirac equation,
! P(r) = r*g(r), Q(r) = r*f(r), where "g" and "f" are the large and small
! components of the Dirac equation
!
! The components are not normalized.

integer, intent(in) :: l, relat
real(dp), intent(in) :: E, c, R(:), Rp(:), V(:)
real(dp), intent(out) :: P(:), Q(:)
integer, intent(out) :: imin

integer :: kappa

if (relat == 0) then
    call schroed_inward_adams(l, E, R, Rp, V, P, Q, imin)
else if (relat == 1) then
    call stop_error("Scalar relativistic case not implemented")
else if (relat == 2 .or. relat == 3) then
    if (relat == 3) then
        if (l == 0) then
              call stop_error("for l=0 only spin up (relat=2) is allowed")
        end if
        kappa = l
    else
        kappa = -l-1
    end if
    call dirac_inward_adams(c, kappa, E, R, Rp, V, P, Q, imin)
else
    call stop_error("Wrong value of relat.")
end if
end subroutine

logical function is_E_above(n, l, nods_actual)
integer, intent(in) :: n, l, nods_actual
is_E_above = nods_actual > n-l-1
end function

subroutine solve_radial_eigenproblem(n, l, Ein, eps, max_iter, &
    R, Rp, V, Z, c, relat, perturb, Emin_init, Emax_init, converged, E, P, Q)
! Solves the radial Dirac (Schroedinger) equation and returns the eigenvalue
! (E) and normalized eigenvector (P, Q) for the given "n" and "l".
!
!    Finds the wavefunction with defined "n" and "l". The potential is "V".
!    relat ... 0 nonrelat (runge-kutta)
!              2 relat (runge-kutta) spin up
!              3 relat (runge-kutta) spin down
!    Ein gives the initial energy for the perturbation method
!    eps ... the solver halves the difference between Emin and Emax until
!            |Emax-Emin|<eps
!    max_iter ... The maximum allowed number of shooting iterations to solve
!                 the eigenproblem
!    R  ... the grid on which to solve the equation
!    Rp ... the grid derivatives on which to solve the equation
!    V  ... the potential V(r) on the grid R
!    Z is the coulomb term in the potential V=-Z/r+..., it is used for
!    the asymptotic
!    c is the speed of light in atomic units
!    perturb ... If .true., use perturbation correction (faster, but assumes
!        the potential behaves as -Z/r for r->oo), otherwise use bisection
!        (slower, but works for any potential)
!    Emin_init, Emax_init ... The range in which to find the energy. If the
!        energy is not in the range, the "converged" variable will be equal to
!        either 9 (Emin_init too big) or 10 (Emin_init too small).
!
!    Returns eigenvalue E and the normalized wavefunctions P, Q. If it doesn't
!    converge, then converged /= 0, and E is undefined (P and Q then contains
!    the latest integration of the shooting solver if available --- this is
!    useful for debugging why it did not converge).
!
!    Conceptually, the algorithm is to use bisection to converge energy (using
!    the number of nodes as the criterion) until we get close enough, so that
!    the perturbation theory starts to converge, and then use perturbation to
!    finish it. If perturbation does not converge, we need to fail over to
!    bisection.
integer, intent(in) :: n, l, relat, Z, max_iter
real(dp), intent(in) :: R(:), Rp(:), V(:), eps, Ein, c
logical, intent(in) :: perturb
real(dp), intent(in) :: Emin_init, Emax_init
integer, intent(out) :: converged
real(dp), intent(out) :: P(:), Q(:), E


real(dp) :: Emin, Emax, dE, Pr(size(R)), Qr(size(R)), factor, S
integer :: minidx, ctp, iter
logical :: isbig
integer :: nnodes
logical :: last_bisect
integer :: imin, imax
E = Ein
if (.not.(n > 0)) call stop_error("n > 0 not satisfied")
if (.not.((0 <= l).and.(l < n))) call stop_error("0 <= l < n not satisfied")

Emax = Emax_init
Emin = Emin_init
if (E > Emax .or. E < Emin) E = (Emin + Emax) / 2

iter = 0
last_bisect = .true.
do while (iter < max_iter)
    iter = iter + 1

    ! See if bisection is converged
    if (abs(Emax - Emin) < eps) then
        if (.not. last_bisect) then
            ! The perturbation theory correction was used in the last
            ! iteration and in that case, the consistent stopping criterion is
            ! to converge with abs(dE), not abs(Emax - Emin).
            ! As such we fail, because abs(Emax - Emin) is converged, but
            ! abs(dE) isn't.
            converged = 6
            return
        end if
        if (abs(Emax - Emax_init) < tiny(1._dp)) then
            ! The algorithm didn't change Emax, so Emax_init was set
            ! incorrectly.
            converged = 10
            return
        end if
        if (abs(Emin - Emin_init) < tiny(1._dp)) then
            ! The algorithm didn't change Emin, so Emin_init was set
            ! incorrectly.
            converged = 9
            return
        end if
        call integrate_rproblem_outward(l, E, R, Rp, V, &
            Z, c, relat, P, Q, imax)
        minidx = get_min_idx(P(:imax))
        if (minidx <= 0) then
            ! The wavefunction doesn't have a peak
            converged = 4
            return
        end if

        ! Trim the wavefunction after the last minimum:
        P(minidx:) = 0
        Q(minidx:) = 0

        ! To make sure the zeros from above are not counted as nodes, we
        ! substract 1 from minidx here:
        nnodes = get_n_nodes(P(:minidx-1))

        if (nnodes /= n - l - 1) then
            ! Wrong number of nodes for the converged energy
            converged = 5
            return
        end if

        exit
    end if

    ctp = find_ctp(V + l*(l+1)/(2*R**2), E)
    ! If the classical turning point is too large (or cannot be found at all),
    ! we can't use inward integration to correct the energy, so we use
    ! bisection. Also use bisection if the user requests it.
    if (.not. perturb) then
        ctp = size(R)
    else if (ctp == 0) then
        ctp = size(R)
    else if (R(ctp) / R(size(R)) > 0.5_dp) then
        ctp = size(R)
    else if (size(R) - ctp <= 10) then
        ctp = size(R)
    else if (E >= 0) then
        ! Also do bisection for positive energies, as we cannot use inward
        ! integration for these
        ctp = size(R)
    end if
    call integrate_rproblem_outward(l, E, R(:ctp), Rp(:ctp), V(:ctp), &
        Z, c, relat, P(:ctp), Q(:ctp), imax)
    nnodes = get_n_nodes(P(:imax))
    if (nnodes /= n-l-1 .or. ctp == size(R) .or. imax < ctp) then
        ! If the number of nodes is not correct, or we didn't manage to
        ! integrate all the way to "ctp", or if "ctp" was too large, we just
        ! use bisection:
        isbig = is_E_above(n, l, nnodes)
        if (isbig) then
            Emax = E
        else
            Emin = E
        end if
        E = (Emin + Emax) / 2
        last_bisect = .true.
        cycle
    end if

    ! Perturbation theory correction
    call integrate_radial_problem_inward(l, E, R(ctp:), Rp(ctp:), V(ctp:), &
        c, relat, Pr(ctp:), Qr(ctp:), imin)
    if (imin > 1) then
        ! The inward integration didn't integrate to the ctp
        converged = 8
        return
    end if

    ! Normalize the inward solution to match the outward one:
    factor = P(ctp) / Pr(ctp)
    if (abs(factor) > 1e9) then
        ! Normalization factor for inward/outward is too large
        converged = 7
        return
    end if
    Pr = Pr * factor
    Qr = Qr * factor

    P(ctp+1:) = Pr(ctp+1:)
    Q(ctp+1:) = Qr(ctp+1:)
    if (relat == 2 .or. relat == 3) then
        S = integrate(Rp, P**2 + Q**2)
    else
        S = integrate(Rp, P**2)
    end if
    dE = P(ctp) * (Q(ctp) - Qr(ctp)) / (2 * S)
    if (relat == 2 .or. relat == 3) then
        dE = 2 * c * dE
    end if

    ! The only stopping criterion for perturbation theory correction:
    if (abs(dE) < eps) exit

    ! We always trust the sign of dE to drive bisection
    isbig = dE < 0
    if (isbig) then
        Emax = E
    else
        Emin = E
    end if

    ! If the dE prediction is out of the trust region, we don't trust the value
    ! of dE, and we do bisection
    if (E + dE > Emax .or. E + dE < Emin) then
        E = (Emin + Emax) / 2
        last_bisect = .true.
    else
        E = E + dE
        last_bisect = .false.
    end if
end do
if (iter == max_iter) then
    ! We didn't converge in 'max_iter' iterations
    converged = 2
    return
end if

! Normalize the wavefunction:
if (relat == 0) then
    S = integrate(Rp, P**2)
else
    S = integrate(Rp, P**2 + Q**2)
end if
S = sqrt(abs(S))
if (S > 0) then
    P = P / S
    Q = Q / S
else
    ! This would happen if the function is zero, but we already check this
    ! above (converged == 4), so we fail laudly here.
    call stop_error("solve_radial_eigenproblem: zero function")
end if

converged = 0
end subroutine

integer function find_ctp(V, E) result(ctp)
! Finds the classical turning point for the potential 'V' and energy 'E'
!
! Classical turning point 'ctp' is defined as E = V(ctp)
! The function returns the integer index into the array V.
real(dp), intent(in) :: V(:), E
integer :: i
do i = size(V), 1, -1
    if (V(i)-E <= 0) then
        ctp = i
        return
    end if
end do
ctp = 0
end function

end module
module dft_data

! Contains the 'dft_data_t' type used in the DFT routines.
! This data type stores mesh, potential, atomic configuration, orbitals
! and other parameters of the DFT problem.

use types, only: dp
implicit none
private
public dft_data_t

type dft_data_t
    real(dp), dimension(:), pointer :: R, Rp, V_coulomb, V_h, V_xc, &
        e_xc, V_tot, rho
    real(dp), dimension(:, :), pointer :: orbitals
    real(dp) :: reigen_eps, alpha, c
    integer :: Z, scf_iter, reigen_max_iter
    ! If .true., we are solving the Dirac equation
    logical :: dirac
    ! Triples of (n, l, f), where "n", "l" are quantum numbers and "f" is the
    ! occupation number:
    integer, dimension(:), pointer :: no, lo, so
    real(dp), dimension(:), pointer :: fo
    real(dp), pointer :: ks_energies(:), Emax_init(:), Emin_init(:)
    ! Total energy (and its parts):
    real(dp) :: Ekin, Ecoul, Exc, Eenuc, Etot
    logical :: perturb ! use perturbation acceleration in the eigenproblem
end type

end module
module dft

! Calculates the exchange and correlation potential, Hartree potential,
! and the full (single) Kohn Sham iteration.

use types, only: dp
use constants, only: pi
use dft_data, only: dft_data_t
use ode1d, only: integrate
use reigen, only: solve_radial_eigenproblem
use utils, only: stop_error
use energies, only: get_tf_energies, thomas_fermi_potential, &
    thomas_fermi_density
use rpoisson, only: rpoisson_outward_pc

use mixings, only: mixing_anderson
implicit none
private
public get_Vxc, get_Vh, KS_step, rho2V

contains

subroutine rho2V(d)
! Calculates V_xc, V_h and V_tot from rho.
! Assumes that d%rho is normalized.
type(dft_data_t), intent(inout) :: d

call get_Vxc(d%R, d%rho, d%dirac, d%c, d%e_xc, d%V_xc)
d%V_h = get_Vh(d%R, d%Rp, d%rho)
call total_energy(d%fo, d%ks_energies, d%V_tot, d%V_h, d%V_coulomb, d%e_xc, &
    d%R, d%Rp, d%rho, d%Ekin, d%Ecoul, d%Eenuc, d%Exc, d%Etot)
d%V_tot = d%V_coulomb + d%V_xc + d%V_h
end subroutine

subroutine V2rho(d)
! Calculates rho from V by solving Kohn-Sham equations
type(dft_data_t), intent(inout) :: d

real(dp), dimension(size(d%R)) :: P, Q, Y
integer :: converged, i, n, l, relat
real(dp) :: Ein, Emin_init, Emax_init

d%rho(:) = 0
!print *, d%scf_iter, d%ks_energies
do i = 1, size(d%no)
    n = d%no(i)
    l = d%lo(i)
    if (d%dirac) then
        if (d%so(i) == 1) then
            relat = 2
        else
            relat = 3
        end if
    else
        relat = 0
    end if
    Ein = d%ks_energies(i)
    Emax_init = d%Emax_init(i)
    Emin_init = d%Emin_init(i)

    call solve_radial_eigenproblem(n, l, Ein, d%reigen_eps, &
        d%reigen_max_iter, &
        d%R, d%Rp, d%V_tot, &
        d%Z, d%c, relat, d%perturb, Emin_init, Emax_init, &
        converged, d%ks_energies(i), P, Q)
    if (converged /= 0) then
        print *, "converged=", converged
        print *, d%scf_iter, n, l, relat
        !print *, "skipping the state"
        !Y = 0
        call stop_error("V2rho: Radial eigen problem didn't converge")
    end if
    if (relat == 0) then
        Y = P / d%R
    else
        Y = sqrt(P**2 + Q**2) / d%R
    end if
    d%rho = d%rho + d%fo(i) * Y**2
    d%orbitals(:, i) = Y
end do
d%rho = d%rho / (4*pi)
end subroutine

function KS_step(V, i, d) result(F)
! Calculates the residual R(V) = KS(V) - V
real(dp), intent(in) :: V(:)
integer, intent(in) :: i
type(dft_data_t), intent(inout) :: d
real(dp) :: F(size(V))

d%scf_iter = i
! We converge upon the non-Coulombic part of the potential:
d%V_tot = d%V_coulomb + V
call V2rho(d)
call rho2V(d)
F = d%V_xc + d%V_h - V
end function

subroutine total_energy(fo, ks_energies, V_in, V_h, V_coulomb, e_xc, R, Rp, n, &
        T_s, E_ee, E_en, EE_xc, Etot)
! This is a variational, quadratically convergent form of total energy
real(dp), intent(in) :: fo(:), ks_energies(:) ! occupations, energies
real(dp), intent(in) :: V_in(:) ! Total input effective potential
real(dp), intent(in) :: V_h(:) ! Hartree energy, solution of Poiss. eq.
real(dp), intent(in) :: V_coulomb(:) ! Coulomb inter. -Z/r  (negative)
real(dp), intent(in) :: e_xc(:) ! XC density
real(dp), intent(in) :: R(:), Rp(:), n(:) ! Radial grid, number density (positive)
real(dp), intent(out) :: Etot ! Total energy
real(dp), intent(out) :: T_s, E_ee, E_en, EE_xc ! Parts of the total energy

real(dp) :: rho(size(n))
real(dp) :: E_c, E_band!, Exc2
rho = -n

E_band = sum(fo * ks_energies)
T_s = E_band + 4*pi * integrate(Rp, V_in * rho * R**2)

E_ee = -2*pi * integrate(Rp, V_h * rho * R**2)
E_en =  4*pi * integrate(Rp, (-V_coulomb) * rho * R**2)
E_c = E_ee + E_en

EE_xc = -4*pi * integrate(Rp, e_xc * rho * R**2)

Etot = T_s + E_c + EE_xc
end subroutine

subroutine get_Vxc(R, rho, relat, c, exc, Vxc)
real(dp), intent(in) :: R(:) ! radial grid
real(dp), intent(in) :: rho(:) ! charge density
logical, intent(in) :: relat ! .true. return RLDA, otherwise LDA
real(dp), intent(in) :: c ! speed of light
real(dp), intent(out) :: Vxc(:), exc(:)

integer :: i
do i = 1, size(R)
    call getvxc_scalar(rho(i), relat, c, exc(i), Vxc(i))
end do
end subroutine

function get_Vh(R, Rp, rho) result(V)
real(dp), intent(in) :: R(:), Rp(:), rho(:)
real(dp) :: V(size(R))
V = rpoisson_outward_pc(R, Rp, rho)
end function

real(dp) function get_Y(y, b, c)
real(dp), intent(in) :: y, b, c
get_Y = y**2 + b*y + c
end function

subroutine getvxc_scalar(n, relat, c_light, exc, Vxc)
! Calculates XC LDA density and potential from the charge density "n".
real(dp), intent(in) :: n ! charge density (scalar)
real(dp), intent(in) :: c_light ! speed of light
logical, intent(in) :: relat ! if .true. returns RLDA, otherwise LDA
real(dp), intent(out) :: exc ! XC density
real(dp), intent(out) :: Vxc ! XC potential

real(dp), parameter :: y0 = -0.10498_dp
real(dp), parameter :: b = 3.72744_dp
real(dp), parameter :: c = 12.9352_dp
real(dp), parameter :: A = 0.0621814_dp

real(dp) :: Q, rs, y, ec, ex, Vc, Vx, beta, mu, R, S

if (n < epsilon(1._dp)) then
    exc = 0
    Vxc = 0
    return
end if

Q = sqrt(4*c - b**2)
rs = (3/(4*pi*n))**(1.0_dp/3)
y = sqrt(rs)
ec = A/2 * (log(y**2/get_Y(y, b, c)) + 2*b/Q * atan(Q/(2*y+b))  &
   - b*y0/get_Y(y0, b, c) * ( &
            log((y-y0)**2 / get_Y(y, b, c)) &
            + 2*(b+2*y0) / Q * atan(Q/(2*y+b)) &
          ) )
Vc = ec - A/6 * (c*(y-y0)-b*y0*y)/((y-y0)*get_Y(y, b, c))
ex = -3/(4*pi) * (3*pi**2*n)**(1.0_dp/3)
Vx = 4*ex/3

if (relat) then
    beta = -4 * pi * ex / (3 * c_light)
    mu = sqrt(1 + beta**2)
    R = 1 - 3 * ((beta * mu - log(beta + mu)) / (beta ** 2))**2 / 2
    S = 3 * log(beta + mu) / (2 * beta * mu) - 1.0_dp/2

    ex = ex * R
    Vx = Vx * S
end if
exc = ex + ec
Vxc = Vx + Vc
end subroutine

end module
module drivers

! This module contains high level drivers for atomic SCF calculations
!
! The idea is to use these drivers to do most frequent calculations with
! an exponential mesh and to get an idea how things work. They can be used as a
! starting point/template to write a custom solver for a particular problem,
! or to use a different mesh.

use types, only: dp
use constants, only: pi
use ode1d, only: integrate
use states, only: get_atomic_states_nonrel, get_atomic_states_rel
use dft, only: KS_step, rho2V
use mesh, only: mesh_exp, mesh_exp_deriv
use energies, only: get_hydrogen_energies, thomas_fermi_potential, E_nl
use dft_data, only: dft_data_t
use mixings, only: mixing_anderson
implicit none

private
public get_atom_orb, atom_lda, atom_rlda, get_atom_orb_rel

contains

integer function get_atom_orb(Z) result(n_orb)
! Returns the number of orbitals for the given atom
integer, intent(in) :: Z

integer, pointer, dimension(:) :: no, lo
real(dp), pointer, dimension(:) :: fo

call get_atomic_states_nonrel(Z, no, lo, fo)
n_orb = size(no)
deallocate(no, lo, fo)
end function

integer function get_atom_orb_rel(Z) result(n_orb)
! Returns the number of orbitals for the given atom
integer, intent(in) :: Z

integer, pointer, dimension(:) :: no, lo, so
real(dp), pointer, dimension(:) :: fo

call get_atomic_states_rel(Z, no, lo, so, fo)
n_orb = size(no)
deallocate(no, lo, so, fo)
end function

subroutine atom_lda(Z, r_min, r_max, a, N, no, lo, fo, ks_energies, E_tot, &
    R, Rp, V_tot, density, orbitals, reigen_eps, reigen_max_iter, &
    mixing_eps, mixing_alpha, &
    mixing_max_iter, perturb)
! Solves the non-relativistic radial Kohn-Sham equations for an atom.
!
! The description of the algorithm, the radial mesh and other details can be
! found in [1].
!
! [1] Ond艡ej 膶ert铆k, John E. Pask, Ji艡铆 Vack谩艡, dftatom: A robust and general
! Schr枚dinger and Dirac solver for atomic structure calculations, Computer
! Physics Communications, Volume 184, Issue 7, July 2013, Pages 1777-1791, ISSN
! 0010-4655, 10.1016/j.cpc.2013.02.014.
!
! ## Input arguments:
! Atomic number
integer, intent(in) :: Z
! Mesh parameters, domain is [r_min, r_max], "a" is the exponential gradation
! and N is the number of grid points. See [1] for more details.
real(dp), intent(in) :: r_min, r_max, a
integer, intent(in) :: N
! The tolerance of the eigensolver
real(dp), intent(in) :: reigen_eps
! The maximum allowed number of iterations for the eigensolver
integer, intent(in) :: reigen_max_iter
! The tolerance of the SCF solver
real(dp), intent(in) :: mixing_eps
! The alpha coefficient in the mixing scheme
real(dp), intent(in) :: mixing_alpha
! The maximum allowed number of iterations of the SCF solver:
integer, intent(in) :: mixing_max_iter
! Should perturbation correction be used (.true. = yes)
logical, intent(in) :: perturb

! ## Output arguments:
! Occupation numbers
integer, intent(out), target :: no(:), lo(:)
real(dp), intent(out), target :: fo(:)
! Kohn-Sham energies
real(dp), intent(out), target :: ks_energies(:)
! Total energy
real(dp), intent(out) :: E_tot
! Radial mesh and its derivative
real(dp), intent(out), target :: R(:), Rp(:)
! Total self-consistent potential
real(dp), intent(out), target :: V_tot(:)
! Kohn-Sham charge density
real(dp), intent(out), target :: density(:)
! Kohn-Sham orbitals
real(dp), intent(out), target :: orbitals(:, :)

! Local variables
integer, pointer :: no_a(:), lo_a(:)
real(dp), pointer :: fo_a(:)
integer :: i
real(dp), dimension(size(ks_energies)), target :: Emin_init, Emax_init
real(dp), dimension(size(R)), target :: V_h, V_xc, e_xc, V_coulomb, tmp
type(dft_data_t) :: d

call get_atomic_states_nonrel(Z, no_a, lo_a, fo_a)
no = no_a
lo = lo_a
fo = fo_a
deallocate(no_a, lo_a, fo_a)

R = mesh_exp(r_min, r_max, a, N)
Rp = mesh_exp_deriv(r_min, r_max, a, N)

!V_tot = -Z / R
ks_energies = get_hydrogen_energies(Z, no)
V_tot = thomas_fermi_potential(R, Z)
!ks_energies = get_tf_energies(Z, no, fo)

V_coulomb = -Z/R

! We allow a few unbounded states
Emax_init = 10
! Use Hydrogen Schroedinger energies for the lower limit:
do i = 1, size(no)
    Emin_init(i) = E_nl(0._dp, no(i), lo(i), Z, 0)
end do
! For robustness, decrease Emin by 10%:
Emin_init = 1.1_dp * Emin_init


d%Z = Z
d%R => R
d%Rp => Rp
d%rho => density
d%V_h => V_h
d%V_coulomb => V_coulomb
d%V_xc => V_xc
d%e_xc => e_xc
d%V_tot => V_tot
d%orbitals => orbitals
d%alpha = mixing_alpha
d%dirac = .false.
d%perturb = perturb
d%reigen_eps = reigen_eps
d%reigen_max_iter = reigen_max_iter
d%no => no
d%lo => lo
d%fo => fo
d%ks_energies => ks_energies
d%Emax_init => Emax_init
d%Emin_init => Emin_init
! Start from an initial density instead:
!d%rho = 1 / cosh(d%R)**2
!d%rho = d%rho * d%Z / integrate(d%Rp, 4*pi*d%rho*d%R**2)
!call rho2V(d)
tmp = mixing_anderson(KS_step, d%V_tot - d%V_coulomb, mixing_max_iter, &
    .true., d, mixing_alpha, mixing_eps)
E_tot = d%Etot
! Prints the energies:
!print *, "Ekin: ", d%Ekin
!print *, "Ecoul:", d%Ecoul
!print *, "Eenuc:", d%Eenuc
!print *, "Exc:  ", d%Exc
!print *, "E_tot:", d%Ekin + d%Ecoul + d%Eenuc + d%Exc
end subroutine

subroutine atom_rlda(Z, r_min, r_max, a, N, c, no, lo, so, fo, ks_energies, &
    E_tot, &
    R, Rp, V_tot, density, orbitals, reigen_eps, reigen_max_iter, &
    mixing_eps, mixing_alpha, &
    mixing_max_iter, perturb)
integer, intent(in) :: Z
real(dp), intent(in) :: r_min, r_max, a, c
integer, intent(in) :: N
integer, intent(out), target :: no(:), lo(:), so(:)
real(dp), intent(out), target :: fo(:)
real(dp), intent(out), target :: ks_energies(:)
real(dp), intent(out) :: E_tot
real(dp), intent(out), target :: R(:), Rp(:)
real(dp), intent(out), target :: V_tot(:)
real(dp), intent(out), target :: density(:)
real(dp), intent(out), target :: orbitals(:, :)
real(dp), intent(in) :: reigen_eps, mixing_eps, mixing_alpha
integer, intent(in) :: mixing_max_iter, reigen_max_iter
logical, intent(in) :: perturb

integer, pointer :: no_a(:), lo_a(:), so_a(:)
real(dp), pointer :: fo_a(:)
real(dp), dimension(size(ks_energies)), target :: Emin_init, Emax_init
integer :: i, relat

real(dp), dimension(size(R)), target :: V_h, V_xc, e_xc, V_coulomb, tmp
type(dft_data_t) :: d

call get_atomic_states_rel(Z, no_a, lo_a, so_a, fo_a)
no = no_a
lo = lo_a
so = so_a
fo = fo_a
deallocate(no_a, lo_a, so_a, fo_a)

R = mesh_exp(r_min, r_max, a, N)
Rp = mesh_exp_deriv(r_min, r_max, a, N)

!V_tot = -Z / R
ks_energies = get_hydrogen_energies(Z, no)
V_tot = thomas_fermi_potential(R, Z)
!ks_energies = get_tf_energies(Z, no, fo)

V_coulomb = -Z/R

! We allow a few unbounded states
Emax_init = 10
! Use Hydrogen Dirac energies for the lower limit:
do i = 1, size(no)
    if (so(i) == 1) then
        relat = 2
    else
        relat = 3
    end if
    Emin_init(i) = E_nl(c, no(i), lo(i), Z, relat)
end do
! For robustness, decrease Emin by 10%:
Emin_init = 1.1_dp * Emin_init


d%Z = Z
d%R => R
d%Rp => Rp
d%rho => density
d%V_h => V_h
d%V_coulomb => V_coulomb
d%V_xc => V_xc
d%e_xc => e_xc
d%V_tot => V_tot
d%orbitals => orbitals
d%alpha = mixing_alpha
d%dirac = .true.
d%perturb = perturb
d%reigen_eps = reigen_eps
d%reigen_max_iter = reigen_max_iter
d%no => no
d%lo => lo
d%fo => fo
d%ks_energies => ks_energies
d%Emax_init => Emax_init
d%Emin_init => Emin_init

! Relativistic parameters:
d%c = c
d%so => so

tmp = mixing_anderson(KS_step, d%V_tot - d%V_coulomb, mixing_max_iter, &
    .true., d, mixing_alpha, mixing_eps)
E_tot = d%Etot
end subroutine

end module
module dftatom

! This module contains the high level public API for dftatom. One should only
! be using this module from external programs (as long as only the high level
! functionality is needed). For a low level usage, one can always call the
! individual modules directly.

use types
use utils
use ode1d
use states
use mesh
use reigen
use dft
use rpoisson
use drivers
use energies
implicit none
private
public dp, E_nl, get_atomic_states_nonrel, mesh_exp, stop_error, &
        solve_radial_eigenproblem, get_tf_energies, thomas_fermi_potential, &
        get_atomic_states_rel, integrate, get_Vxc, str, mesh_exp_deriv, &
        get_atom_orb, atom_lda, atom_rlda, rpoisson_outward_pc, &
        get_atom_orb_rel, integrate_rproblem_outward, get_Vh

end module
program Hydrogen
use dftatom, only: mesh_exp, mesh_exp_deriv, dp, &
    solve_radial_eigenproblem, stop_error
implicit none

! Atomic number:
integer, parameter :: Z = 92
! Mesh parameters:
real(dp), parameter :: r_min = 1e-8_dp, r_max = 50.0_dp, a = 1e6_dp
integer, parameter :: NN = 3000

real(dp), parameter :: c = 137.035999037_dp, eps = 1e-9_dp
integer :: n, l, relat, converged
real(dp) :: R(NN+1), u(size(r)), Ein, E, E_exact, error
real(dp) :: P(size(R)), Q(size(R)), Rp(NN+1)
logical, parameter :: perturb = .true.


R = mesh_exp(r_min, r_max, a, NN)
Rp = mesh_exp_deriv(r_min, r_max, a, NN)
u(:) = -Z/r

print *, "Hydrogen like energies for Z=92 (U)"
print *, "Mesh parameters (r_min, r_max, a, N):"
print "(ES10.2, F10.2, ES10.2, I10)", r_min, r_max, a, NN
print *
print "(A3, A3, A15, A15, A10)", "n", "l", "E", "E_exact", "Error"
print *
do n = 1, 7
    do l = 0, n-1
        E_exact = - Z**2 / (2.0_dp * n**2)
        Ein = -1000
        relat = 0
        call solve_radial_eigenproblem(n, l, Ein, eps, 100, R, Rp, u, Z, c, &
            relat, perturb, -5000._dp, 0._dp, converged, E, P, Q)
        error = abs(E -E_exact)
        if (converged /= 0) call stop_error("Not converged")
        print "(I3, I3, F15.6, F15.6, ES10.2)", n, l, E, E_exact, error
    end do
end do
end program
