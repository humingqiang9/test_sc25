C     Fortran subroutine to calculate dot product of two vectors
      SUBROUTINE DOT_PRODUCT_VEC(A, B, N, RESULT)
      IMPLICIT NONE
      INTEGER N, I
      REAL A(N), B(N), RESULT
      
      RESULT = 0.0
      DO I = 1, N
        RESULT = RESULT + A(I) * B(I)
      END DO
      RETURN
      END
      
C     Example program to demonstrate the subroutine
      PROGRAM TEST_DOT_PRODUCT
      IMPLICIT NONE
      INTEGER N
      PARAMETER (N = 5)
      REAL A(N), B(N), RESULT
      INTEGER I
      
C     Initialize test vectors
      DO I = 1, N
        A(I) = I * 1.0
        B(I) = I * 2.0
      END DO
      
C     Call the dot product subroutine
      CALL DOT_PRODUCT_VEC(A, B, N, RESULT)
      
C     Print the result
      PRINT *, 'Dot product result: ', RESULT
      
      STOP
      END