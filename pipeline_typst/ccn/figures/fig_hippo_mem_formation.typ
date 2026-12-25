// 记忆形成回路：后皮层/IT → 海马旁/鼻周/内嗅 → 齿状回/CA3/CA1/下托，箭头编码/提取/关键学习
#set page(width: 15cm, height: 7.74cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 6.5pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 973
#let H = 502
#let K = kit(W, H, wcm: 15.0)
#let (P, txt, rect, ln, arr, curve) = (K.P, K.txt, K.rect, K.ln, K.arr, K.curve)
#let blue = rgb("#1e3fbf")
#let red = rgb("#d32f2f")
#let mag = rgb("#e91e8c")
#let blk(x, y, w, h, fill, l1, l2: none) = {
  rect(x, y, x + w, y + h, fill: fill, stroke: st(ink, 0.9pt))
  txt(x + w / 2, y + h / 2 - 7, l1, size: 6.5pt)
  if l2 != none { txt(x + w / 2, y + h / 2 + 7, l2, size: 6.5pt) }
}
#context canvas({
  draw.rect(P(0,0), P(W,H), fill: white, stroke: none)
  // 区域标题
  txt(260, 32, [内侧颞叶（MTL）], size: 8pt)
  txt(260, 44, [皮层——联络区], size: 6pt)
  txt(620, 32, [海马], size: 8pt)
  txt(620, 44, [结构], size: 8pt)
  // 左列皮层框
  blk(20, 80, 120, 56, rgb("#f7e3a1"), "顶叶皮层", l2: "（背侧通路）")
  blk(20, 176, 120, 56, rgb("#f7e3a1"), "IT 皮层", l2: "（腹侧通路）")
  txt(80, 250, [后部皮层], size: 6pt)
  // MTL 区域
  blk(190, 96, 96, 48, rgb("#f9d9a0"), "海马旁", l2: "皮层")
  blk(190, 182, 96, 48, rgb("#f9d9a0"), "嗅周", l2: "皮层")
  blk(322, 120, 96, 84, rgb("#f4b8c8"), "内嗅", l2: "皮层")
  // 海马结构
  blk(480, 60, 100, 50, rgb("#f7e3a1"), "齿状回", l2: "齿状回")
  blk(620, 120, 90, 48, rgb("#f9d9a0"), "CA3")
  blk(620, 216, 90, 48, rgb("#f9d9a0"), "CA1")
  blk(470, 200, 100, 58, rgb("#f9d9a0"), "下托")
  txt(700, 70, [（极端模式], size: 5.5pt)
  txt(700, 82, [分离）], size: 5.5pt)
  txt(745, 190, [（模式], size: 5.5pt)
  txt(745, 202, [补全）], size: 5.5pt)
  txt(710, 280, [（稳定稀疏], size: 5.5pt)
  txt(710, 292, [可逆）], size: 5.5pt)
  // 底部 Subcortical Areas
  blk(330, 330, 100, 40, rgb("#f7e3a1"), "皮层下", l2: "区域")
  txt(565, 390, [（稳定稀疏], size: 5.5pt)
  txt(565, 402, [可逆）], size: 5.5pt)
  // 编码/提取箭头（蓝/红）
  arr((140, 104), (190, 112), col: blue, t: 1.2pt, scale: 0.4)
  arr((140, 200), (190, 200), col: blue, t: 1.2pt, scale: 0.4)
  arr((190, 124), (140, 116), col: red, t: 1.2pt, scale: 0.4)
  arr((190, 208), (140, 208), col: red, t: 1.2pt, scale: 0.4)
  arr((286, 120), (322, 140), col: blue, t: 1.2pt, scale: 0.4)
  arr((286, 206), (322, 180), col: blue, t: 1.2pt, scale: 0.4)
  arr((322, 152), (286, 130), col: red, t: 1.2pt, scale: 0.4)
  arr((322, 190), (286, 214), col: red, t: 1.2pt, scale: 0.4)
  // 内嗅 ↔ 齿状回/CA3/CA1/下托
  arr((418, 140), (480, 96), col: blue, t: 1.2pt, scale: 0.4)
  arr((480, 110), (418, 152), col: red, t: 1.2pt, scale: 0.4)
  arr((418, 166), (620, 146), col: blue, t: 1.2pt, scale: 0.4)
  arr((620, 160), (418, 176), col: red, t: 1.2pt, scale: 0.4)
  arr((530, 110), (620, 130), col: blue, t: 1.2pt, scale: 0.4)
  arr((620, 140), (530, 122), col: red, t: 1.2pt, scale: 0.4)
  arr((665, 168), (665, 216), col: blue, t: 1.2pt, scale: 0.4)
  arr((680, 216), (680, 168), col: red, t: 1.2pt, scale: 0.4)
  arr((620, 240), (570, 224), col: blue, t: 1.2pt, scale: 0.4)
  arr((570, 240), (620, 252), col: red, t: 1.2pt, scale: 0.4)
  arr((470, 235), (418, 200), col: blue, t: 1.2pt, scale: 0.4)
  arr((418, 210), (470, 248), col: red, t: 1.2pt, scale: 0.4)
  arr((418, 204), (330, 196), col: blue, t: 1.2pt, scale: 0.4)
  arr((330, 212), (418, 214), col: red, t: 1.2pt, scale: 0.4)
  // 关键学习（品红双向）
  arr((570, 172), (620, 190), col: mag, t: 1.4pt, scale: 0.4, both: true)
  arr((620, 210), (570, 196), col: mag, t: 1.4pt, scale: 0.4, both: true)
  // Subcortical 双向箭头
  arr((380, 290), (380, 330), col: blue, t: 1.2pt, scale: 0.4)
  arr((400, 330), (400, 290), col: red, t: 1.2pt, scale: 0.4)
  // 图例
  arr((30, 400), (70, 400), col: blue, t: 1.2pt, scale: 0.4)
  txt(80, 400, [记忆编码], size: 6.5pt)
  arr((30, 422), (70, 422), col: red, t: 1.2pt, scale: 0.4)
  txt(80, 422, [记忆提取], size: 6.5pt)
  arr((30, 444), (70, 444), col: mag, t: 1.4pt, scale: 0.4, both: true)
  txt(80, 444, [关键学习], size: 6.5pt)
})
