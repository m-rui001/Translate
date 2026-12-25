// 图 5.5g 舒张晚期（收缩前期）杂音（二尖瓣狭窄）：舒张晚期递增型杂音，延续至下一 S1
#import "_pcg.typ": fig-pcg
#let hs = ()
#for k in range(0, 4) {
  let x = 147 + 5 * k
  let t = (x - 147) / 15
  hs.push((x, 46 - 42 * t, 56 + 29 * t))
}
#fig-pcg(111, hatch-lines: hs)
