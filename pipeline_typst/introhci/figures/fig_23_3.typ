// ============================================================
// 图 23.3 —— macOS Keynote 窗口：展开 File 菜单并选中 Export To 子菜单
// 原图：figures/fig_23_3.png（1526×864 px）；坐标系沿用原图像素（y 向下）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1526
#let H = 864
#let wcm = 16
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#1c1c1c")

#set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
#set text(font: ("Arial", "Segoe UI Symbol", "Noto Sans SC"), lang: "en", size: 10pt)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 顶部菜单栏 ============
  draw.rect(P(4, 8), P(1522, 48), fill: rgb("#dbe7f5"), stroke: none)
  // 苹果标志（简化）
  draw.circle(P(38, 28), radius: 10 * u, fill: rgb("#222222"))
  draw.line(P(38, 18), P(42, 14), stroke: (paint: rgb("#222222"), thickness: 2pt))
  // 菜单项
  draw.content(P(96, 30), anchor: "west", text(size: 10pt, weight: "bold")[Keynote])
  let menus = (("File", 246, 298), ("Edit", 315), ("Insert", 392), ("Slide", 480),
    ("Format", 555), ("Arrange", 665), ("View", 770), ("Play", 845),
    ("Share", 915), ("Window", 1010), ("Help", 1128))
  for (i, m) in menus.enumerate() {
    let name = m.at(0)
    if i == 0 {
      draw.rect(P(238, 10), P(300, 46), fill: rgb("#4a7fc0"), stroke: none)
      draw.content(P(269, 30), anchor: "center", text(size: 9.4pt, fill: white)[#name])
    } else {
      draw.content(P(m.at(1), 30), anchor: "west", text(size: 9.4pt)[#name])
    }
  }

  // ============ 窗口工具栏 ============
  draw.rect(P(8, 48), P(1518, 182), fill: rgb("#e4e4e4"), stroke: none)
  draw.rect(P(8, 48), P(1518, 110), fill: rgb("#dcdcdc"), stroke: none)
  draw.line(P(8, 182), P(1518, 182), stroke: (paint: rgb("#b0b0b0"), thickness: 1pt))
  // 交通灯
  draw.circle(P(30, 72), radius: 10 * u, fill: rgb("#e85a4a"))
  draw.circle(P(62, 72), radius: 10 * u, fill: rgb("#f0b23a"))
  draw.circle(P(94, 72), radius: 10 * u, fill: rgb("#4ac04a"))
  // View / Zoom 按钮
  draw.rect(P(38, 104), P(108, 142), radius: 5 * u, fill: white,
    stroke: (paint: rgb("#c0c0c0"), thickness: 1pt))
  draw.rect(P(48, 112), P(76, 134), fill: none, stroke: (paint: rgb("#666666"), thickness: 1.2pt))
  draw.line(P(56, 123), P(68, 123), stroke: (paint: rgb("#666666"), thickness: 1.2pt))
  draw.line(P(90, 118), P(96, 124), P(102, 118), stroke: (paint: rgb("#666666"), thickness: 1.4pt))
  draw.content(P(73, 160), anchor: "center", text(size: 8.4pt)[View])

  draw.rect(P(130, 104), P(220, 142), radius: 5 * u, fill: white,
    stroke: (paint: rgb("#c0c0c0"), thickness: 1pt))
  draw.content(P(166, 123), anchor: "center", text(size: 9pt)[86%])
  draw.line(P(196, 118), P(202, 124), P(208, 118), stroke: (paint: rgb("#666666"), thickness: 1.4pt))
  draw.content(P(175, 160), anchor: "center", text(size: 8.4pt)[Zoom])

  // Play 按钮
  draw.rect(P(936, 104), P(1014, 144), radius: 5 * u, fill: white,
    stroke: (paint: rgb("#c0c0c0"), thickness: 1pt))
  draw.line(P(962, 113), P(962, 135), P(984, 124),
    fill: rgb("#666666"), stroke: none, close: true)
  draw.content(P(975, 160), anchor: "center", text(size: 8.4pt)[Play])

  // ============ 左侧幻灯片缩略图栏 ============
  draw.rect(P(8, 196), P(238, 858), fill: rgb("#ebebeb"), stroke: none)
  draw.line(P(238, 182), P(238, 858), stroke: (paint: rgb("#b0b0b0"), thickness: 1pt))
  // 缩略图 1：蓝底白卡片
  draw.rect(P(40, 188), P(236, 302), fill: rgb("#5b87c6"), stroke: none)
  draw.rect(P(58, 198), P(222, 292), fill: white, stroke: none)
  draw.content(P(30, 268), anchor: "center", text(size: 9pt, fill: white)[1])
  // 右侧主画布（白色幻灯片）
  draw.rect(P(240, 196), P(1518, 858), fill: white, stroke: none)
  draw.line(P(240, 196), P(1518, 196), stroke: (paint: rgb("#c0c0c0"), thickness: 1pt))
  draw.rect(P(8, 5), P(1518, 858), fill: none, stroke: (paint: rgb("#555555"), thickness: 1.5pt))
  draw.line(P(8, 858), P(1518, 858), stroke: (paint: rgb("#555555"), thickness: 1.5pt))

  // ============ File 下拉菜单 ============
  draw.rect(P(240, 122), P(574, 766), fill: rgb("#888888"), stroke: none) // 阴影
  draw.rect(P(236, 48), P(570, 760), fill: rgb("#f8f8f8"), stroke: (paint: rgb("#b8b8b8"), thickness: 1pt))
  // 菜单项：(文字, 快捷键, 右侧箭头)
  let items = (
    ("New...", "⌘N", false),
    ("Open...", "⌘O", false),
    ("Open Recent", "", true),
    ("sep", "", false),
    ("Close", "⌘W", false),
    ("Save...", "⌘S", false),
    ("Duplicate", "⇧⌘S", false),
    ("Rename...", "", false),
    ("Move To...", "", false),
    ("Revert To", "", true),
    ("Export To", "", true),
    ("sep", "", false),
    ("Reduce File Size...", "", false),
    ("Advanced", "", true),
    ("sep", "", false),
    ("Set Password...", "", false),
    ("sep", "", false),
    ("Change Theme...", "", false),
    ("Save Theme...", "", false),
    ("sep", "", false),
    ("Print...", "⌘P", false),
  )
  let yy = 74
  for (name, sc, arrow) in items {
    if name == "sep" {
      draw.line(P(246, yy - 2), P(560, yy - 2), stroke: (paint: rgb("#d0d0d0"), thickness: 1pt))
      yy += 20
    } else {
      if name == "Export To" {
        draw.rect(P(236, yy - 20), P(566, yy + 20), fill: rgb("#5b87c6"), stroke: none)
        draw.content(P(270, yy), anchor: "west", text(size: 9.2pt, fill: white)[#name])
        draw.line(P(540, yy), P(552, yy),
          stroke: (paint: white, thickness: 1.6pt), mark: (end: "stealth", size: 3pt))
      } else {
        draw.content(P(270, yy), anchor: "west", text(size: 9.2pt)[#name])
        if sc != "" {
          draw.content(P(542, yy), anchor: "east", text(size: 8.6pt)[#sc])
        }
        if arrow {
          draw.line(P(540, yy), P(552, yy),
            stroke: (paint: ink, thickness: 1.6pt), mark: (end: "stealth", size: 3pt))
        }
      }
      yy += 38
    }
  }

  // ============ Export To 子菜单 ============
  draw.rect(P(578, 400), P(834, 662), fill: rgb("#888888"), stroke: none) // 阴影
  draw.rect(P(572, 396), P(828, 656), fill: rgb("#f8f8f8"), stroke: (paint: rgb("#b8b8b8"), thickness: 1pt))
  for (i, name) in ("PDF...", "PowerPoint...", "Movie...", "Animated GIF...", "Images...", "HTML...", "Keynote '09...").enumerate() {
    draw.content(P(606, 422 + i * 38), anchor: "west", text(size: 9.2pt)[#name])
  }
}, length: 1cm)
