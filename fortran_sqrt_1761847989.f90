! Função Fortran para calcular a raiz quadrada
function sqrt_fortran(numero) result(raiz)
    implicit none
    real, intent(in) :: numero
    real :: raiz
    
    ! Calcula a raiz quadrada usando o método de Newton
    real :: x0, x1
    integer :: iteracao
    real, parameter :: tolerancia = 1.0e-7
    
    if (numero < 0.0) then
        raiz = -1.0  ! Retorna -1 para indicar erro (raiz quadrada de número negativo)
        return
    end if
    
    if (numero == 0.0) then
        raiz = 0.0
        return
    end if
    
    ! Estimativa inicial
    x0 = numero / 2.0
    
    ! Iteração de Newton
    do iteracao = 1, 100
        x1 = 0.5 * (x0 + numero / x0)
        if (abs(x1 - x0) < tolerancia) then
            raiz = x1
            return
        end if
        x0 = x1
    end do
    
    raiz = x1
end function sqrt_fortran

! Programa principal para testar a função
program teste_raiz
    implicit none
    real :: resultado
    real, external :: sqrt_fortran
    
    ! Testando com alguns valores
    resultado = sqrt_fortran(25.0)
    print *, 'Raiz quadrada de 25:', resultado
    
    resultado = sqrt_fortran(16.0)
    print *, 'Raiz quadrada de 16:', resultado
    
    resultado = sqrt_fortran(2.0)
    print *, 'Raiz quadrada de 2:', resultado
    
    resultado = sqrt_fortran(0.0)
    print *, 'Raiz quadrada de 0:', resultado
    
    resultado = sqrt_fortran(-4.0)
    if (resultado < 0) then
        print *, 'Erro: raiz quadrada de número negativo'
    end if
end program teste_raiz