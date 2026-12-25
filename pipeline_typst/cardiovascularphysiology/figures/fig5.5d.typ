// 图 5.5d 收缩晚期杂音（二尖瓣脱垂）：收缩中晚期递增型杂音，延续至 S2
#import "_pcg.typ": fig-pcg
#let hs = ()
#for k in range(0, 7) {
  let x = 42 + 5 * k
  let t = (x - 42) / 30
  let hh = 8 + 25 * t
  hs.push((x, 46 - hh, 46 + hh))
}
#fig-pcg(101, hatch-lines: hs)
