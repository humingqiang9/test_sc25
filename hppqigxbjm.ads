-- Спецификация пакета с математическими операциями на языке Ada
package Random_Math_Package is

   function Add(A, B : Integer) return Integer;
   function Subtract(A, B : Integer) return Integer;
   function Multiply(A, B : Integer) return Integer;
   function Divide(A, B : Integer) return Integer;
   function Power(Base, Exponent : Integer) return Integer;
   function Modulo(A, B : Integer) return Integer;

end Random_Math_Package;