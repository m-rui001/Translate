// 图 8.15  四旋翼飞行器旋翼构型（照片上的编号与旋转方向示意重绘）
// 原图 591×587（原图为实物照片 + 标注，此处为矢量示意）
#import "_kit.typ": *
#fig(591, 587, wcm: 9, h => {
  let (P, rect, circle, txt, ln, pl, arc, arr) = (h.P, h.rect, h.circle, h.txt, h.ln, h.pl, h.arc, h.arr)
  let green = rgb("#1f9e5a")
  let cyan = rgb("#1f8fc4")
  let body = rgb("#eeeeee")
  let prop = rgb("#c9c9c9")
  let cx = 296
  let cy = 300
  // 机身 X 形
  for (dx, dy) in ((-1, -1), (1, -1), (-1, 1), (1, 1)) {
    ln((cx, cy), (cx + dx * 180, cy + dy * 165), stroke: st(rgb("#555555"), 26pt))
  }
  circle(cx, cy, 96, fill: body, stroke: st(rgb("#aaaaaa"), 1.5pt))
  rect(cx - 26, cy - 16, cx + 26, cy + 16, fill: rgb("#dddddd"), stroke: st(rgb("#aaaaaa"), 1pt), radius: 3pt)
  // 四个旋翼
  let rotor(px, py, num, col, cw, num-pos) = {
    // 桨叶（两片细长椭圆近似）
    let ang = 45
    for s in (-1, 1) {
      ln((px - s * 36, py + s * 26), (px + s * 36, py - s * 26), stroke: st(prop, 26pt))
    }
    circle(px, py, 14, fill: rgb("#888888"), stroke: st(rgb("#444444"), 1.5pt))
    // 旋转方向弧与箭头
    let a0 = if cw { -150 } else { 30 }
    let a1 = if cw { -50 } else { 170 }
    arc(px, py, 68, a0, a1, stroke: st(rgb("#222222"), 3pt))
    let ang2 = a1 * 1deg
    let ex = px + 68 * calc.cos(ang2)
    let ey = py + 68 * calc.sin(ang2)
    let tx = if cw { -calc.sin(ang2) } else { calc.sin(ang2) }
    let ty = if cw { calc.cos(ang2) } else { -calc.cos(ang2) }
    pl(((ex + tx * 20, ey + ty * 20), (ex + 10 * calc.cos(ang2), ey + 10 * calc.sin(ang2)), (ex - 10 * calc.cos(ang2), ey - 10 * calc.sin(ang2))),
      fill: rgb("#222222"), stroke: none, close: true)
    // 彩色圆环
    circle(px, py, 95, fill: none, stroke: st(col, 4pt))
    // 编号
    txt(num-pos.at(0), num-pos.at(1), num, size: 20pt, weight: "bold")
  }
  rotor(140, 120, [1], green, true, (20, 46))
  rotor(462, 118, [2], cyan, false, (562, 46))
  rotor(462, 470, [3], green, true, (574, 566))
  rotor(140, 468, [4], cyan, false, (16, 566))
})
