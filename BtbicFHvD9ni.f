! Fortran subroutine to calculate dot product of two vectors
      subroutine dot_product_vectors(vec1, vec2, n, result)
      implicit none
      
      ! Input parameters
      integer n                    ! Size of vectors
      real vec1(n), vec2(n)       ! Input vectors
      real result                 ! Result of dot product
      
      ! Local variables
      integer i
      real sum
      
      ! Initialize sum
      sum = 0.0
      
      ! Calculate dot product
      do 10 i = 1, n
          sum = sum + vec1(i) * vec2(i)
   10 continue
      
      ! Assign result
      result = sum
      
      end

! Example program to test the subroutine
      program test_dot_product
      implicit none
      
      integer, parameter :: n = 3
      real vector1(n)
      real vector2(n)
      real result
      data vector1 /1.0, 2.0, 3.0/
      data vector2 /4.0, 5.0, 6.0/
      
      ! Call the subroutine
      call dot_product_vectors(vector1, vector2, n, result)
      
      ! Print the result
      print *, 'Dot product result:', result
      
      end