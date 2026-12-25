// 图 5.5a 收缩早期杂音（小型室间隔缺损）：S1 后立即出现递减型杂音，止于收缩早期
#import "_pcg.typ": fig-pcg
#let hs = ()
#for k in range(0, 8) {
  let x = 6 + 5 * k
  let t = (x - 6) / 38
  hs.push((x, 5 + 29 * t, 84 - 29 * t))
}
#fig-pcg(105, hatch-lines: hs)
