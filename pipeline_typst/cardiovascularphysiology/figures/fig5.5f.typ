// 图 5.5f 舒张中期杂音（房间隔缺损）：S2 与下一 S1 之间呈菱形杂音
#import "_pcg.typ": fig-pcg
#let hs = ()
#for k in range(0, 9) {
  let x = 99 + 4 * k
  let hh = 8 + 26 * (1 - calc.abs(x - 115) / 16)
  hs.push((x, 47 - hh, 47 + hh))
}
#fig-pcg(109, hatch-lines: hs)
