proc printMultiplicationTable(size: int = 10) =
  ## Prints a multiplication table of given size (default 10x10)
  
  # Helper function to pad string to a specific width
  proc padLeft(s: string, width: int): string =
    result = s
    while result.len < width:
      result = " " & result

  # Print header
  stdout.write(padLeft("", 3) & "|")
  for i in 1..size:
    stdout.write padLeft($i, 4)
  stdout.write("\n")
  
  # Print separator
  stdout.write(padLeft("", 3) & "|")
  for i in 1..size:
    stdout.write("----")
  stdout.write("\n")
  
  # Print rows
  for i in 1..size:
    stdout.write padLeft($i, 3) & "|"
    for j in 1..size:
      stdout.write padLeft($(i * j), 4)
    stdout.write("\n")

# Example usage
printMultiplicationTable(10)