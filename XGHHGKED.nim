import macros

# Generated macro for repeating code
macro repeatCode(times: static[int], code: untyped): untyped =
  result = newStmtList()
  for i in 0..<times:
    let stmt = code.copy()
    result.add(stmt)

# Example usage of the macro
proc main() =
  repeatCode(3):
    echo "Repeated line"

main()
