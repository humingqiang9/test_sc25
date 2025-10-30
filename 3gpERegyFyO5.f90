! Função Fortran para calcular a raiz quadrada
function calcular_raiz_quadrada(x) result(raiz)
    implicit none
    real, intent(in) :: x
    real :: raiz
    
    ! Calcula a raiz quadrada usando a função intrínseca SQRT
    raiz = sqrt(x)
end function calcular_raiz_quadrada

! Programa de exemplo para demonstrar o uso da função
program teste_raiz
    implicit none
    real :: numero, resultado
    
    ! Exemplo de uso
    numero = 16.0
    resultado = calcular_raiz_quadrada(numero)
    
    print *, 'A raiz quadrada de', numero, 'eh', resultado
end program teste_raiz