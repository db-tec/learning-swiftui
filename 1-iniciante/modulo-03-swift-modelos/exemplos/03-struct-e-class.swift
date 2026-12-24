struct PontoStruct { var x = 0 }
final class PontoClass { var x = 0 }

// struct: a atribuição faz uma CÓPIA.
let a = PontoStruct()
var b = a
b.x = 10
print("struct -> a: \(a.x), b: \(b.x)")

// class: as duas constantes apontam para o MESMO objeto.
let c = PontoClass()
let d = c
d.x = 10
print("class  -> c: \(c.x), d: \(d.x)")
