# Template for generating repetitive code in Nim
# This template demonstrates how to create macros for repetitive tasks

import macros

# A simple template macro to generate repetitive function definitions
macro generateRepeatedFunctions(funcNamePrefix: string, count: int, returnType: typed) =
  result = newStmtList()
  
  for i in 1..count:
    let funcName = ident(funcNamePrefix & $i)
    let body = newStmtList(
      newCall("echo", newStrLitNode("This is function " & funcNamePrefix & " " & $i))
    )
    
    let funcDef = newProc(
      name = funcName,
      parameters = @[],
      body = body
    )
    funcDef[^1] = returnType
    
    result.add(funcDef)

# Example usage of the template
generateRepeatedFunctions("myFunc", 5, int):
  # This will generate 5 functions: myFunc1, myFunc2, myFunc3, myFunc4, myFunc5
  # Each returning an int

# Another template for generating repetitive data structures
macro generateRepeatedFields(recordName: string, fieldCount: int, fieldType: typed) =
  result = newStmtList()
  
  var fields: seq[NimNode] = @[]
  for i in 1..fieldCount:
    fields.add(newIdentDefs(ident("field" & $i), fieldType))
  
  let recordDef = nnkTypeSection.newTree(
    nnkTypeDef.newTree(
      ident(recordName),
      newEmptyNode(),
      nnkObjectTy.newTree(
        newEmptyNode(),
        newEmptyNode(),
        nnkRecList.newTree(fields)
      )
    )
  )
  
  result.add(recordDef)

# Example usage
generateRepeatedFields("MyRecord", 3, int)

# Template for generating repetitive loops with different parameters
template repeatWithValues(body: untyped, values: varargs[untyped]) =
  for value in items([values]):
    block:
      let currentValue = value
      body

# Usage example:
# repeatWithValues:
#   echo "Processing: ", currentValue
# 1, 2, 3, 4, 5