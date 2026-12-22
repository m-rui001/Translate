#table(
  columns: (auto, auto, auto, auto),
  align: (left, left, left, left),
  stroke: 0.5pt,
  inset: 5pt,
  table.header(
    [截面],
    [$N L / G = J / G$],
    [$I$],
    [扭转速度],
  ),
  [
    *圆形* \
    半径 $= a$
  ],
  [$pi a^4 / 2$],
  [$pi a^4 / 2$],
  [$c_S$],
  [
    *圆环* \
    外半径 $= a_"out"$ \
    内半径 $= a_"in"$
  ],
  [$pi (a_"out"^4 - a_"in"^4) / 2$],
  [$pi (a_"out"^4 - a_"in"^4) / 2$],
  [$c_S$],
  [
    *椭圆形* \
    半长轴 $= a$ \
    半短轴 $= b$
  ],
  [$pi a^3 b^3 / (a^2 + b^2)$],
  [$pi / 4 a b (a^2 + b^2)$],
  [$(2 a b) / (a^2 + b^2) c_S$],
  [
    *正方形* \
    边长 $= w$
  ],
  [$9 w^4 / 64$],
  [$w^4 / 6$],
  [$"sqr"t(32 / 27) c_S approx 0.92 c_S$],
  [
    *矩形* \
    厚度 $= t$ \
    宽度 $= w$
  ],
  [$w t^3 / 16 [16 / 3 - 3.36 t / w (1 - t^4 / (12 w^4))]$],
  [$t w (t^2 + w^2) / 12$],
  [$(2 t) / w c_S$ 若 $t << w$],
  [
    *等边三角形* \
    边长 $= a$
  ],
  [$a^4 "sqr"t(3) / 80$],
  [$"sqr"t(5) a^4 / 80$],
  [$"roo"t(4, 5) / 3 c_S approx 0.88 c_S$],
)
