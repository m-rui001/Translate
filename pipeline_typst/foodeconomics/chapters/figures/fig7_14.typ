// 图 7.14 食品价格通胀：美国与全球平均（1998–2023）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 1022
#let H = 470
#let wcm = 15.5
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let soft = rgb("#7d7d7d")
#let dk = rgb("#1f4a78")
#let Y(v) = 253 - v * 27.8

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  for (v, t) in ((8, "8%"), (6, "6%"), (4, "4%"), (2, "2%"), (0, "0%"), (-2, "-2%"), (-4, "-4%"), (-6, "-6%")) {
    ln((55, Y(v)), (965, Y(v)), col: gridc, t: 1.1pt)
    txt(48, Y(v), t, size: fs(17), fill: soft, anchor: "east")
  }
  // 全球平均（灰点线）
  let wv = (1.0,0.5,-0.5,-1.0,-0.5,0.2,0.5,0.8,1.0,0.3,0.5,-0.3,0.2,0.9,1.2,0.8,0.6,0.8,1.0,1.1,1.2,2.5,4.0,5.0,4.5,3.8,2.0,0.5,0.0,-0.5,0.2,0.8,0.5,0.8,1.0,0.5,0.2,0.6,1.2,0.8,0.5,0.8,1.0,1.2,2.0,3.0,2.5,1.8,0.8,0.2,0.8,1.5,2.2,3.0,3.8,4.5,5.0,4.2,3.5,2.8)
  pl(wv.enumerate().map(p => (60 + p.at(0) * (960 - 60) / 59, Y(p.at(1)))), stroke: (paint: soft, thickness: 2.2pt), dash: (2pt, 4pt))
  // 美国（蓝色实线）
  let uv = (0.3,0.6,0.4,0.5,-0.5,-1.2,-1.0,-0.8,-0.3,0.2,0.8,1.5,0.1,1.6,-0.1,-0.9,-2.0,-1.0,-2.2,-0.5,-1.0,-0.8,-0.3,-0.5,-1.2,-0.4,0.2,1.0,2.2,2.8,1.5,3.0,1.0,-0.2,0.3,0.1,-0.8,0.5,1.2,2.0,2.5,1.0,0.2,-0.8,-0.9,-0.3,0.6,2.0,1.2,1.5,1.2,-0.8,-0.5,-0.2,0.5,1.5,0.0,0.5,0.2)
  // 注：按季度走势的粗略示意
  pl(uv.enumerate().map(p => (60 + p.at(0) * (960 - 60) / 59, Y(p.at(1)))), stroke: (paint: dk, thickness: 2.0pt))
  // 事件标注
  txt(320, 56, [近期食品价格飙升：], size: fs(19), fill: soft)
  txt(440, 91, [2008-09], size: fs(17), fill: ink, anchor: "north-west")
  txt(495, 160, [2011-12], size: fs(16), fill: ink)
  txt(610, 140, [2015-16], size: fs(16), fill: ink)
  txt(795, 86, [2020—21 年 \ （新冠疫情暴发）], size: fs(16), anchor: "north-west")
  txt(880, 86, [2022—23 年 \ （疫情后复苏）], size: fs(16), anchor: "north-west")
  txt(92, 204, [美国], size: fs(20), fill: dk, weight: "bold", anchor: "north-west")
  txt(92, 290, [全球平均 \ （最多 138 个国家）], size: fs(20), fill: soft, weight: "bold", anchor: "north-west")
  // x 轴年份（每两年）
  for (i, yr) in ((0, "1998"), (4, "1999"), (8, "2000"), (12, "2001"), (16, "2002"), (20, "2003"), (24, "2004"), (28, "2005"), (32, "2006"), (36, "2007"), (40, "2008"), (44, "2009"), (48, "2010"), (52, "2011"), (56, "2012"), (60, "2013"), (64, "2014"), (68, "2015"), (72, "2016"), (76, "2017"), (80, "2018"), (84, "2019"), (88, "2020"), (92, "2021"), (96, "2022"), (100, "2023")) {
    txt(60 + i * 9, 440, yr + "-01", size: fs(13), angle: -55deg, anchor: "north-east")
  }
})
