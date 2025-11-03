(* Define an algebraic data type for representing different geometric shapes *)
type shape = 
  | Circle of float  (* radius *)
  | Rectangle of float * float  (* width * height *)
  | Triangle of float * float * float  (* three sides *)
  | Square of float  (* side length *)
  | Pentagon of float  (* side length, assuming regular pentagon *)
;;

(* Example functions to work with shapes *)
let area = function
  | Circle r -> 3.14159 *. r *. r
  | Rectangle (w, h) -> w *. h
  | Square s -> s *. s
  | Triangle (a, b, c) -> 
      (* Using Heron's formula *)
      let s = (a +. b +. c) /. 2.0 in
      sqrt (s *. (s -. a) *. (s -. b) *. (s -. c))
  | Pentagon side ->
      (* Area of regular pentagon: (1/4) * sqrt(25 + 10*sqrt(5)) * s^2 *)
      let sqrt5 = sqrt 5.0 in
      (25.0 +. 10.0 *. sqrt5) /. 4.0 *. side *. side
;;

let perimeter = function
  | Circle r -> 2.0 *. 3.14159 *. r
  | Rectangle (w, h) -> 2.0 *. (w +. h)
  | Square s -> 4.0 *. s
  | Triangle (a, b, c) -> a +. b +. c
  | Pentagon side -> 5.0 *. side
;;

(* Example usage *)
let () =
  let my_shapes = [
    Circle 5.0;
    Rectangle (4.0, 6.0);
    Square 3.0;
    Triangle (3.0, 4.0, 5.0);
    Pentagon 2.0
  ] in
  List.iter (fun shape -> 
    Printf.printf "Shape: %!"; 
    (match shape with
     | Circle r -> Printf.printf "Circle (radius: %.2f)\n" r
     | Rectangle (w, h) -> Printf.printf "Rectangle (%.2f x %.2f)\n" w h
     | Square s -> Printf.printf "Square (side: %.2f)\n" s
     | Triangle (a, b, c) -> Printf.printf "Triangle (%.2f, %.2f, %.2f)\n" a b c
     | Pentagon s -> Printf.printf "Pentagon (side: %.2f)\n" s
    );
    Printf.printf "Area: %.2f\n" (area shape);
    Printf.printf "Perimeter: %.2f\n\n" (perimeter shape)
  ) my_shapes