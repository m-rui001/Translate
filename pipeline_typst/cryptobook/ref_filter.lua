-- 将参考 LaTeX 译文中的定理/证明/图等环境转换为 Typst 宏调用
local function first_label(blocks)
  local label = nil
  if #blocks > 0 and blocks[1].t == "Para" then
    local inlines = blocks[1].content
    if #inlines > 0 and inlines[1].t == "Span" and inlines[1].identifier ~= "" then
      label = inlines[1].identifier
      table.remove(inlines, 1)
    elseif #inlines > 0 and inlines[1].t == "Span" and #inlines[1].attributes > 0 then
      label = inlines[1].attributes["label"]
      if label then table.remove(inlines, 1) end
    end
    -- 删除标签后可能留下 SoftBreak/Space
    while #inlines > 0 and (inlines[1].t == "SoftBreak" or inlines[1].t == "Space") do
      table.remove(inlines, 1)
    end
  end
  return label
end

local function make_div(name)
  return function(el)
    local label = first_label(el.content) or ""
    local out = {pandoc.RawBlock("typst", "#" .. name .. '("' .. label .. '")[')}
    for _, b in ipairs(el.content) do table.insert(out, b) end
    table.insert(out, pandoc.RawBlock("typst", "]"))
    return out
  end
end

return {
  {
    Div = function(el)
      local classes = el.classes
      local has = function(c)
        for _, x in ipairs(classes) do if x == c then return true end end
        return false
      end
      if has("theorem") then return make_div("thm")(el) end
      if has("definition") then return make_div("defn")(el) end
      if has("example") then return make_div("exm")(el) end
      if has("lemma") then return make_div("lem")(el) end
      if has("corollary") then return make_div("cor")(el) end
      if has("fact") then return make_div("fact")(el) end
      if has("game") then return make_div("game")(el) end
      if has("protocol") then return make_div("prot")(el) end
      if has("remark") then return make_div("rem")(el) end
      if has("exercise") then return make_div("exer")(el) end
      if has("snote") then
        local out = {pandoc.RawBlock("typst", "#note[")}
        for _, b in ipairs(el.content) do table.insert(out, b) end
        table.insert(out, pandoc.RawBlock("typst", "]"))
        return out
      end
      if has("tcolorbox") then
        local out = {pandoc.RawBlock("typst", "#boxed[")}
        for _, b in ipairs(el.content) do table.insert(out, b) end
        table.insert(out, pandoc.RawBlock("typst", "]"))
        return out
      end
      if has("proof") then
        -- 去掉开头的 Proof. / 证明。
        if #el.content > 0 and el.content[1].t == "Para" then
          local inl = el.content[1].content
          if #inl > 0 and inl[1].t == "Emph" then
            table.remove(inl, 1)
            while #inl > 0 and (inl[1].t == "Space" or inl[1].t == "SoftBreak") do
              table.remove(inl, 1)
            end
          end
        end
        local out = {pandoc.RawBlock("typst", "#proof[")}
        for _, b in ipairs(el.content) do table.insert(out, b) end
        table.insert(out, pandoc.RawBlock("typst", "]"))
        return out
      end
      return el
    end
  },
  {
    Figure = function(el)
      local label = el.identifier or ""
      local caption = {}
      if el.caption and el.caption.long and #el.caption.long > 0 then
        caption = el.caption.long
      elseif el.caption and el.caption.short then
        caption = {pandoc.Plain(el.caption.short)}
      end
      local out = {pandoc.RawBlock("typst", '#fig("' .. label .. '")[')}
      for _, b in ipairs(caption) do table.insert(out, b) end
      table.insert(out, pandoc.RawBlock("typst", "]"))
      return out
    end
  }
}
