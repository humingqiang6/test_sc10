(* Test file for the Math module *)
open RHZgBYIY

let () = 
  Printf.printf "Testing the Math module:\n";
  Printf.printf "Addition: 5.0 + 3.0 = %f\n" (Math.add 5.0 3.0);
  Printf.printf "Subtraction: 5.0 - 3.0 = %f\n" (Math.subtract 5.0 3.0);
  Printf.printf "Multiplication: 5.0 * 3.0 = %f\n" (Math.multiply 5.0 3.0);
  Printf.printf "Division: 10.0 / 2.0 = %f\n" (Math.divide 10.0 2.0);
  Printf.printf "Power: 2.0^3 = %f\n" (Math.power 2.0 3.0);
  Printf.printf "Square: 5.0^2 = %f\n" (Math.square 5.0);
  Printf.printf "Cube: 3.0^3 = %f\n" (Math.cube 3.0);
  Printf.printf "Square root of 16: %f\n" (Math.sqrt 16.0);
  Printf.printf "Sin of PI/2: %f\n" (Math.sin (Math.pi /. 2.0));
  Printf.printf "Natural log of e: %f\n" (Math.ln Math.e);
  Printf.printf "Factorial of 5: %d\n" (Math.factorial 5);
  Printf.printf "GCD of 12 and 8: %d\n" (Math.gcd 12 8);
  Printf.printf "LCM of 12 and 8: %d\n" (Math.lcm 12 8);
  Printf.printf "Is 17 prime? %b\n" (Math.is_prime 17);
  Printf.printf "Maximum of 5 and 3: %f\n" (Math.max 5.0 3.0);
  Printf.printf "Minimum of 5 and 3: %f\n" (Math.min 5.0 3.0)