! { dg-do run }
program coarray_single_image_sync
  implicit none
  integer :: value[*]
  value = this_image() * 10
  sync all
  if (value /= 10) stop 1
  if (num_images() /= 1) stop 2
end program coarray_single_image_sync
