(* OCaml模块：封装数学函数 *)
module Math = struct
  (* 基本运算函数 *)
  let add x y = x +. y
  let subtract x y = x -. y
  let multiply x y = x *. y
  let divide x y = 
    if y = 0.0 then 
      failwith "Division by zero"
    else 
      x /. y

  (* 幂运算和根运算 *)
  let power base exponent = base ** exponent
  let square x = x *. x
  let cube x = x *. x *. x
  let sqrt x = 
    if x < 0.0 then 
      failwith "Square root of negative number"
    else 
      sqrt x

  (* 三角函数 *)
  let sin x = sin x
  let cos x = cos x
  let tan x = tan x
  let asin x = asin x
  let acos x = acos x
  let atan x = atan x

  (* 对数函数 *)
  let ln x = log x
  let log10 x = log10 x
  let log_base base value = (log value) /. (log base)

  (* 绝对值和符号 *)
  let abs x = if x >= 0.0 then x else -. x
  let sign x = 
    if x > 0.0 then 1.0 
    else if x < 0.0 then -1.0 
    else 0.0

  (* 最大值和最小值 *)
  let max x y = if x > y then x else y
  let min x y = if x < y then x else y

  (* 数值检查函数 *)
  let is_even n = (n mod 2) = 0
  let is_odd n = (n mod 2) <> 0
  let factorial n = 
    if n < 0 then 
      failwith "Factorial of negative number"
    else
      let rec fact acc i = 
        if i <= 1 then acc
        else fact (acc * i) (i - 1)
      in fact 1 n

  (* 常数定义 *)
  let pi = 3.14159265358979323846
  let e = 2.71828182845904523536
end