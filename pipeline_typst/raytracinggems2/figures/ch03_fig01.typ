// ============================================================
// 图 3-1：针孔相机像平面与光线扇
// 上方水平粗线为像平面，下方黑点为投影中心，红色为相机光线，
// 两侧箭头标出视场（Field of View）。坐标沿用原图 849×281 像素。
// ============================================================
#set page(width: 849pt, height: 281pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let red = rgb(190, 40, 60)

// 带箭头的说明文字：label 在 (lx,ly)，箭头指向 (tx,ty)
#let annot(lx, ly, label, tx, ty, anchor: "center") = {
  draw.content(P(lx, ly), anchor: anchor, text(size: 14pt)[#label])
  draw.line(P(lx, ly), P(tx, ty), stroke: 1.3pt + black, mark: (end: "stealth", scale: 0.55, fill: black))
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 281), fill: white, stroke: none)
  // 像平面
  draw.line(P(36, 62), P(812, 62), stroke: 4pt + black)
  // 投影中心
  let cx = 435
  let cy = 195
  draw.circle(P(cx, cy), radius: 7, fill: black, stroke: none)
  // 对称光线扇
  for off in (0, 52, 108, 168, 232, 300, 355, 399) {
    for sx in (if off == 0 { (1,) } else { (-1, 1) }) {
      draw.line(P(cx, cy), P(cx + sx * off, 62), stroke: 1pt + red)
    }
  }
  // 标注
  annot(102, 34, "像平面", 102, 56)
  annot(200, 34, "相机光线", 265, 80)
  annot(305, 240, "视场", 378, 204)
  annot(480, 240, "投影中心", 451, 203)
  // 底部绿色分隔线
  draw.line(P(14, 268), P(833, 268), stroke: 4pt + rgb(0, 71, 49))
})
