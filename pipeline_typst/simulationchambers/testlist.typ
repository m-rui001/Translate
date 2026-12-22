#let inspect(items) = {
  let ch = items.fields().children
  for c in ch [
    #repr(c.fields()) \
  ]
}
#inspect([
  [alpha],
  [beta]
])
