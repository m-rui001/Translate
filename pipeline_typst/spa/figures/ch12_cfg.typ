// =====================================================================
// 图 12.x —— 示例程序的控制流图及程序点（原图 ch12_cfg.png，351×444 px）
// 结构：entry → var x → x = 0 → input → (true) x = x + 2 → 回到 input
//                                       └ (false) exit
// 每个框底部的小黑点表示该程序点；循环边用左侧大回环表示。
// 坐标系沿用原图像素（左上原点、y 向下），P(x, y) 换算到 CeTZ。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 10.0                  // 画布宽 10 cm，保持原图宽高比
#let PW = 351                  // 原图像素宽
#let PH = 444                  // 原图像素高
#let u = W / PW
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

// 画带图的方框；px/py 为原图左上角坐标
#let node(x0, y0, x1, y1, body, mono: true) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 1.2pt)
  let t = if mono {
    text(font: ("Consolas", "DejaVu Sans Mono", "Noto Sans SC"), size: 16pt, body)
  } else {
    text(size: 16pt, style: "italic", body)
  }
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), t, anchor: "center")
}

// 程序点：方框底边中点处的实心黑点
#let progdot(cx, cy) = {
  draw.circle(P(cx, cy), radius: 5.2 * u, fill: black, stroke: none)
}

// 普通向下箭头：从点正下方指向下一框顶边
#let down-arrow(cx, y0, y1) = {
  draw.line(P(cx, y0 + 5), P(cx, y1 - 1), stroke: 1.2pt,
    mark: (end: "stealth", fill: black, scale: 0.9))
}

#context canvas({
  // 白色满幅底板，固定 bbox
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---- 各个程序点方框 ----
  node(191, 15, 275, 52, [entry], mono: false)
  node(185, 100, 282, 137, [var x])
  node(179, 185, 288, 222, [x = 0])
  node(185, 270, 282, 307, [input])
  node(57, 355, 227, 392, [x = x + 2])
  node(252, 392, 318, 428, [exit], mono: false)

  // ---- 各框底部的程序点 ----
  progdot(233, 52)
  progdot(233, 137)
  progdot(233, 222)
  progdot(233, 307)
  progdot(142, 392)
  progdot(285, 428)

  // ---- 顺序控制流 ----
  down-arrow(233, 52, 100)
  down-arrow(233, 137, 185)
  down-arrow(233, 222, 270)

  // ---- 条件分支 true / false ----
  draw.line(P(233, 312), P(142, 354), stroke: 1.2pt,
    mark: (end: "stealth", fill: black, scale: 0.9))
  draw.line(P(233, 312), P(285, 391), stroke: 1.2pt,
    mark: (end: "stealth", fill: black, scale: 0.9))
  draw.content(P(172, 320), text(size: 15pt, style: "italic")[true], anchor: "center")
  draw.content(P(281, 332), text(size: 15pt, style: "italic")[false], anchor: "center")

  // ---- 回边：从 x = x + 2 底部点绕左侧回到 input 顶部 ----
  // 用四段三次贝塞尔拼成平滑大回环，末端箭头指向 input 框顶边
  draw.bezier(P(142, 397), P(25, 405),
    P(95, 425), P(25, 425), stroke: 1.2pt)
  draw.bezier(P(25, 405), P(22, 255),
    P(18, 360), P(18, 285), stroke: 1.2pt)
  draw.bezier(P(22, 255), P(110, 232),
    P(25, 225), P(70, 228), stroke: 1.2pt)
  draw.bezier(P(110, 232), P(229, 269),
    P(170, 234), P(208, 242), stroke: 1.2pt,
    mark: (end: "stealth", fill: black, scale: 0.9))
})
