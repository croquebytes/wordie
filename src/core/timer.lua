Timer = { t = 0, afters = {} }

function Timer.update(dt)
  Timer.t = Timer.t + dt
  for i = #Timer.afters, 1, -1 do
    local a = Timer.afters[i]
    if Timer.t >= a.time then
      a.fn()
      table.remove(Timer.afters, i)
    end
  end
end

function Timer.after(sec, fn)
  table.insert(Timer.afters, { time = Timer.t + sec, fn = fn })
end

return Timer
