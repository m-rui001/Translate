// ============================================================
// 练习题图(p187 第 1 题)-- CONVERSE 会话管理界面的线框/文字布局
// 等宽字体界面:标题 CONVERSE;左栏(打开会话/回答/笔记)与右栏
// (审阅/处理、承诺/请求、会话记录)两条文字列。
// 原图:figures/fig_ex_p187_1.png(1118×498 px);坐标系沿用原图像素(y 向下)
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1118
#let H = 498
#let wcm = 15
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
// 等宽字体(模拟原图打字机风格)
#let mono = ("Courier New", "Liberation Mono", "Noto Sans Mono", "DejaVu Sans Mono")
#set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
#set text(font: mono, lang: "en", size: 10.5pt)

// 左对齐文字(称线)
#let L(x, y, body, size: 12pt, bold: true, spacing: 0.2pt, fill: ink) = {
  draw.content(P(x, y), anchor: "west",
    text(font: mono, size: size, fill: fill, weight: if bold { "bold" } else { "regular" },
      tracking: spacing, body))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 外框(带轻微圆角感)
  draw.rect(P(14, 22), P(1104, 476), radius: 5 * u,
    stroke: (paint: ink, thickness: 1.8pt))
  // 标题 CONVERSE(字母间距拉宽)
  draw.content(P(556, 42), anchor: "center",
    text(font: mono, size: 10.5pt, weight: "bold", tracking: 5pt)[CONVERSE])

  // ================= 左栏 =================
  L(34, 106, [OPEN CONVERSATION FOR ACTION], size: 8.8pt, spacing: 0.3pt)
  L(66, 142, [Request], size: 8.4pt)
  L(66, 172, [Offer], size: 8.4pt)
  L(34, 240, [OPEN CONVERSATION FOR POSSIBILITIES], size: 8.8pt, spacing: 0.2pt)
  L(66, 274, [Declare an opening], size: 8.4pt)
  L(34, 344, [ANSWER], size: 8.8pt)
  L(34, 410, [NOTES], size: 8.8pt)

  // ================= 右栏 =================
  L(646, 106, [REVIEW / HANDLE], size: 8.8pt)
  L(680, 142, [Read new mail], size: 8.4pt)
  L(680, 172, [Missing my response], size: 8.4pt)
  L(680, 202, [Missing other's response], size: 8.4pt)
  L(670, 256, [My promises/offers], size: 8.4pt)
  L(670, 288, [My requests], size: 8.4pt)
  L(670, 320, [Commitments due: 24-May-88], size: 8.4pt)
  L(670, 410, [Conversation records], size: 8.8pt)
}, length: 1cm)
