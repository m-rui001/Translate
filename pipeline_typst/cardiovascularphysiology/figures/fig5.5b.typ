// 图 5.5b 收缩中期杂音（主动脉瓣狭窄）：S1 与 S2 之间呈菱形（递增—递减）杂音
#import "_pcg.typ": fig-pcg
#let hs = ()
#for k in range(0, 14) {
  let x = 5 + 5 * k
  let hh = 8 + 25 * (1 - calc.abs(x - 40) / 35)
  hs.push((x, 46 - hh, 46 + hh))
}
#fig-pcg(106, hatch-lines: hs)
