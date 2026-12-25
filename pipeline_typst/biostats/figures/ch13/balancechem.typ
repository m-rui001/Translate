#import "../_vec_common.typ": *
// 古典天平线描图（白色背景、黑色粗线）：横梁、立柱、底座与两个吊盘
#fig(652, 700, 10 / 652, P => {
  draw.rect(P(0, 0), P(652, 700), fill: white, stroke: none)
  let st = (paint: black, thickness: 5pt, join: "round", cap: "round")
  // 底座与立柱
  draw.line(P(240, 620), P(120, 660), stroke: st)
  draw.line(P(240, 620), P(360, 660), stroke: st)
  draw.line(P(120, 660), P(360, 660), stroke: st)
  draw.line(P(150, 690), P(240, 660), P(330, 690), stroke: st)
  draw.line(P(350, 590), P(470, 600), P(520, 580), stroke: st)
  draw.line(P(240, 590), P(240, 100), stroke: st)
  draw.line(P(232, 590), P(232, 100), stroke: st)
  draw.line(P(248, 590), P(248, 100), stroke: st)
  // 横梁（中间粗、两端细的弧形）
  draw.line(P(60, 80), P(140, 50), P(300, 40), P(480, 48), P(590, 80), stroke: (paint: black, thickness: 8pt, join: "round"))
  draw.line(P(60, 80), P(100, 110), P(300, 60), P(500, 105), P(590, 80), stroke: (paint: black, thickness: 4pt))
  // 横梁中间装饰
  draw.line(P(160, 70), P(220, 95), P(300, 65), P(380, 95), P(450, 68), stroke: (paint: black, thickness: 4pt))
  draw.line(P(240, 100), P(300, 65), stroke: (paint: black, thickness: 4pt))
  draw.line(P(300, 65), P(360, 115), stroke: (paint: black, thickness: 4pt))
  // 吊钩与链条
  for sx in (70, 560) {
    draw.line(P(sx, 80), P(sx, 120), stroke: st)
    draw.circle(P(sx, 130), radius: 9pt, fill: none, stroke: (paint: black, thickness: 4pt))
    draw.line(P(sx - 30, 190), P(sx - 5, 140), stroke: (paint: black, thickness: 3pt))
    draw.line(P(sx + 30, 190), P(sx + 5, 140), stroke: (paint: black, thickness: 3pt))
  }
  // 两个吊盘（梯形篮）
  let pan(cx) = {
    draw.line(P(cx - 50, 175), P(cx + 50, 175), stroke: (paint: black, thickness: 8pt))
    draw.line(P(cx - 46, 175), P(cx - 52, 500), stroke: (paint: black, thickness: 6pt))
    draw.line(P(cx + 46, 175), P(cx + 52, 500), stroke: (paint: black, thickness: 6pt))
    // 椭圆底
    draw.circle(P(cx, 505), radius: 0.55cm, fill: white, stroke: (paint: black, thickness: 5pt))
    draw.line(P(cx - 48, 492), P(cx - 15, 512), stroke: (paint: black, thickness: 3pt))
    draw.line(P(cx + 48, 492), P(cx + 15, 512), stroke: (paint: black, thickness: 3pt))
    draw.line(P(cx - 30, 500), P(cx + 20, 500), stroke: (paint: black, thickness: 3pt))
  }
  pan(100)
  pan(555)
})
