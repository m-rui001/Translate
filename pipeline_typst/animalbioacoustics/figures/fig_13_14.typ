// 图 13.14 斑胸草雀与虎皮鹦鹉在合唱掩蔽声同地（黑箱）与空间分离（绿箱）条件下的鸣唱检测信噪比阈值
#set page(width: 11.5cm, height: 7.92cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 562
#let H = 387
#let u = 11.5 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

// 虎皮鹦鹉头（小图）
#let budgie(cx, cy) = {
  draw.circle(P(cx, cy), radius: 34 * u, fill: rgb("#c8d84a"), stroke: 1.0pt + ink)
  draw.line(..(P(cx + 26, cy - 18), P(cx + 46, cy - 8), P(cx + 30, cy + 6), P(cx + 14, cy - 2)), close: true, fill: rgb("#e8d84a"), stroke: 0.8pt + ink)
  draw.line(..(P(cx + 44, cy - 8), P(cx + 54, cy), P(cx + 42, cy + 4)), close: true, fill: luma(60), stroke: 0.7pt + ink)
  draw.circle(P(cx + 16, cy - 10), radius: 4 * u, fill: ink, stroke: none)
  for k in range(0, 4) {
    draw.line(P(cx - 8 + k * 8, cy + 16), P(cx - 12 + k * 8, cy + 34), stroke: 1.6pt + luma(60))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 84
  let x1 = 520
  let y0 = 30
  let y1 = 300
  // y: -30..+20 dB
  let fy(v) = y1 - (v + 30) / 50 * (y1 - y0)
  for v in (-30, -20, -10, 0, 10, 20) {
    draw.line(P(x0, fy(v)), P(x1, fy(v)), stroke: 0.3pt + luma(215))
    draw.line(P(x0 - 5, fy(v)), P(x0, fy(v)), stroke: 0.7pt + ink)
    draw.content(P(x0 - 9, fy(v)), anchor: "east", text(size: 7.4pt, fill: ink)[#v])
  }
  draw.line(P(x0, y0), P(x0, y1), stroke: 0.9pt + ink)
  draw.line(P(x0, fy(0)), P(x1, fy(0)), stroke: 0.8pt + ink)
  draw.content(P(22, (y0 + y1) / 2), anchor: "center", text(size: 8.6pt, fill: ink, rotate(-90deg, reflow: true)[Threshold [dB]]))
  // 两组：Zebra Finches / Budgerigars
  let groups = ((235, "斑胸草雀", 13.5, 3.5, -17.5, 5.5), (390, "虎皮鹦鹉", -2.8, 2.0, -20.5, 4.5))
  for (gx, name, v_black, e_black, v_green, e_green) in groups {
    // 黑箱（同地）
    let bw = 34
    let yb = fy(v_black)
    let eg = e_black / 50 * (y1 - y0)
    draw.rect(P(gx - bw / 2, yb), P(gx + bw / 2, fy(0)), fill: ink, stroke: 0.8pt + ink)
    draw.line(P(gx, yb - eg), P(gx, yb + eg), stroke: 1.0pt + ink)
    draw.line(P(gx - 8, yb - eg), P(gx + 8, yb - eg), stroke: 1.0pt + ink)
    draw.line(P(gx - 8, yb + eg), P(gx + 8, yb + eg), stroke: 1.0pt + ink)
    // 绿箱（分离）
    let ggx = gx + 46
    let yg = fy(v_green)
    let eg2 = e_green / 50 * (y1 - y0)
    draw.rect(P(ggx - bw / 2, yg), P(ggx + bw / 2, fy(0)), fill: rgb("#3aa83a"), stroke: 0.8pt + ink)
    draw.line(P(ggx, yg - eg2), P(ggx, yg + eg2), stroke: 1.0pt + ink)
    draw.line(P(ggx - 8, yg - eg2), P(ggx + 8, yg - eg2), stroke: 1.0pt + ink)
    draw.line(P(ggx - 8, yg + eg2), P(ggx + 8, yg + eg2), stroke: 1.0pt + ink)
    draw.content(P(gx + 23, y1 + 20), anchor: "center", text(size: 8pt, fill: ink)[#name])
  }
  // inset：鸟头 + speaker + signal
  budgie(150, 60)
  draw.content(P(64, 120), anchor: "west", text(size: 7pt, fill: ink)[掩蔽声])
  draw.content(P(150, 26), anchor: "center", text(size: 6.6pt, fill: ink)[虎皮鹦鹉])
  // 左下小扬声器
  draw.line(..(P(70, 130), P(92, 118), P(92, 142), P(70, 130)), close: true, fill: white, stroke: 0.9pt + ink)
  draw.content(P(64, 150), anchor: "west", text(size: 7pt, fill: ink)[信号])
})
