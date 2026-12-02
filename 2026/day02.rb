require './utils.rb'

data = get_input("02")[0].split('')

WAYPOINTS = %w(r o y g b v)

def p1(data)
  pos = 0
  data.inject(0) do |sum, c|
    i = WAYPOINTS.index(c)
    sum += (i - pos)
    sum += 6 if i <= pos
    pos = i
    sum
  end
end

def p2(data)
  sum = 0
  pos = 0
  counts = data.tally
  while counts.size > 0
    color, steps, pos = counts.keys.map do |k|
      i = WAYPOINTS.index(k)
      s = i - pos
      s += 6 if s <= 0
      [k, s, i]
    end.sort_by {|k, v| v}.last
    sum += steps
    sum += 6 * (counts[color] - 1)
    counts.delete(color)
  end
  sum
end

p "Problem 1:"
with_time { p p1(data) }
p "Problem 2:"
with_time { p p2(data) }
