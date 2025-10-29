! Fortran subprogram to calculate the dot product of two vectors
subroutine vector_dot_product(vec_a, vec_b, n, result)
    implicit none
    
    ! Input parameters
    integer, intent(in) :: n                    ! Size of the vectors
    real, intent(in) :: vec_a(n)               ! First vector
    real, intent(in) :: vec_b(n)               ! Second vector
    real, intent(out) :: result                ! Result of dot product
    
    ! Local variables
    integer :: i
    real :: sum
    
    ! Initialize sum
    sum = 0.0
    
    ! Calculate dot product
    do i = 1, n
        sum = sum + vec_a(i) * vec_b(i)
    end do
    
    ! Assign result
    result = sum
    
end subroutine vector_dot_product

! Example program to demonstrate the subroutine
program test_dot_product
    implicit none
    
    integer, parameter :: n = 3
    real :: vector_a(n) = [1.0, 2.0, 3.0]
    real :: vector_b(n) = [4.0, 5.0, 6.0]
    real :: dot_result
    
    call vector_dot_product(vector_a, vector_b, n, dot_result)
    
    print *, 'Vector A: ', vector_a
    print *, 'Vector B: ', vector_b
    print *, 'Dot product: ', dot_result
    
end program test_dot_product