// 图 11.22 不同混合分量的重要性度量箱线图
// 手写 CeTZ 矢量图。
#import "/fig_kit.typ": *

#fig(1367, 2134, (u, p) => {
  let f = n => fpt(n, u)
  frame(p, 60, 110, 250, 400, lw: 0.6pt)
  txt(p, 155.0, 92, [重要性度量], size: f(13), weight: "bold", anchor: "center")
  for (xx, lab) in ((90, []), (135, []), (180, []), (225, []), (270, []), (315, []), (360, [])) {
    seg(p, (xx, 400), (xx, 405), lw: 0.45pt)
    txt(p, xx, 416, lab, size: f(8), anchor: "center")
  }
  for (yy, lab) in ((140, [1.0]), (200, [0.8]), (260, [0.6]), (320, [0.4]), (380, [0.2])) {
    seg(p, (55, yy), (60, yy), lw: 0.45pt)
    txt(p, 51, yy, lab, size: f(8), anchor: "east")
  }
  boxplot(p, 80, 20, 329, 297, 279, 261, 229, fill: rgb(220,60,50), outs: ())
  boxplot(p, 96, 20, 258, 226, 208, 190, 158, fill: rgb(230,80,50), outs: ())
  boxplot(p, 112, 20, 313, 281, 263, 245, 213, fill: rgb(240,140,50), outs: ())
  boxplot(p, 128, 20, 325, 293, 275, 257, 225, fill: rgb(240,200,60), outs: ())
  boxplot(p, 144, 20, 290, 258, 240, 222, 190, fill: rgb(180,200,70), outs: ())
  boxplot(p, 160, 20, 307, 275, 257, 239, 207, fill: rgb(120,190,80), outs: ())
  boxplot(p, 176, 20, 340, 308, 290, 272, 240, fill: rgb(70,160,110), outs: ())
  boxplot(p, 192, 20, 328, 296, 278, 260, 228, fill: rgb(60,170,170), outs: ())
  boxplot(p, 208, 20, 285, 253, 235, 217, 185, fill: rgb(80,140,180), outs: ())
  boxplot(p, 224, 20, 341, 309, 291, 273, 241, fill: rgb(170,80,170), outs: ())
  seg(p, (62, 227), (248, 255), lw: 0.7pt, color: rgb(246,147,0))
  frame(p, 300, 110, 850, 400, lw: 0.6pt)
  txt(p, 575.0, 92, [混合成分 1 的重要性度量], size: f(13), weight: "bold", anchor: "center")
  for (xx, lab) in ((330, []), (375, []), (420, []), (465, []), (510, []), (555, []), (600, [])) {
    seg(p, (xx, 400), (xx, 405), lw: 0.45pt)
    txt(p, xx, 416, lab, size: f(8), anchor: "center")
  }
  for (yy, lab) in ((140, [1.0]), (200, [0.8]), (260, [0.6]), (320, [0.4]), (380, [0.2])) {
    seg(p, (295, yy), (300, yy), lw: 0.45pt)
    txt(p, 291, yy, lab, size: f(8), anchor: "east")
  }
  boxplot(p, 320, 20, 292, 260, 242, 224, 192, fill: rgb(220,60,50), outs: ())
  boxplot(p, 372, 20, 258, 226, 208, 190, 158, fill: rgb(230,80,50), outs: ())
  boxplot(p, 424, 20, 339, 307, 289, 271, 239, fill: rgb(240,140,50), outs: ())
  boxplot(p, 476, 20, 294, 262, 244, 226, 194, fill: rgb(240,200,60), outs: ())
  boxplot(p, 528, 20, 324, 292, 274, 256, 224, fill: rgb(180,200,70), outs: ())
  boxplot(p, 580, 20, 370, 338, 320, 302, 270, fill: rgb(120,190,80), outs: ())
  boxplot(p, 632, 20, 333, 301, 283, 265, 233, fill: rgb(70,160,110), outs: ())
  boxplot(p, 684, 20, 289, 257, 239, 221, 189, fill: rgb(60,170,170), outs: ())
  boxplot(p, 736, 20, 273, 241, 223, 205, 173, fill: rgb(80,140,180), outs: ())
  boxplot(p, 788, 20, 313, 281, 263, 245, 213, fill: rgb(170,80,170), outs: ())
  seg(p, (302, 241), (848, 255), lw: 0.7pt, color: rgb(246,147,0))
  frame(p, 900, 110, 1330, 400, lw: 0.6pt)
  txt(p, 1115.0, 92, [混合成分 2 的重要性度量], size: f(13), weight: "bold", anchor: "center")
  for (xx, lab) in ((930, []), (975, []), (1020, []), (1065, []), (1110, []), (1155, []), (1200, [])) {
    seg(p, (xx, 400), (xx, 405), lw: 0.45pt)
    txt(p, xx, 416, lab, size: f(8), anchor: "center")
  }
  for (yy, lab) in ((140, [1.0]), (200, [0.8]), (260, [0.6]), (320, [0.4]), (380, [0.2])) {
    seg(p, (895, yy), (900, yy), lw: 0.45pt)
    txt(p, 891, yy, lab, size: f(8), anchor: "east")
  }
  boxplot(p, 920, 20, 330, 298, 280, 262, 230, fill: rgb(220,60,50), outs: ())
  boxplot(p, 960, 20, 302, 270, 252, 234, 202, fill: rgb(230,80,50), outs: ())
  boxplot(p, 1000, 20, 346, 314, 296, 278, 246, fill: rgb(240,140,50), outs: ())
  boxplot(p, 1040, 20, 358, 326, 308, 290, 258, fill: rgb(240,200,60), outs: ())
  boxplot(p, 1080, 20, 315, 283, 265, 247, 215, fill: rgb(180,200,70), outs: ())
  boxplot(p, 1120, 20, 272, 240, 222, 204, 172, fill: rgb(120,190,80), outs: ())
  boxplot(p, 1160, 20, 334, 302, 284, 266, 234, fill: rgb(70,160,110), outs: ())
  boxplot(p, 1200, 20, 285, 253, 235, 217, 185, fill: rgb(60,170,170), outs: ())
  boxplot(p, 1240, 20, 347, 315, 297, 279, 247, fill: rgb(80,140,180), outs: ())
  boxplot(p, 1280, 20, 312, 280, 262, 244, 212, fill: rgb(170,80,170), outs: ())
  seg(p, (902, 237), (1328, 255), lw: 0.7pt, color: rgb(246,147,0))
  frame(p, 300, 800, 850, 1080, lw: 0.6pt)
  txt(p, 575.0, 782, [混合成分 2 的重要性度量], size: f(13), weight: "bold", anchor: "center")
  for (xx, lab) in ((330, []), (375, []), (420, []), (465, []), (510, []), (555, []), (600, [])) {
    seg(p, (xx, 1080), (xx, 1085), lw: 0.45pt)
    txt(p, xx, 1096, lab, size: f(8), anchor: "center")
  }
  for (yy, lab) in ((830, [1.0]), (890, [0.8]), (950, [0.6]), (1010, [0.4]), (1070, [0.2])) {
    seg(p, (295, yy), (300, yy), lw: 0.45pt)
    txt(p, 291, yy, lab, size: f(8), anchor: "east")
  }
  boxplot(p, 320, 20, 1000, 968, 950, 932, 900, fill: rgb(220,60,50), outs: ())
  boxplot(p, 360, 20, 990, 958, 940, 922, 890, fill: rgb(230,80,50), outs: ())
  boxplot(p, 400, 20, 987, 955, 937, 919, 887, fill: rgb(240,140,50), outs: ())
  boxplot(p, 440, 20, 1039, 1007, 989, 971, 939, fill: rgb(240,200,60), outs: ())
  boxplot(p, 480, 20, 1016, 984, 966, 948, 916, fill: rgb(180,200,70), outs: ())
  boxplot(p, 520, 20, 970, 938, 920, 902, 870, fill: rgb(120,190,80), outs: ())
  boxplot(p, 560, 20, 951, 919, 901, 883, 851, fill: rgb(70,160,110), outs: ())
  boxplot(p, 600, 20, 962, 930, 912, 894, 862, fill: rgb(60,170,170), outs: ())
  boxplot(p, 640, 20, 1042, 1010, 992, 974, 942, fill: rgb(80,140,180), outs: ())
  boxplot(p, 680, 20, 982, 950, 932, 914, 882, fill: rgb(170,80,170), outs: ())
  boxplot(p, 720, 20, 1001, 969, 951, 933, 901, fill: rgb(220,60,50), outs: ())
  boxplot(p, 760, 20, 962, 930, 912, 894, 862, fill: rgb(230,80,50), outs: ())
  boxplot(p, 800, 20, 975, 943, 925, 907, 875, fill: rgb(240,140,50), outs: ())
  seg(p, (302, 913), (848, 940), lw: 0.7pt, color: rgb(246,147,0))
  frame(p, 900, 800, 1330, 1080, lw: 0.6pt)
  txt(p, 1115.0, 782, [混合成分 2 的重要性度量], size: f(13), weight: "bold", anchor: "center")
  for (xx, lab) in ((930, []), (975, []), (1020, []), (1065, []), (1110, []), (1155, []), (1200, [])) {
    seg(p, (xx, 1080), (xx, 1085), lw: 0.45pt)
    txt(p, xx, 1096, lab, size: f(8), anchor: "center")
  }
  for (yy, lab) in ((830, [1.0]), (890, [0.8]), (950, [0.6]), (1010, [0.4]), (1070, [0.2])) {
    seg(p, (895, yy), (900, yy), lw: 0.45pt)
    txt(p, 891, yy, lab, size: f(8), anchor: "east")
  }
  boxplot(p, 920, 20, 1006, 974, 956, 938, 906, fill: rgb(220,60,50), outs: ())
  boxplot(p, 951, 20, 1044, 1012, 994, 976, 944, fill: rgb(230,80,50), outs: ())
  boxplot(p, 982, 20, 957, 925, 907, 889, 857, fill: rgb(240,140,50), outs: ())
  boxplot(p, 1012, 20, 1023, 991, 973, 955, 923, fill: rgb(240,200,60), outs: ())
  boxplot(p, 1043, 20, 988, 956, 938, 920, 888, fill: rgb(180,200,70), outs: ())
  boxplot(p, 1074, 20, 991, 959, 941, 923, 891, fill: rgb(120,190,80), outs: ())
  boxplot(p, 1105, 20, 948, 916, 898, 880, 848, fill: rgb(70,160,110), outs: ())
  boxplot(p, 1135, 20, 1003, 971, 953, 935, 903, fill: rgb(60,170,170), outs: ())
  boxplot(p, 1166, 20, 958, 926, 908, 890, 858, fill: rgb(80,140,180), outs: ())
  boxplot(p, 1197, 20, 1006, 974, 956, 938, 906, fill: rgb(170,80,170), outs: ())
  boxplot(p, 1228, 20, 983, 951, 933, 915, 883, fill: rgb(220,60,50), outs: ())
  boxplot(p, 1258, 20, 986, 954, 936, 918, 886, fill: rgb(230,80,50), outs: ())
  boxplot(p, 1289, 20, 992, 960, 942, 924, 892, fill: rgb(240,140,50), outs: ())
  seg(p, (902, 916), (1328, 940), lw: 0.7pt, color: rgb(246,147,0))
})
