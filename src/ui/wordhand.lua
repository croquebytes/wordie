WordHand = {}

function WordHand.draw(x, y, hand)
  UI.panel(x-20, y-20, 880, 180)
  love.graphics.print("Prefixes  [Q/W]", x, y-16)
  for i,card in ipairs(hand.prefixes) do
    UI.choiceBox(x + (i-1)*160, y, 150, 40, card.display or card.key, i == hand.sel.p)
  end

  love.graphics.print("Bases     [A/S]", x, y+56-16)
  for i,card in ipairs(hand.bases) do
    UI.choiceBox(x + (i-1)*160, y+56, 150, 40, card.display or card.key, i == hand.sel.b)
  end

  love.graphics.print("Suffixes  [Z/X]", x, y+112-16)
  for i,card in ipairs(hand.suffixes) do
    UI.choiceBox(x + (i-1)*160, y+112, 150, 40, card.display or card.key, i == hand.sel.s)
  end
end

return WordHand
