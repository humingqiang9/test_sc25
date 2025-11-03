(* Tail-recursive function to calculate factorial *)
let factorial n =
  let rec factorial_aux acc i =
    if i <= 1 then acc
    else factorial_aux (acc * i) (i - 1)
  in
  if n < 0 then 0
  else factorial_aux 1 n

(* Example usage *)
let () =
  print_int (factorial 5);
  print_newline ();
  print_int (factorial 10);
  print_newline ()