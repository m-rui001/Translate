#import "../template.typ": *
#tbl("16.1", [选定元素 δ 记法公认同位素比率], table(
  columns: (13%, 13%, 24%, 22%, 28%),
  inset: 3.2pt,
  align: (x, y) => if y == 0 { center + horizon } else { left + horizon },
  stroke: 0.4pt + luma(160),
  fill: (x, y) => if y==0 { rgb("#e8f1f2") } else { none },
  table.header([*元素*], [*比率*], [*国际标度*], [*国际标准物质类型*], [*标准物质公认同位素比率（×10#super[6]）*]),
  [氢], [#text[#super[2]H]/#text[#super[1]H]], [Vienna Standard Mean Ocean Water（VSMOW）], [水], [155.75 ± 0.08],
  [碳], [#text[#super[13]C]/#text[#super[12]C]], [Vienna Pee Dee Belemnite（VPDB）], [碳酸盐], [11,180.2 ± 2.8],
  [氮], [#text[#super[15]N]/#text[#super[14]N]], [AIR-N#sub[2]], [氮气], [3678.2 ± 1.5],
  [氧], [#text[#super[18]O]/#text[#super[16]O]], [Vienna Standard Mean Ocean Water（VSMOW）], [水], [2005.2 ± 0.45],
  [氧], [#text[#super[18]O]/#text[#super[16]O]], [Vienna Pee Dee Belemnite（VPDB）], [碳酸盐], [2067.2],
  [硫], [#text[#super[34]S]/#text[#super[32]S]], [Vienna Canyon Diablo Troilite（V-CDT）], [陨硫铁], [44,159.9 ± 11.7]
))
