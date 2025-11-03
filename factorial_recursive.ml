(* OCaml program to calculate factorial recursively *)

let rec factorial n =
  if n <= 1 then
    1
  else
    n * factorial (n - 1)

let () =
  print_endline "Factorial Calculator";
  print_endline "Enter a number to calculate its factorial:";
  
  try
    let input = read_line () in
    let num = int_of_string input in
    
    if num < 0 then
      print_endline "Factorial is not defined for negative numbers."
    else
      let result = factorial num in
      print_int num;
      print_string "! = ";
      print_int result;
      print_newline ()
  with
  | Failure _ -> print_endline "Please enter a valid integer."