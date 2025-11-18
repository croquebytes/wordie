local Suffixes = {}

Suffixes.pool = {
  { key="ing",   text="ing",   hyphen=false, mult=1.0, effects={ burn=2 } },
  { key="ify",   text="ify",   hyphen=false, mult=1.2 },
  { key="able",  text="able",  hyphen=false, flat=2 },
  { key="blast", text="blast", hyphen=true,  mult=1.4 },
  { key="nova",  text="nova",  hyphen=true,  mult=1.6, effects={ burn=1 } },
}

return Suffixes
