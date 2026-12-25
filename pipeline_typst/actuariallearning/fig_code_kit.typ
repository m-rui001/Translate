// 精算学习：代码 / 控制台截图转录公共工具（CeTZ 0.5.3）
// 原图均为等宽字体的 R 代码或 R 控制台输出截图：左侧为行号列，
// 代码列左侧对齐，画面上下各有一条黑色横线。
// 本工具按原图像素坐标（左上原点、y 向下）等比重排为矢量文本：
//   页面宽固定 16.7cm（= 书心宽度），高按原图宽高比换算；
//   字号随原图宽度缩放，使缩放回原图宽度后字形与原图一致。
#import "@preview/cetz:0.5.3": canvas, draw

// 页面宽（cm）与等宽字体
#let WCM = 16.7
#let MONO = "Courier New"

// 原图 1456px 宽时：字号 8.6pt（每字符约 16px），行距 33.2px。
// 行号右缘距代码列起点 46px，首行文字垂直中心 y0=28.3px。
#let BASE_W = 1456
#let FS = 9.31
#let PITCH = 33.2
#let Y0 = 29.8  // 首行文字垂直中心相对顶部横线 y 的偏移（px）
#let NUM_GAP = 46

// 将 (行号, 代码) 行数组转录为矢量代码块。
//   w, h       原图像素尺寸（决定页面宽高比）
//   code-left  代码列左起点像素 x（行号列右缘 = code-left - num-gap）
//   top-rule   顶部横线 (y, x0, x1)（原图像素）
//   bot-rule   底部横线 (y, x0, x1)（原图像素）
//   rows       行内容字符串数组（空字符串表示空行，不绘制内容）
//   num-gap    行号列右缘到代码列的距离（px），默认 46
//   pitch/y0   行距与首行垂直中心（px）
#let codefig(
  w, h, code-left, top-rule, bot-rule, rows,
  num-gap: NUM_GAP, pitch: PITCH, y0: Y0,
) = {
  let hcm = WCM * h / w
  let u = WCM / w
  let p(x, y) = (x * u, (h - y) * u)
  let num-right = code-left - num-gap
  let fs = FS * (BASE_W / w) * 1pt
  set page(width: WCM * 1cm, height: hcm * 1cm, margin: 0pt)
  set text(font: MONO, size: fs, lang: "en", hyphenate: false)
  // Typst 默认把 raw 缩到 0.8em；这里恢复为与正文同字号，确保字符宽度一致
  show raw: set text(size: fs)
  canvas({
    // 白色满幅底板，固定包围盒
    draw.rect((0, 0), (WCM, hcm), fill: white, stroke: none)
    // 上下横线（原图 2px 粗，≈0.65pt）
    let rule-stroke = 0.65pt + black
    for r in (top-rule, bot-rule) {
      let (ry, rx0, rx1) = r
      if ry != none {
        draw.line(p(rx0, ry), p(rx1, ry), stroke: rule-stroke)
      }
    }
    // 逐行输出行号与代码，保持原图行序
    for (i, line) in rows.enumerate() {
      let y = y0 + top-rule.at(0) + i * pitch
      draw.content(p(num-right, y), anchor: "east", text(fill: black, str(i + 1)))
      if line != "" {
        draw.content(p(code-left, y), anchor: "west", box(raw(line)))
      }
    }
  })
}
