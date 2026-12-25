// 图 2.7 —— 旋转文字示意（“硬件旋转比软件旋转更易用”）
// 原图：figures/2.7.png（414×656）
// 用一块竖置标牌承载旋转 90° 的文字，收紧空白、字号与原图比例一致。
#import "hug13_kit.typ": *

#fig(250, 500, wcm: 4.6, (u, P) => {
  rect(u, 55, 22, 195, 478, fill: rgb("#f7f5ef"), color: rgb("#b8b1a3"), w: 1.4pt, radius: 10pt)
  // 上下固定螺钉
  rect(u, 120, 39, 130, 49, fill: rgb("#b8b1a3"), color: rgb("#8f887b"), w: 0.8pt, radius: 2pt)
  rect(u, 120, 451, 130, 461, fill: rgb("#b8b1a3"), color: rgb("#8f887b"), w: 0.8pt, radius: 2pt)
  txt(u, 125, 250, [硬件旋转比软件旋转更易用], size: 16pt, rot: -90deg)
})
