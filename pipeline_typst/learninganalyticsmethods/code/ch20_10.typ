// 原图：code/ch20_10.png（777×178px，原截图右缘/底缘被裁）；补全 facet_wrap 与末尾主题行。
#set page(width: 279.72pt, height: auto, margin: 2pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 7.2pt)
#show raw: set text(size: 7.2pt, font: "DejaVu Sans Mono")

#raw(block: true, lang: "r", "dataset |> pivot_longer(2:ncol(dataset),
  names_to = \"Variable\", values_to=\"Score\") |>
  ggplot(aes(x=Score)) + geom_histogram(bins=6) +
    scale_x_continuous(limits=c(0,6), breaks =
    c(1,2,3,4,5)) + facet_wrap(\"Variable\", ncol = 4,
    scales = \"free\") + theme_minimal()")
