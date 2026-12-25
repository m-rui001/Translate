// ============================================================
// 练习题图（p458 第 1 题）—— 菜单项快捷方式“就地拖拽/复制”的 6 种状态 (a)–(f)
// 每行左侧为 Animals 菜单（Bat / Camel / Cat 及快捷键），右侧为快捷键栏或提示的
// 对应显示结果（(c) 只有左侧菜单）。鼠标指针为空心箭头，高亮/禁用状态逐一还原。
// 原图：figures/fig_ex_p458_1.png（915×1763 px）；坐标系沿用原图像素（y 向下）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 915
#let H = 1763
#let wcm = 13
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#1a1a1a")
#let muted = rgb("#9a9a9a")
#let tabc = rgb("#5b67a8")

#set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 12.5pt)

// 椭圆（采样折线）
#let ell(cx, cy, rx, ry, fill: none, stroke: none) = {
  let pts = range(0, 41).map(i => {
    let a = i / 40 * 2 * calc.pi
    P(cx + rx * calc.cos(a), cy + ry * calc.sin(a))
  })
  draw.line(..pts, fill: fill, stroke: stroke, close: true)
}
// 空心鼠标箭头（tip 位于 (cx,cy) 附近）
#let cursor(cx, cy) = {
  let pts = ((0, 0), (0, 30), (8, 23), (14, 36), (20, 33), (14, 21), (24, 20))
  draw.line(..pts.map(((x, y)) => P(cx + x, cy + y)),
    fill: white, stroke: (paint: ink, thickness: 1.0pt), close: true)
}
// 左侧菜单面板
#let menu(y0, rows, hl: none, hl-text: none, muted-items: false, cursor-pos: none) = {
  // 选项卡
  draw.rect(P(62, y0), P(238, y0 + 42), fill: tabc, stroke: none)
  draw.content(P(150, y0 + 21), anchor: "center", text(size: 14pt, fill: white)[Animals])
  // 菜单主体
  draw.rect(P(62, y0 + 42), P(400, y0 + 202), fill: white, stroke: (paint: rgb("#777777"), thickness: 1.0pt))
  // 高亮行
  if hl != none {
    draw.rect(P(75, y0 + hl - 17), P(385, y0 + hl + 17),
      fill: rgb("#f6e9a8"), stroke: (paint: rgb("#2b3a8a"), thickness: 1.2pt))
  }
  for (i, r) in rows.enumerate() {
    let yy = y0 + 62 + i * 49
    let c = if muted-items and r.at(0) != "Camel" { muted } else { ink }
    let name = if hl == (62 + i * 49) and hl-text != none { hl-text } else { r.at(0) }
    if hl-text != none and hl == (62 + i * 49) {
      draw.content(P(95, yy), anchor: "west", text(size: 12.5pt, fill: ink, hl-text))
    } else {
      draw.content(P(95, yy), anchor: "west", text(size: 12.5pt, fill: c, r.at(0)))
    }
    draw.content(P(375, yy), anchor: "east", text(size: 12.5pt, fill: c, r.at(1)))
  }
  if cursor-pos != none { cursor(cursor-pos.at(0), cursor-pos.at(1)) }
}
// 面板间的白色右向三角
#let gap-arrow(y0) = {
  draw.line(P(410, y0 + 125), P(440, y0 + 145), P(410, y0 + 165), fill: white, stroke: none, close: true)
}
// 右侧浅紫背景面板 + Animals 标题
#let rpanel(y0, tab: false) = {
  if tab {
    draw.rect(P(452, y0), P(628, y0 + 42), fill: tabc, stroke: none)
  }
  draw.content(P(486, y0 + 24), anchor: "west",
    text(size: 14pt, fill: if tab { white } else { ink })[Animals])
  draw.rect(P(452, y0 + 42), P(880, y0 + 202), fill: rgb("#e3e3f2"), stroke: none)
}

