// =====================================================================
// 图 48.2 —— “希望”模型与“绝望”模型（CeTZ 手工重绘）
// 原图：pipeline_typst/salutogenesis/figures/fig_48_2.png（1500×576 px）
//
// 左侧为 The “Hope” Model：红色 S 形上升箭头，表示从“活在当下”到
// “更好的人际关系”的良性循环；右侧为 The “Despair” Model：红色 S 形下降箭头，
// 表示“对未来的恐惧”的自证预言。曲线以双层红线近似原图渐变笔触。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15.0
#let pw = 1500
#let ph = 576
#let u = W / pw
#set page(width: W * 1cm, height: ph * u * 1cm, margin: 0pt)
#set text(font: ("Calibri", "Arial", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)

#let c-ink = rgb("#111111")
#let c-red = rgb("#C00000")
#let c-pink = rgb("#F4A6A6")

// 文字样式
#let t(body, size: 9.5pt, bold: false, italic: false) = text(
  font: ("Calibri", "Arial"), size: size, weight: if bold { "bold" } else { "regular" },
  style: if italic { "italic" } else { "normal" }, fill: c-ink, body,
)

// 绘制 S 形渐变箭头：先用浅粉粗弧打底，再叠深红细弧；末端三角箭头
#let s-arrow(pts, head) = {
  // 浅粉外层（宽、半透明感）
  draw.catmull(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke(paint: c-pink, thickness: 17pt))
  // 深红内层
  draw.catmull(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke(paint: c-red, thickness: 9pt))
  // 箭头三角形
  draw.line(..head.map(p => P(p.at(0), p.at(1))), close: true, fill: c-red, stroke: none)
}

#canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)

  // ================= 左侧：希望模型 =================
  draw.content(P(35, 95), t(bold: true, size: 12pt)[“希望”模型], anchor: "west")
  draw.content(P(35, 135), t(italic: true, size: 10pt)[（希望修改）], anchor: "west")

  // S 形上升曲线：自左下向右、再折回、最后冲向右上
  let hope-pts = (
    (235, 505), (350, 495), (425, 465), (435, 420), (390, 370),
    (320, 325), (285, 275), (310, 225), (355, 175), (385, 135),
  )
  s-arrow(hope-pts, ((388, 108), (430, 160), (355, 150)))

  // 沿曲线标签
  draw.content(P(55, 520), t[活在当下], anchor: "west")
  draw.content(P(105, 485), t[悲伤但要忍受它], anchor: "west")
  draw.content(P(235, 450), t[见人], anchor: "west")
  draw.content(P(260, 412), t[欣赏能力], anchor: "west")
  draw.content(P(215, 372), t[一起做事], anchor: "west")
  draw.content(P(370, 352), t[更多连接], anchor: "west")
  draw.content(P(290, 316), t[更多参与], anchor: "west")
  draw.content(P(245, 286), t[更快乐], anchor: "west")
  draw.content(P(245, 250), t[冷静], anchor: "west")
  draw.content(P(240, 212), t[更加自信], anchor: "west")
  draw.content(P(340, 172), t[更多掌控], anchor: "west")
  draw.content(P(405, 132), t[更好的关系], anchor: "west")

  // 底部粗体总结
  draw.content(P(470, 448), text(font: ("Calibri", "Arial"), size: 15pt, weight: "bold", fill: c-ink)[拥抱], anchor: "west")
  draw.content(P(470, 488), text(font: ("Calibri", "Arial"), size: 15pt, weight: "bold", fill: c-ink)[现在], anchor: "west")

  // ================= 右侧：绝望模型 =================
  draw.content(P(850, 78), t(bold: true, size: 12pt)[“绝望”模型], anchor: "west")
  draw.content(P(850, 132), t(italic: true, size: 10pt)[一个自我实现的预言], anchor: "west")

  // S 形下降曲线：自右上向左弯，再转向右下，最后箭头指向左下
  let despair-pts = (
    (1148, 162), (1030, 172), (965, 205), (965, 255), (1010, 300),
    (1100, 345), (1175, 385), (1170, 440), (1110, 490), (1045, 525),
  )
  s-arrow(despair-pts, ((985, 570), (1048, 532), (1070, 560)))

  // 沿曲线标签
  draw.content(P(1200, 165), t[看到负面的], anchor: "west")
  draw.content(P(1130, 195), t[担心未来], anchor: "west")
  draw.content(P(1080, 220), t[悲伤], anchor: "west")
  draw.content(P(1020, 255), t[不活动], anchor: "west")
  draw.content(P(1020, 290), t[遗弃], anchor: "west")
  draw.content(P(1130, 325), t[焦虑], anchor: "west")
  draw.content(P(1180, 355), t[医疗化], anchor: "west")
  draw.content(P(1250, 400), t[冷漠], anchor: "west")
  draw.content(P(1230, 435), t[攻击性], anchor: "west")
  draw.content(P(1200, 470), t[孤独], anchor: "west")
  draw.content(P(1185, 505), t[搅动], anchor: "west")

  // 右侧大标题
  draw.content(P(1320, 290), text(font: ("Calibri", "Arial"), size: 17pt, weight: "bold", fill: c-ink)[害怕], anchor: "west")
  draw.content(P(1320, 335), text(font: ("Calibri", "Arial"), size: 17pt, weight: "bold", fill: c-ink)[未来], anchor: "west")
})
