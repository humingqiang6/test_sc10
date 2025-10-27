(* OCaml数学函数模块 *)
module Math = struct
  (* 基本运算 *)
  let add x y = x +. y
  let subtract x y = x -. y
  let multiply x y = x *. y
  let divide x y = 
    if y = 0.0 then failwith "Division by zero"
    else x /. y

  (* 幂运算 *)
  let power base exp = base ** exp
  let square x = x *. x
  let cube x = x *. x *. x

  (* 开方运算 *)
  let sqrt x = 
    if x < 0.0 then failwith "Square root of negative number"
    else sqrt x

  (* 三角函数 *)
  let sin x = sin x
  let cos x = cos x
  let tan x = tan x
  let asin x = asin x
  let acos x = acos x
  let atan x = atan x
  let atan2 y x = atan2 y x

  (* 对数函数 *)
  let log x = log x  (* 自然对数 *)
  let log10 x = log10 x
  let log_base base x = (log x) /. (log base)

  (* 指数函数 *)
  let exp x = exp x

  (* 取绝对值 *)
  let abs x = abs_float x

  (* 取最大值和最小值 *)
  let max x y = if x > y then x else y
  let min x y = if x < y then x else y

  (* 取整函数 *)
  let floor x = floor x
  let ceil x = ceil x
  let round x = 
    if x >= 0.0 then floor (x +. 0.5)
    else ceil (x -. 0.5)

  (* 常数定义 *)
  let pi = 3.14159265358979323846
  let e = 2.7182818284590452354
end