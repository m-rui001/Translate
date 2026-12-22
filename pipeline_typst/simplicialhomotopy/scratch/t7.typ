#let f() = {
  let a = (1, 2)
  "x"
  a
}
#panic(repr(f()))
