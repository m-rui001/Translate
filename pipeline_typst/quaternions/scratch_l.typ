#import "style.typ": *
#show math.equation.where(block: true): it => context {
  let w = measure(it).width
  let avail = 476pt
  if w > avail {
    box(width: avail, align(center, scale(x: (avail / w) * 100%, it)))
  } else { it }
}
#eqn("1.1.1")[$ a + b + c + d + e + f + g + h + i + j + k + l + m + n + o + p + q + r + s + t + u + v + w + x + y + z + a + b + c + d + e + f + g + h + i + j + k + l + m + n + o + p + q + r + s + t + u + v + w + x + y + z $]
