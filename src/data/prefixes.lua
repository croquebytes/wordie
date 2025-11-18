local Prefixes = {}

Prefixes.pool = {
  { key="re",   text="re",   hyphen=true,  mult=1.5, effects={ repeat_on_kill=1 } },
  { key="un",   text="un",   hyphen=true,  mult=1.2 },
  { key="mega", text="mega", hyphen=true,  mult=1.8 },
  { key="holy", text="holy", hyphen=true,  mult=1.3, effects={ smite=2 } },
  { key="ice",  text="ice",  hyphen=true,  mult=1.1, effects={ chill=1 } },
}

return Prefixes
