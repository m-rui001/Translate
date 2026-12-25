// =====================================================================
// 图 2.62 —— 真菌菌丝类型的形态比较：
//   有隔菌丝(septate hyphae)、无隔/多核菌丝(coenocytic hyphae)、
//   假菌丝(pseudohyphae，由芽生酵母细胞相连而成)
// 原图：2.62.jpg（936×258）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 936
#let H = 258
#let k = kit(W, H, wcm: 14.0)
#let (P, circle, curve, pl, txt) = (k.P, k.circle, k.curve, k.pl, k.txt)
#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh")

#let bg = rgb("#dfe0ec")
#let tubed = rgb("#a89060")
#let tube = rgb("#dccda6")
#let nucl = rgb("#b8a47a")
#let wall = rgb("#8a7a58")

// 菌丝（粗管：外层描边 + 内层填充 + 细胞核点 + 可选隔膜）
#let hypha(pts, septa: false, nuc: true, t: 20pt) = {
  curve(pts, stroke: st(tubed, t + 4pt))
  curve(pts, stroke: st(tube, t))
  // 细胞核（沿中心线小点）
  if nuc {
    for i in range(pts.len() - 1) {
      let a = pts.at(i)
      let b = pts.at(i + 1)
      for k in range(1, 4) {
        let tt = k / 4
        let x = a.at(0) + (b.at(0) - a.at(0)) * tt
        let y = a.at(1) + (b.at(1) - a.at(1)) * tt
        circle(x, y, 2.6, fill: nucl, stroke: none)
      }
    }
  }
  // 隔膜（横跨管壁的短线，垂直管方向）
  if septa {
    for i in range(pts.len() - 1) {
      let a = pts.at(i)
      let b = pts.at(i + 1)
      let dx = b.at(0) - a.at(0)
      let dy = b.at(1) - a.at(1)
      let len = calc.sqrt(dx * dx + dy * dy)
      let nx = -dy / len
      let ny = dx / len
      for tt in (0.25, 0.75) {
        let x = a.at(0) + dx * tt
        let y = a.at(1) + dy * tt
        draw.line(P(x - nx * 9, y - ny * 9), P(x + nx * 9, y + ny * 9), stroke: st(wall, 2.2pt))
      }
    }
  }
}

// 酵母细胞（椭圆 + 小芽体）
#let yeast(cx, cy, rx: 13, ry: 9, ang: 0deg) = {
  let pts = ()
  for i in range(20) {
    let a = i * 18deg
    let x = rx * calc.cos(a)
    let y = ry * calc.sin(a)
    pts.push((cx + x * calc.cos(ang) - y * calc.sin(ang), cy + x * calc.sin(ang) + y * calc.cos(ang)))
  }
  curve(pts, fill: tube, stroke: st(tubed, 1.8pt), close: true)
  circle(cx, cy, 2.6, fill: nucl, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 三个面板底板（浅蓝紫边框）
  draw.rect(P(6, 38), P(298, 220), fill: bg, stroke: st(rgb("#8a90a8"), 1.4pt))
  draw.rect(P(340, 38), P(632, 220), fill: bg, stroke: st(rgb("#8a90a8"), 1.4pt))
  draw.rect(P(674, 38), P(930, 220), fill: bg, stroke: st(rgb("#8a90a8"), 1.4pt))

  // 标题
  txt(150, 16, [有隔菌丝], size: 9.6pt)
  txt(486, 16, [多核（无隔）菌丝], size: 9.6pt)
  txt(802, 16, [假菌丝], size: 9.6pt)

  // ================= 面板 1：有隔菌丝 =================
  // 主菌丝（自左下向右上延伸，带分支）
  hypha(((6, 168), (70, 152), (140, 132), (216, 108), (298, 86)), septa: true)
  // 分支（自中部向右下）
  hypha(((140, 132), (186, 172), (240, 190), (298, 196)), septa: true)
  // 分支（自左上向右上）
  hypha(((70, 152), (108, 128), (150, 112), (196, 96)), septa: true)

  // ================= 面板 2：无隔（多核）菌丝 =================
  hypha(((340, 172), (404, 156), (470, 140), (540, 112), (604, 88), (632, 78)), septa: false)
  hypha(((470, 140), (508, 174), (556, 190), (618, 198)), septa: false)
  hypha(((404, 156), (430, 120), (470, 104), (520, 92)), septa: false)

  // ================= 面板 3：假菌丝（酵母细胞链）=================
  // 主链：一列椭圆细胞，斜向右上
  for (i, (cx, cy, ang)) in ((700, 190, -4deg), (724, 180, 16deg), (748, 172, -10deg), (772, 160, 20deg),
                              (794, 150, -8deg), (818, 142, 12deg), (840, 132, -14deg)).enumerate() {
    yeast(cx, cy, rx: 14, ry: 10, ang: ang)
  }
  // 分支链（向右上翘起）
  for (cx, cy, ang) in ((752, 140, -40deg), (764, 118, -50deg), (778, 98, -60deg), (792, 80, -64deg)) {
    yeast(cx, cy, rx: 13, ry: 9.5, ang: ang)
  }
  // 分支链（右下）
  for (cx, cy, ang) in ((830, 160, 50deg), (846, 182, 60deg), (862, 202, 64deg)) {
    yeast(cx, cy, rx: 13, ry: 9.5, ang: ang)
  }
  // 芽生小簇（分支末端成簇小球）
  for (bx, by, r) in ((700, 170, 7), (712, 158, 6), (688, 160, 6), (786, 64, 7), (800, 56, 6),
                      (778, 50, 6), (876, 196, 6), (892, 188, 5.5), (888, 208, 6),
                      (760, 132, 7), (774, 132, 6), (742, 128, 6), (812, 116, 6), (800, 126, 6),
                      (840, 158, 6), (858, 148, 5.5), (848, 172, 6)) {
    circle(bx, by, r, fill: tube, stroke: st(tubed, 1.6pt))
  }

  // 底部标注
  txt(344, 244, [霉菌], size: 10pt)
  txt(832, 244, [酵母细胞], size: 10pt)
  // 引线：yeast cells → 两处芽生细胞簇
  draw.line(P(796, 232), P(760, 200), stroke: st(ink, 1.4pt))
  draw.line(P(820, 232), P(856, 210), stroke: st(ink, 1.4pt))
})
