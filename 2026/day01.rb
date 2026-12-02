require './utils.rb'

data = get_input("01").map(&:to_i)

def p1(data)
  data.tally.sort_by {|k,v| -v}.first(3).map(&:first).inject(1, :*)
end

def p2(data)
  data.tally.sort_by {|k,v| -v}.last(3).map(&:first).inject(1, :*)
end

p "Problem 1:"
with_time { p p1(data) }
p "Problem 2:"
with_time { p p2(data) }
