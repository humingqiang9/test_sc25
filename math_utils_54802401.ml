(* OCaml模块：封装常用数学函数 *)
module Math = struct
  (* 计算平方 *)
  let square x = x *. x

  (* 计算立方 *)
  let cube x = x *. x *. x

  (* 计算两数之和 *)
  let add x y = x +. y

  (* 计算两数之差 *)
  let sub x y = x -. y

  (* 计算两数之积 *)
  let mul x y = x *. y

  (* 计算两数之商 *)
  let div x y = 
    if y = 0.0 then 
      failwith "Division by zero"
    else 
      x /. y

  (* 计算绝对值 *)
  let abs x = if x >= 0.0 then x else -. x

  (* 计算最大值 *)
  let max x y = if x >= y then x else y

  (* 计算最小值 *)
  let min x y = if x <= y then x else y

  (* 计算幂运算 *)
  let pow x y = x ** y

  (* 计算平方根 *)
  let sqrt x = 
    if x < 0.0 then 
      failwith "Square root of negative number"
    else 
      sqrt x

  (* 计算阶乘 *)
  let factorial n =
    let rec fact acc i =
      if i <= 1 then acc
      else fact (acc * i) (i - 1)
    in
    if n < 0 then failwith "Factorial of negative number"
    else fact 1 n

  (* 计算圆的面积 *)
  let circle_area r = 3.141592653589793238 *. (r *. r)

  (* 计算圆的周长 *)
  let circle_circumference r = 2.0 *. 3.141592653589793238 *. r

  (* 计算两点间距离 *)
  let distance x1 y1 x2 y2 = 
    sqrt ((x2 -. x1) ** 2.0 +. (y2 -. y1) ** 2.0)

  (* 将角度转换为弧度 *)
  let deg_to_rad deg = deg *. (3.141592653589793238 /. 180.0)

  (* 将弧度转换为角度 *)
  let rad_to_deg rad = rad *. (180.0 /. 3.141592653589793238)
end