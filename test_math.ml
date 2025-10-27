(* 测试数学模块 *)
let () =
  (* 使用Math模块 *)
  let open Math_module.Math in
  
  print_endline "Testing Math module:";
  print_endline (string_of_float (add 5.0 3.0)); (* 8.0 *)
  print_endline (string_of_float (subtract 10.0 4.0)); (* 6.0 *)
  print_endline (string_of_float (multiply 3.0 4.0)); (* 12.0 *)
  print_endline (string_of_float (divide 15.0 3.0)); (* 5.0 *)
  print_endline (string_of_float (power 2.0 3.0)); (* 8.0 *)
  print_endline (string_of_float (sqrt 16.0)); (* 4.0 *)
  print_endline (string_of_float (abs (-5.0))); (* 5.0 *)
  print_endline (string_of_float (modulo 10.0 3.0)); (* 1.0 *)
  
  print_endline (string_of_float (sin (pi /. 2.0))); (* 1.0 *)
  print_endline (string_of_float (cos 0.0)); (* 1.0 *)
  print_endline (string_of_float (tan 0.0)); (* 0.0 *)
  
  print_endline (string_of_float (log e)); (* 1.0 *)
  print_endline (string_of_float (log10 100.0)); (* 2.0 *)
  print_endline (string_of_float (exp 1.0)); (* e *)
  
  print_endline (string_of_float (max 5.0 3.0)); (* 5.0 *)
  print_endline (string_of_float (min 5.0 3.0)); (* 3.0 *)
  
  print_endline (string_of_int (factorial 5)); (* 120 *)
  
  print_endline "Random float: " ^ (string_of_float (random_float ()));
  print_endline "Random int (0-10): " ^ (string_of_int (random_int 10));
  print_endline "Random range (1-10): " ^ (string_of_float (random_range 1.0 10.0))