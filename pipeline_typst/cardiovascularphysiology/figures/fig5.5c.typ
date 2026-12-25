// 图 5.5c 全收缩期（泛收缩期）杂音（室间隔缺损或房室瓣反流）：S1 至 S2 全程平台型杂音
#import "_pcg.typ": fig-pcg
#let hs = ()
#for k in range(0, 14) {
  let x = 9 + 5 * k
  hs.push((x, 33, 66))
}
#fig-pcg(104, hatch-lines: hs)
