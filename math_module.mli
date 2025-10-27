(* OCaml数学函数模块接口 *)
module Math : sig
  (* 基本算术运算 *)
  val add : float -> float -> float
  val subtract : float -> float -> float
  val multiply : float -> float -> float
  val divide : float -> float -> float

  (* 幂运算 *)
  val power : float -> float -> float

  (* 平方根 *)
  val sqrt : float -> float

  (* 绝对值 *)
  val abs : float -> float

  (* 取模运算 *)
  val modulo : float -> float -> float

  (* 三角函数 *)
  val sin : float -> float
  val cos : float -> float
  val tan : float -> float

  (* 反三角函数 *)
  val asin : float -> float
  val acos : float -> float
  val atan : float -> float
  val atan2 : float -> float -> float

  (* 对数函数 *)
  val log : float -> float
  val log10 : float -> float
  val exp : float -> float

  (* 常量 *)
  val pi : float
  val e : float

  (* 最大值和最小值 *)
  val max : float -> float -> float
  val min : float -> float -> float

  (* 阶乘 *)
  val factorial : int -> int

  (* 随机数生成 *)
  val random_float : unit -> float
  val random_int : int -> int
  val random_range : float -> float -> float
end