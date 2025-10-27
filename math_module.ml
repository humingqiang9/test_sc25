(* OCaml数学函数模块 *)
module Math = struct
  (* 基本算术运算 *)
  let add x y = x +. y
  let subtract x y = x -. y
  let multiply x y = x *. y
  let divide x y = 
    if y = 0.0 then 
      failwith "Division by zero"
    else 
      x /. y

  (* 幂运算 *)
  let power base exponent = base ** exponent

  (* 平方根 *)
  let sqrt x = 
    if x < 0.0 then 
      failwith "Square root of negative number"
    else 
      sqrt x

  (* 绝对值 *)
  let abs x = if x >= 0.0 then x else -. x

  (* 取模运算 *)
  let modulo x y = 
    if y = 0.0 then 
      failwith "Modulo by zero"
    else 
      mod_float x y

  (* 三角函数 *)
  let sin x = sin x
  let cos x = cos x
  let tan x = tan x

  (* 反三角函数 *)
  let asin x = asin x
  let acos x = acos x
  let atan x = atan x
  let atan2 y x = atan2 y x

  (* 对数函数 *)
  let log x = 
    if x <= 0.0 then 
      failwith "Logarithm of non-positive number"
    else 
      log x

  let log10 x = 
    if x <= 0.0 then 
      failwith "Logarithm of non-positive number"
    else 
      log10 x

  let exp x = exp x

  (* 常量 *)
  let pi = 3.14159265358979323846
  let e = 2.7182818284590452354

  (* 最大值和最小值 *)
  let max x y = if x >= y then x else y
  let min x y = if x <= y then x else y

  (* 阶乘 *)
  let factorial n =
    if n < 0 then
      failwith "Factorial of negative number"
    else
      let rec fact acc i =
        if i <= 1 then acc
        else fact (acc * i) (i - 1)
      in
      fact 1 n

  (* 随机数生成 *)
  let random_float () = Random.float 1.0
  let random_int n = Random.int n
  let random_range min max = min +. (Random.float (max -. min))
end