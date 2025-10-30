(* OCaml模块：封装数学函数 *)
module MathFunctions = struct
  (* 计算平方 *)
  let square x = x *. x

  (* 计算立方 *)
  let cube x = x *. x *. x

  (* 计算两个数的最大值 *)
  let max a b = if a > b then a else b

  (* 计算两个数的最小值 *)
  let min a b = if a < b then a else b

  (* 计算绝对值 *)
  let abs x = if x >= 0.0 then x else -.x

  (* 计算两数之和 *)
  let add a b = a +. b

  (* 计算两数之差 *)
  let sub a b = a -. b

  (* 计算两数之积 *)
  let mul a b = a *. b

  (* 计算两数之商 *)
  let div a b = if b <> 0.0 then a /. b else failwith "Division by zero"

  (* 计算幂运算 *)
  let pow base exp = base ** exp

  (* 计算平方根 *)
  let sqrt x = if x >= 0.0 then sqrt x else failwith "Square root of negative number"

  (* 计算阶乘 *)
  let factorial n =
    if n < 0 then failwith "Factorial of negative number"
    else
      let rec fact acc i = if i <= n then fact (acc * i) (i + 1) else acc in
      fact 1 1

  (* 计算圆的面积 *)
  let circle_area r = 3.141592653589793 *. (r *. r)

  (* 计算圆的周长 *)
  let circle_circumference r = 2.0 *. 3.141592653589793 *. r

  (* 将角度转换为弧度 *)
  let degrees_to_radians deg = deg *. (3.141592653589793 /. 180.0)

  (* 将弧度转换为角度 *)
  let radians_to_degrees rad = rad *. (180.0 /. 3.141592653589793)
end

(* 使用示例 *)
let () =
  Printf.printf "Square of 5.0: %f\n" (MathFunctions.square 5.0);
  Printf.printf "Cube of 3.0: %f\n" (MathFunctions.cube 3.0);
  Printf.printf "Max of 10.0 and 5.0: %f\n" (MathFunctions.max 10.0 5.0);
  Printf.printf "Min of 10.0 and 5.0: %f\n" (MathFunctions.min 10.0 5.0);
  Printf.printf "Absolute value of -7.0: %f\n" (MathFunctions.abs (-7.0));
  Printf.printf "Factorial of 5: %d\n" (MathFunctions.factorial 5);
  Printf.printf "Circle area with radius 3: %f\n" (MathFunctions.circle_area 3.0);
  Printf.printf "Circle circumference with radius 3: %f\n" (MathFunctions.circle_circumference 3.0)