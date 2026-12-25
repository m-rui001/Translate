// =====================================================================
// 图 9.5  带共享栈指针的工作描述符池
// 原图：pipeline_typst/parallelprogramming/figures/workpool.png（844×604 px）
// 左侧：共享栈（work 1 .. work n）；右侧：三个进程通过共享栈指针领取任务。
// =====================================================================
#import "../figkit.typ": *

#let W = 10
#let u = W / 844
#let H = 604 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "en")

// 进程图标：彩色底 + 蓝色六边形 + 芯片符号
#let proc-icon(x0, y0, bg) = {
  rc(P(x0, y0), P(x0 + 160, y0 + 160), fill: bg, stroke: 1.4pt + rgb("#555555"))
  // 六边形（蓝）
  let c = (x0 + 80, y0 + 80)
  let pts = ()
  for i in range(6) {
    let ang = (60 * i + 30) * 1deg
    pts.push(P(c.at(0) + 66 * calc.cos(ang), c.at(1) + 66 * calc.sin(ang)))
  }
  poly(pts, fill: rgb("#2f7ff0"), area: rgb("#3d8bfd"), thick: 0.8pt, close: true)
  // 白色芯片
  rc(P(x0 + 58, y0 + 58), P(x0 + 102, y0 + 102), fill: white, stroke: 1.4pt + rgb("#3d8bfd"))
  rc(P(x0 + 72, y0 + 72), P(x0 + 88, y0 + 88), fill: rgb("#3d8bfd"), stroke: none)
  // 芯片引脚
  for i in range(4) {
    let d = 10 + i * 11
    ln(P(x0 + d, y0 + 54), P(x0 + d, y0 + 58), thick: 1.2pt, fill: rgb("#3d8bfd"))
    ln(P(x0 + d, y0 + 102), P(x0 + d, y0 + 106), thick: 1.2pt, fill: rgb("#3d8bfd"))
    ln(P(x0 + 54, y0 + d), P(x0 + 58, y0 + d), thick: 1.2pt, fill: rgb("#3d8bfd"))
    ln(P(x0 + 102, y0 + d), P(x0 + 106, y0 + d), thick: 1.2pt, fill: rgb("#3d8bfd"))
  }
}

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(844, 604), fill: white, stroke: none)

  // 共享栈
  rc(P(28, 10), P(220, 590), fill: rgb("#c8f0ee"), stroke: 1.6pt + rgb("#3d6b6b"))
  // 顶部 work n（斜纹）
  rc(P(28, 10), P(220, 105), fill: rgb("#e9e9e9"), stroke: 1.4pt + rgb("#3d6b6b"))
  let c = 40
  while c < 220 {
    ln(P(c, 12), P(c - 90, 103), thick: 0.8pt, fill: rgb("#9bb7c4"))
    c += 10
  }
  tx(P(115, 58), "工作 n", size: 12pt)
  ln(P(28, 105), P(220, 105), thick: 1.4pt, fill: rgb("#3d6b6b"))
  // 底部 work 1
  ln(P(28, 470), P(220, 470), thick: 1.4pt, fill: rgb("#3d6b6b"))
  tx(P(115, 530), "工作 1", size: 12pt)

  // 右侧三个进程
  proc-icon(528, 25, rgb("#f08a8a"))
  proc-icon(528, 215, rgb("#62c98a"))
  proc-icon(528, 400, rgb("#f08a8a"))
  for y in (105, 295, 480) {
    tx(P(740, y), "进程", size: 11pt)
  }

  // stack pointer 文字与指向栈的箭头
  tx(P(370, 115), "栈指针", size: 11pt)
  ln(P(480, 155), P(255, 155), thick: 1.4pt, fill: rgb("#5b7fa6"), arrow: true, scale: 0.7)
  // 从进程引出的折线箭头（指向栈指针下方）
  poly((P(510, 300), P(390, 300), P(390, 190)), thick: 1.4pt, fill: rgb("#5b7fa6"), arrow: true)
})
