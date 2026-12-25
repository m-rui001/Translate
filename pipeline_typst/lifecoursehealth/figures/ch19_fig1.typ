// ============================================================
//  图 19.1（原 ch19_fig1.png） 本章概念模型：社会经济劣势→
//  生命历程暴露→神经通路/生理通路→嵌入（时间）与累积（持续）→
//  发病率与死亡率。
//  原图 1305×289；坐标系沿用原图像素坐标（y 向下）。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_figkit.typ": *

#let W = 1305
#let H = 289
#let wcm = 16
#let u = wcm / W
#let K = make-kit(u)
#let (rect, circle, ellipse, ln, arr, pl, curve, bez, txt, mtext, tick, tagbox) = K

#figpage(W, H, wcm, context canvas({
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)

  let ink = rgb("#333333")
  let bs = st(ink, 1.6pt)

  // ---------- 左侧：社会经济劣势 ----------
  rect(10, 82, 195, 248, fill: white, stroke: bs)
  mtext(102, 142, ([社会经济], [劣势]), dy: 34, size: 10.6pt)

  // ---------- 生命历程暴露（上下循环箭头）----------
  curve(((345, 100), (310, 72), (250, 76), (222, 100)), stroke: st(ink, 1.4pt))
  pl(((215, 112), (210, 86), (238, 90)), fill: ink, stroke: none, close: true)
  curve(((240, 205), (290, 228), (340, 215), (360, 188)), stroke: st(ink, 1.4pt))
  pl(((368, 176), (372, 204), (344, 198)), fill: ink, stroke: none, close: true)
  mtext(305, 140, ([生命历程], [暴露]), dy: 32, size: 10.0pt)

  // ---------- 中央：神经通路与生理通路 ----------
  rect(397, 8, 1108, 95, fill: white, stroke: bs)
  rect(397, 95, 1108, 258, fill: white, stroke: bs)
  txt(490, 38, [神经通路], size: 9.8pt)
  mtext(690, 30, ([杏仁核], [海马], [前额叶皮层]), dy: 22, size: 9.4pt, anchor: "west")
  txt(505, 150, [生理通路], size: 9.8pt)
  mtext(610, 112, ([下丘脑—垂体—肾上腺轴], [交感神经系统], [代谢过程], [炎症与免疫反应], [异态负载]), dy: 26, size: 9.2pt, anchor: "west")

  // ---------- 嵌入/累积（上下循环箭头）----------
  curve(((1220, 105), (1180, 72), (1120, 78), (1095, 108)), stroke: st(ink, 1.4pt))
  pl(((1088, 120), (1084, 92), (1112, 97)), fill: ink, stroke: none, close: true)
  curve(((1095, 195), (1130, 226), (1190, 222), (1225, 195)), stroke: st(ink, 1.4pt))
  pl(((1234, 184), (1238, 212), (1210, 206)), fill: ink, stroke: none, close: true)
  txt(1170, 130, [嵌入（时间）], size: 9.4pt)
  txt(1170, 158, [累积], size: 9.4pt)
  txt(1170, 184, [（持续时间）], size: 9.4pt)

  // ---------- 右侧：发病率/死亡率 ----------
  rect(1140, 97, 1295, 240, fill: white, stroke: bs)
  mtext(1217, 150, ([发病率/], [死亡率]), dy: 34, size: 10.2pt)
}, length: 1cm))