#context canvas({
  // 白色满幅底板（固定 bbox）
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let base = (("Bat", "Ctrl+Shift+N"), ("Camel", "Shift+R"), ("Cat", "Shift+D"))

  // ---------- (a) ----------
  let y0 = 0
  draw.content(P(18, y0 + 22), anchor: "west", text(size: 15pt, fill: ink)[(a)])
  menu(y0, base, hl: 62, cursor-pos: (178, y0 + 88))
  gap-arrow(y0)
  rpanel(y0)
  draw.rect(P(458, y0 + 78), P(878, y0 + 110), stroke: (paint: rgb("#b0b0cc"), thickness: 1.0pt))
  draw.content(P(476, y0 + 94), anchor: "west", text(size: 12.5pt, fill: muted)[Camel])
  draw.content(P(864, y0 + 94), anchor: "east", text(size: 12.5pt, fill: muted)[Shift+R])
  cursor(562, y0 + 122)

  // ---------- (b) ----------
  let y0 = 285
  draw.content(P(18, y0 + 22), anchor: "west", text(size: 15pt, fill: ink)[(b)])
  menu(y0, base, hl: 62, cursor-pos: (178, y0 + 78))
  gap-arrow(y0)
  rpanel(y0)
  draw.rect(P(634, y0 + 132), P(742, y0 + 168), fill: rgb("#f6e9a8"), stroke: (paint: rgb("#d8c870"), thickness: 0.8pt))
  draw.content(P(688, y0 + 150), anchor: "center", text(size: 12.5pt, fill: ink)[Shift+R])
  cursor(566, y0 + 155)

  // ---------- (c) ----------
  let y0 = 575
  draw.content(P(18, y0 + 22), anchor: "west", text(size: 15pt, fill: ink)[(c)])
  menu(y0, base, hl: 62, hl-text: [Shift+R], cursor-pos: (170, y0 + 80))

  // ---------- (d) ----------
  let y0 = 860
  draw.content(P(18, y0 + 22), anchor: "west", text(size: 15pt, fill: ink)[(d)])
  menu(y0, base, hl: 62, cursor-pos: (178, y0 + 88))
  gap-arrow(y0)
  rpanel(y0)
  // 小喇叭图标
  draw.line(P(478, y0 + 106), P(492, y0 + 106), P(510, y0 + 90), P(510, y0 + 138), P(492, y0 + 122), P(478, y0 + 122),
    fill: rgb("#c8c8c8"), stroke: (paint: rgb("#666666"), thickness: 1.0pt), close: true)
  ell(514, y0 + 114, 9, 22, stroke: (paint: rgb("#444444"), thickness: 2.4pt))
  draw.content(P(540, y0 + 112), anchor: "west", text(size: 13pt, fill: muted)[Camel:])
  draw.content(P(660, y0 + 102), anchor: "west", text(size: 20pt, fill: muted)[Shift R])
  cursor(568, y0 + 130)

  // ---------- (e) ----------
  let y0 = 1150
  draw.content(P(18, y0 + 22), anchor: "west", text(size: 15pt, fill: ink)[(e)])
  menu(y0, (("Bat", "Ctrl+O"), ("Camel", "Shift+R"), ("Cat", "Shift+W")), hl: 62, cursor-pos: (180, y0 + 80))
  // 菜单中 Camel 行上的绿色小滑块
  draw.rect(P(290, y0 + 52), P(342, y0 + 72), fill: rgb("#c6e8b8"), stroke: (paint: rgb("#3a7a3a"), thickness: 0.9pt))
  gap-arrow(y0)
  rpanel(y0)
  draw.rect(P(628, y0 + 132), P(778, y0 + 168), fill: rgb("#f6e9a8"), stroke: (paint: rgb("#d8c870"), thickness: 0.8pt))
  draw.rect(P(644, y0 + 140), P(696, y0 + 160), fill: rgb("#c6e8b8"), stroke: (paint: rgb("#3a7a3a"), thickness: 0.9pt))
  draw.content(P(752, y0 + 150), anchor: "east", text(size: 12.5pt, fill: ink)[Shift+R])

  // ---------- (f) ----------
  let y0 = 1440
  draw.content(P(18, y0 + 22), anchor: "west", text(size: 15pt, fill: ink)[(f)])
  // 左侧菜单：文字整体禁用（灰色），但选中行仍为黄底深字
  draw.rect(P(62, y0), P(238, y0 + 42), fill: tabc, stroke: none)
  draw.content(P(150, y0 + 21), anchor: "center", text(size: 14pt, fill: white)[Animals])
  draw.rect(P(62, y0 + 42), P(400, y0 + 202), fill: white, stroke: (paint: rgb("#777777"), thickness: 1.0pt))
  draw.rect(P(75, y0 + 45), P(385, y0 + 79), fill: rgb("#f6e9a8"), stroke: (paint: rgb("#2b3a8a"), thickness: 1.2pt))
  draw.content(P(95, y0 + 62), anchor: "west", text(size: 12.5pt, fill: muted)[Bat])
  draw.content(P(375, y0 + 62), anchor: "east", text(size: 12.5pt, fill: muted)[Ctrl+Shift+N])
  draw.content(P(95, y0 + 111), anchor: "west", text(size: 12.5pt, fill: muted)[Camel])
  draw.content(P(375, y0 + 111), anchor: "east", text(size: 12.5pt, fill: ink)[Shift+R])
  draw.content(P(95, y0 + 160), anchor: "west", text(size: 12.5pt, fill: muted)[Cat])
  draw.content(P(375, y0 + 160), anchor: "east", text(size: 12.5pt, fill: muted)[Shift+D])
  cursor(180, y0 + 88)
  gap-arrow(y0)
  // 右侧菜单（彩色正常显示，Shift+R 带绿色焦点框）
  rpanel(y0, tab: true)
  draw.rect(P(452, y0 + 42), P(880, y0 + 202), fill: white, stroke: (paint: rgb("#777777"), thickness: 1.0pt))
  draw.content(P(490, y0 + 62), anchor: "west", text(size: 12.5pt, fill: ink)[Bat])
  draw.content(P(868, y0 + 62), anchor: "east", text(size: 12.5pt, fill: ink)[Ctrl+Shift+N])
  draw.content(P(490, y0 + 111), anchor: "west", text(size: 12.5pt, fill: ink)[Camel])
  draw.content(P(868, y0 + 111), anchor: "east", text(size: 12.5pt, fill: ink)[Shift+R])
  draw.rect(P(766, y0 + 90), P(842, y0 + 128), fill: rgb("#e8f2e0"), stroke: (paint: rgb("#4a8a4a"), thickness: 1.6pt))
  draw.content(P(490, y0 + 160), anchor: "west", text(size: 12.5pt, fill: ink)[Cat])
  draw.content(P(868, y0 + 160), anchor: "east", text(size: 12.5pt, fill: ink)[Shift+D])
  cursor(568, y0 + 140)
}, length: 1cm)
