#import "../_vec_common.typ": *
// 邻接法系统发育树：t1–t6 六个末端
#fig(640, 720, 10 / 640, P => {
  draw.rect(P(0, 0), P(640, 720), fill: rgb("#ebebeb"), stroke: none)
  let st = (paint: rgb("#333333"), thickness: 2.4pt)
  // 根部与主干
  draw.line(P(90, 380), P(90, 660), stroke: st)
  draw.line(P(90, 380), P(130, 380), stroke: st)
  draw.line(P(130, 380), P(130, 500), stroke: st)
  draw.line(P(130, 500), P(160, 500), stroke: st)
  draw.line(P(130, 500), P(130, 660), stroke: st)
  draw.line(P(130, 660), P(230, 660), stroke: st)
  // 上方 t4/t2
  draw.line(P(130, 380), P(130, 250), stroke: st)
  draw.line(P(130, 250), P(160, 250), stroke: st)
  draw.line(P(160, 250), P(160, 110), stroke: st)
  draw.line(P(160, 110), P(210, 110), stroke: st)
  draw.line(P(160, 250), P(160, 350), stroke: st)
  draw.line(P(160, 350), P(210, 350), stroke: st)
  draw.line(P(130, 250), P(130, 420), stroke: st)
  draw.line(P(130, 420), P(160, 420), stroke: st)
  draw.line(P(160, 420), P(210, 420), stroke: st)
  // 中下 t3/t1
  draw.line(P(130, 500), P(230, 500), stroke: st)
  draw.line(P(230, 500), P(230, 430), stroke: st)
  draw.line(P(230, 430), P(280, 430), stroke: st)
  draw.line(P(230, 500), P(230, 560), stroke: st)
  draw.line(P(230, 560), P(380, 560), stroke: st)
  for (s, x, y) in (("t4", 215, 105), ("t2", 215, 345), ("t5", 215, 415), ("t3", 285, 425), ("t1", 385, 555), ("t6", 235, 655)) {
    t(P, x, y, s, size: 12pt)
  }
})
