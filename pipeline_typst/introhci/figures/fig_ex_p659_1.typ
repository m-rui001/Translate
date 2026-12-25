// ============================================================
// 练习题图(p659 第 1 题)-- 输液泵控制面板线稿
// 左侧:带状态图标的显示屏(VTBI / Time / Tot.Vol. 与 80 mL/h 大字)
// 屏幕上方 3 个圆角小按钮;中部:方向键 ▲◀▶▼、C、BOL、电源、OK、▼▼、
// 起止(start/stop 半黑)按键;右侧竖条面板:圆形出仓键(▲+横线)。
// 原图:figures/fig_ex_p659_1.png(1296×378 px);坐标系沿用原图像素(y 向下)
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1296
#let H = 378
#let wcm = 16
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let sans = ("Arial", "Liberation Sans", "Noto Sans SC")
#set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
#set text(font: sans, lang: "en", size: 9pt)

// 线稿折线
#let poly(pts, th: 2.0pt, fill: none, close: false) = {
  draw.line(..pts.map(((x, y)) => P(x, y)),
    stroke: (paint: ink, thickness: th), fill: fill, close: close)
}
// 圆角矩形
#let rrect(x0, y0, x1, y1, r: 10, th: 2.0pt, fill: none) = {
  draw.rect(P(x0, y0), P(x1, y1), radius: r * u,
    fill: fill, stroke: (paint: ink, thickness: th))
}
// 实心三角
#let tri(cx, cy, size, ang: 0deg) = {
  let pts = range(0, 3).map(i => {
    let a = ang + i * 120deg
    P(cx + size * calc.cos(a), cy + size * calc.sin(a))
  })
  draw.line(..pts, fill: ink, stroke: none, close: true)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 机身外轮廓 ----------
  poly(((22, 36), (45, 16), (1176, 20), (1192, 38), (1182, 70), (1150, 76),
        (1142, 310), (1136, 356), (1120, 362), (32, 354), (18, 340), (22, 36)), th: 2.2pt)
  // 上部提手/接缝
  poly(((46, 22), (46, 46), (1196, 46), (1182, 26)), th: 1.6pt)
  // 显示屏区域外框(左侧大面板)
  poly(((72, 86), (584, 92), (600, 112), (586, 236), (572, 248), (76, 240), (62, 224), (64, 100), (72, 86)), th: 2.0pt)
  // 显示屏内框
  rrect(84, 118, 572, 224, r: 4, th: 1.8pt)
  // 中部按键区外框
  poly(((608, 102), (1124, 100), (1128, 118), (1112, 286), (1096, 304), (592, 300), (578, 284), (592, 114), (608, 102)), th: 2.0pt)
  // 右侧竖条面板
  rrect(1150, 52, 1244, 364, r: 10, th: 2.2pt)

  // ---------- 屏幕上方 3 个圆角小按钮 ----------
  for (bx, bw) in ((242, 44), (310, 44), (374, 44)) {
    rrect(bx, 64, bx + bw, 86, r: 8, th: 2.0pt)
  }

  // ---------- 屏幕内状态图标(顶部一排) ----------
  // 电池图标
  rrect(96, 130, 140, 152, r: 3, th: 1.8pt)
  draw.line(P(102, 136), P(132, 148), stroke: (paint: ink, thickness: 1.6pt))
  draw.line(P(102, 148), P(124, 136), stroke: (paint: ink, thickness: 1.6pt))
  draw.line(P(140, 138), P(146, 138), P(146, 146), P(140, 146), stroke: (paint: ink, thickness: 1.6pt))
  // 插头图标
  rrect(154, 132, 190, 150, r: 6, th: 1.8pt)
  draw.line(P(162, 132), P(162, 126), stroke: (paint: ink, thickness: 1.8pt))
  draw.line(P(182, 132), P(182, 126), stroke: (paint: ink, thickness: 1.8pt))
  draw.line(P(190, 141), P(202, 141), stroke: (paint: ink, thickness: 1.8pt))
  // 横条图标
  rrect(210, 136, 282, 146, r: 3, th: 1.6pt)
  // 虚线
  for i in range(0, 5) {
    draw.line(P(208 + i * 16, 156), P(218 + i * 16, 156), stroke: (paint: ink, thickness: 1.4pt))
  }
  // 方框∩形图标
  poly(((294, 146), (294, 130), (338, 130), (338, 146)), th: 1.8pt)
  poly(((338, 138), (346, 138), (334, 138), (346, 138)), th: 1.6pt)
  tri(336, 142, 5, ang: 0deg)
  // 三个向左箭头
  for i in range(0, 3) {
    let ax = 398 + i * 19
    poly(((ax + 9, 130), (ax, 140), (ax + 9, 150)), th: 1.8pt)
  }

  // ---------- 屏幕文字 ----------
  let st(x, y, body, size: 13pt, anchor: "west") = draw.content(P(x, y), anchor: anchor,
    text(size: size, fill: ink, body))
  st(94, 160, [VTBI: 113 mL], size: 5.6pt)
  st(94, 180, [Time: 1:25 h:min], size: 5.6pt)
  st(94, 200, [Tot.Vol.: 0.79 mL], size: 5.6pt)
  // 大号 80 与单位
  draw.content(P(508, 168), anchor: "center", text(size: 21pt, fill: ink)[80])
  draw.content(P(490, 210), anchor: "center", text(size: 8pt, fill: ink)[mL/h])

  // ---------- 按键区 ----------
  // 圆形按键基元(空心圆 + 文本/符号)
  let btn(cx, cy, r: 24, label: none, fill: none) = {
    draw.circle(P(cx, cy), radius: r * u, fill: fill, stroke: (paint: ink, thickness: 2.0pt))
    if label != none {
      draw.content(P(cx, cy), anchor: "center", text(fill: ink, size: 8.8pt, label))
    }
  }
  // 方向键:上/左/右/下
  btn(700, 128, r: 24, label: none)
  tri(700, 128, 11, ang: -90deg)
  btn(626, 196, r: 24, label: none)
  tri(626, 196, 11, ang: 180deg)
  btn(776, 196, r: 24, label: none)
  tri(776, 196, 11, ang: 0deg)
  btn(700, 268, r: 24, label: none)
  tri(700, 268, 11, ang: 90deg)
  // C / BOL / 电源
  btn(856, 130, r: 25, label: [C], fill: rgb("#eeeeee"))
  btn(930, 130, r: 25, label: none)
  draw.content(P(930, 122), anchor: "center", text(size: 7.4pt)[BOL])
  tri(918, 142, 4, ang: 180deg)
  tri(942, 142, 4, ang: 0deg)
  btn(1004, 130, r: 25, label: none, fill: rgb("#d8d8d8"))
  // 电源符号
  draw.circle(P(1004, 130), radius: 9 * u, stroke: (paint: ink, thickness: 1.8pt))
  draw.line(P(1004, 116), P(1004, 130), stroke: (paint: ink, thickness: 2.2pt))
  // OK / ▼▼ / start-stop
  btn(856, 262, r: 24, label: [OK])
  btn(930, 262, r: 24, label: none)
  tri(930, 252, 5, ang: 90deg)
  tri(930, 270, 5, ang: 90deg)
  // start/stop 半黑圆
  draw.circle(P(1004, 262), radius: 24 * u, fill: white, stroke: (paint: ink, thickness: 2.2pt))
  draw.rect(P(984, 262), P(1024, 284), fill: rgb("#222222"), stroke: none)
  draw.circle(P(1004, 262), radius: 24 * u, fill: none, stroke: (paint: ink, thickness: 2.2pt))
  draw.content(P(1004, 254), anchor: "center", text(size: 5.6pt)[start])
  draw.content(P(1004, 270), anchor: "center", text(fill: white, size: 5.6pt)[stop])

  // ---------- 右侧出仓键 ----------
  draw.circle(P(1200, 196), radius: 28 * u, fill: white, stroke: (paint: ink, thickness: 2.0pt))
  tri(1200, 186, 9, ang: -90deg)
  draw.line(P(1182, 202), P(1218, 202), stroke: (paint: ink, thickness: 2.6pt))
}, length: 1cm)
