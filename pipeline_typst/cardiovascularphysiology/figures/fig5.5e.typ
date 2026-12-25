// 图 5.5e 舒张早期杂音（主动脉瓣反流）：S2 后立即出现递减型杂音
#import "_pcg.typ": fig-pcg
#let hs = ()
#for k in range(0, 7) {
  let x = 86 + 5 * k
  let t = (x - 86) / 30
  let hh = 31.5 - 21.5 * t
  hs.push((x, 46.5 - hh, 46.5 + hh))
}
#fig-pcg(104, hatch-lines: hs)
