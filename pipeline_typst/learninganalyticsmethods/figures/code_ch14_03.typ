// 原图：code/ch14_03.png（890×138px，底行被裁）；重排为完整 6 行等宽代码。
#set page(width: 320.4pt, height: auto, margin: 2pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 6.8pt)
#show raw: set text(size: 6.8pt, font: "DejaVu Sans Mono")
#raw(block: true, lang: "r", "df <- import(\"https://github.com/lamethods/data/raw/main/1_moodleLAcours/
Events.xlsx\")
all <- import(\"https://github.com/lamethods/data/raw/main/1_moodleLAcours/
AllCombined.xlsx\") |>
  select(User, AchievingGroup)
df <- df |> merge(all, by.x = \"user\", by.y = \"User\")")
