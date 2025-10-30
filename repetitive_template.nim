# Template for generating repetitive code in Nim
# This example shows how to create multiple similar functions or procedures

import macros

# Example template that generates multiple similar procedures
template generateRepeatedCode(namePrefix: string, count: int) =
  ## Generates 'count' number of procedures with names starting with 'namePrefix'
  var generatedCode = newNimNode(nnkStmtList)
  
  for i in 1..count:
    let procName = ident(namePrefix & $i)
    let procDef = newProc(
      name = procName,
      body = newStmtList(
        newCall(ident("echo"), newStrLitNode("This is " & namePrefix & " number " & $i))
      )
    )
    generatedCode.add(procDef)
  
  result = generatedCode

# Generate 5 procedures with prefix "myFunc"
generateRepeatedCode("myFunc", 5)

# Another example: Template to generate repetitive field definitions
template generateFields(fieldType: typedesc, fieldNames: varargs[string]) =
  ## Generates multiple fields of the same type
  result = newStmtList()
  for fieldName in fieldNames:
    let fieldDef = newIdentDefs(ident(fieldName), getTypeInst(fieldType))
    result.add(fieldDef)

# Example usage of the template in a type definition
type
  MyStruct = object
    generateFields(int, "field1", "field2", "field3", "field4", "field5")

# Template to generate repetitive operations
template repeatOperation(operation: untyped, times: int) =
  ## Repeats the given operation 'times' number of times
  block:
    var i = 0
    while i < times:
      `operation`
      inc(i)

# Example usage of repeatOperation
proc exampleRepeat() =
  var counter = 0
  repeatOperation:
    inc(counter)
    echo "Counter is now: ", counter
  , 3

# Template to generate getter and setter methods
template generateGetSet(objType: typedesc, fieldName: untyped) =
  ## Generates getter and setter methods for a field
  let getterName = ident("get" & capitalizeAscii($fieldName))
  let setterName = ident("set" & capitalizeAscii($fieldName))
  
  result = newStmtList()
  # Getter
  result.add(newProc(
    name = getterName,
    params = @[
      newIdentDefs(ident("self"), getTypeInst(objType))
    ],
    body = newStmtList(
      newReturn(newDotExpr(ident("self"), fieldName))
    )
  ))
  
  # Setter
  result.add(newProc(
    name = setterName,
    params = @[
      newIdentDefs(ident("self"), newIdentDefs(nil, getTypeInst(objType))),
      newIdentDefs(ident("value"), fieldName.getType)
    ],
    body = newStmtList(
      newAssignment(newDotExpr(ident("self"), fieldName), ident("value"))
    )
  ))

# Example of a simple template for creating multiple variable declarations
template declareMultipleVars(varType: typedesc, varNames: varargs[string]) =
  ## Declares multiple variables of the same type
  block:
    when compiles(varType):
      for name in varNames:
        block:
          let varIdent = ident(name)
          let typeIdent = getTypeInst(varType)
          `varIdent`: `typeIdent`

# Usage example:
proc main() =
  echo "Generated procedures:"
  myFunc1()
  myFunc2()
  myFunc3()
  
  echo "\nUsing repeat operation:"
  exampleRepeat()
  
  echo "\nTemplate created successfully!"

when isMainModule:
  main()