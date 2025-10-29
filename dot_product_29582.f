! Fortran subprogram to calculate the dot product of two vectors
      subroutine calculate_dot_product(vector_a, vector_b, n, result)
      implicit none
      
      ! Input parameters
      integer, intent(in) :: n                    ! Size of vectors
      real, intent(in) :: vector_a(n)            ! First vector
      real, intent(in) :: vector_b(n)            ! Second vector
      real, intent(out) :: result                ! Result of dot product
      
      ! Local variables
      integer :: i
      real :: temp_sum
      
      ! Initialize result
      temp_sum = 0.0
      
      ! Calculate dot product
      do i = 1, n
         temp_sum = temp_sum + vector_a(i) * vector_b(i)
      end do
      
      ! Assign result
      result = temp_sum
      
      end subroutine calculate_dot_product

! Example program demonstrating the use of the subroutine
      program test_dot_product
      implicit none
      
      integer, parameter :: n = 5
      real :: vec_a(n) = [1.0, 2.0, 3.0, 4.0, 5.0]
      real :: vec_b(n) = [2.0, 3.0, 4.0, 5.0, 6.0]
      real :: dot_product
      
      ! Call the subroutine
      call calculate_dot_product(vec_a, vec_b, n, dot_product)
      
      ! Print the result
      print *, 'Vector A: ', vec_a
      print *, 'Vector B: ', vec_b
      print *, 'Dot product: ', dot_product
      
      end program test_dot_product