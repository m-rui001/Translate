// ============================================================
// 图 49-5：相机移动引起的视差角计算（849×408 像素）
// 物体、当前相机与上一帧相机；绿色箭头为视向量 V、V_prev 与位移 C；
// 右侧推导为 Parallax = tan(acos(v • v_prev))。
// ============================================================
#set page(width: 849pt, height: 408pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 15pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let gd = rgb(130, 190, 40)
#let dg = rgb(90, 90, 90)

#let camera(cx, cy, ang) = {
  let pts = ()
  for (dx, dy) in ((-22, -27), (22, -27), (22, 27), (-22, 27)) {
    pts.push(P(cx + dx * calc.cos(ang) - dy * calc.sin(ang), cy + dx * calc.sin(ang) + dy * calc.cos(ang)))
  }
  draw.line(..pts, close: true, fill: dg, stroke: none)
  // 取景锥形口
  let tri = ()
  for (dx, dy) in ((-8, -30), (8, -30), (0, -16)) {
    tri.push(P(cx + dx * calc.cos(ang) - dy * calc.sin(ang), cy + dx * calc.sin(ang) + dy * calc.cos(ang)))
  }
  draw.line(..tri, close: true, fill: rgb(150, 150, 150), stroke: none)
}
#let varrow(x0, y0, x1, y1) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: 2pt + gd, mark: (end: "stealth", scale: 0.7, fill: gd))
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 408), fill: white, stroke: none)
  // 物体（云朵轮廓）
  let cloud = ()
  for i in range(28) {
    let a = 2 * calc.pi * i / 28
    let r = 34 + 6 * calc.sin(3 * a)
    cloud.push(P(285 + r * calc.cos(a) * 1.15, 45 + r * 0.75 * calc.sin(a)))
  }
  draw.line(..cloud, close: true, fill: white, stroke: 1.6pt + black)
  draw.content(P(285, 45), anchor: "center", text(size: 15pt)[Object])
  // 相机
  camera(85, 315, -0.35)
  draw.content(P(118, 348), anchor: "west", text(size: 15pt)[Camera])
  camera(238, 272, -0.35)
  draw.content(P(200, 322), anchor: "west", text(size: 15pt)[Camera (Previous)])
  // 绿色箭头
  varrow(108, 298, 252, 90)
  draw.content(P(176, 155), anchor: "center", text(size: 15pt)[V])
  varrow(105, 292, 190, 272)
  draw.content(P(140, 255), anchor: "center", text(size: 15pt)[C])
  varrow(240, 242, 268, 86)
  draw.content(P(258, 140), anchor: "center", text(size: 15pt)[#text(style: "italic")[V]#sub[prev]])
  // 粗箭头
  draw.line(P(330, 200), P(392, 200), stroke: 4pt + black, mark: (end: "triangle", scale: 0.85, fill: black))

  // 右图
  // 屏幕平面与相机
  camera(462, 330, 0.35)
  draw.content(P(490, 355), anchor: "west", text(size: 15pt)[Camera])
  draw.line(P(520, 300), P(600, 345), stroke: 2pt + black)
  draw.content(P(530, 322), anchor: "center", rotate(0.45rad, reflow: true, text(size: 12pt)[Screen Plane]))
  // 绿色箭头
  varrow(505, 312, 545, 105)
  draw.content(P(492, 180), anchor: "center", text(size: 14pt)[#text(style: "italic")[V]#sub[prev]])
  varrow(505, 312, 595, 122)
  draw.content(P(556, 158), anchor: "center", text(size: 15pt)[C])
  varrow(588, 302, 605, 100)
  draw.content(P(560, 220), anchor: "center", text(size: 15pt)[V])
  // 粗箭头与公式
  draw.line(P(650, 195), P(700, 195), stroke: 4pt + black, mark: (end: "triangle", scale: 0.85, fill: black))
  draw.content(P(730, 140), anchor: "west", text(size: 16pt)[Parallax =])
  draw.content(P(730, 170), anchor: "west", text(size: 16pt)[tan(acos(v • v#sub[prev]))])
  // 底部绿色分隔线
  draw.line(P(16, 378), P(832, 378), stroke: 5pt + rgb(0, 71, 49))
})
