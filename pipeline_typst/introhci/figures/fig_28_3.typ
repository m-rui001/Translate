// ============================================================
// 图 28.3 —— (a) WYSIWYG 编辑器：加粗按钮与所见即所得的文本；
//             (b) 非 WYSIWYG 编辑器：直接显示 <b>…</b> 标记
// 原图：figures/fig_28_3.png（1435×644 px）；坐标系沿用原图像素（y 向下）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1435
#let H = 644
#let wcm = 16
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#1c1c1c")

#set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 10pt)

// 窗口标题栏右上角的两个按钮（最小化 / 关闭）
#let winbtn(x0, y0, s) = {
  draw.rect(P(x0, y0), P(x0 + 40, y0 + 38), fill: rgb("#d0d0d0"), stroke: none)
  draw.content(P(x0 + 20, y0 + 19), anchor: "center", text(size: 11pt, weight: "bold")[#s])
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(10, 24), anchor: "west", text(size: 15pt)[(a)])
  draw.content(P(760, 24), anchor: "west", text(size: 15pt)[(b)])

  // ================= (a) WYSIWYG 编辑器 =================
  draw.rect(P(54, 40), P(700, 655), fill: rgb("#e8e8e8"), stroke: (paint: ink, thickness: 1.6pt))
  draw.content(P(380, 84), anchor: "center", text(size: 11pt, weight: "bold")[Word processing app])
  winbtn(602, 62, [-])
  winbtn(654, 62, [x])
  // 工具按钮：B / U / I / A（带红色下划线）
  let tool(x0, body, underline: none, color: ink) = {
    draw.rect(P(x0, 128), P(x0 + 84, 212), fill: rgb("#d0d0d0"), stroke: none)
    draw.content(P(x0 + 42, 165), anchor: "center", text(size: 21pt, weight: "bold", fill: color, body))
    if underline != none {
      draw.line(P(x0 + 16, underline), P(x0 + 68, underline), stroke: (paint: color, thickness: 4.5pt))
    }
  }
  tool(84, [B])
  tool(198, [U], underline: 190)
  tool(310, text(style: "italic")[I])
  tool(425, [A], underline: 200, color: rgb("#e02020"))

  // 文本编辑区
  draw.rect(P(80, 242), P(678, 630), fill: white, stroke: (paint: ink, thickness: 1.6pt))
  draw.content(P(115, 297), anchor: "west",
    text(size: 11pt)[This is a #strong[WYSIWYG] editor.|])

  // ================= (b) 非 WYSIWYG 编辑器 =================
  draw.rect(P(778, 180), P(1425, 640), fill: rgb("#e8e8e8"), stroke: (paint: ink, thickness: 1.6pt))
  draw.content(P(1100, 218), anchor: "center", text(size: 11pt, weight: "bold")[Word processing app])
  winbtn(1322, 196, [-])
  winbtn(1374, 196, [x])
  draw.rect(P(802, 244), P(1410, 610), fill: white, stroke: (paint: ink, thickness: 1.6pt))
  draw.content(P(842, 300), anchor: "west",
    text(size: 11pt)[This is not a \<b>WYSIWYG\</b> editor.|])
}, length: 1cm)
