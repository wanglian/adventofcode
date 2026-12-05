require './utils.rb'

data = get_input("03").map {|row| row.split('')}

def square?(m, n, l, data)
  d = l - n
  return false if (m+d) >= data.length
  return false unless data[m][n]== '#'
  return false unless data[m][l] == '#'
  return false unless data[m+d][n] == '#'
  return false unless data[m+d][l] == '#'
  true
end

def p1(data)
  data.each_with_index.inject(0) do |c1, (row, m)|
    c1 + row.each_with_index.inject(0) do |c2, (v, n)|
      c2 + ((n+1)..(row.length-1)).inject(0) do |c3, l|
        square?(m, n, l, data) ? (c3 + 1) : c3
      end
    end
  end
end

def square2?(m, n, lm, ln, data)
  dm = ln - n
  dn = lm - m
  return false if (lm+dm) >= data.length
  return false if (n-dn) < 0
  return false unless data[m][n]== '#'
  return false unless data[lm][ln] == '#'
  return false unless data[m+dm][n-dn] == '#'
  return false unless data[lm+dm][ln-dn] == '#'
  true
end

def p2(data)
  data.each_with_index.inject(0) do |c1, (row, m)|
    c1 + row.each_with_index.inject(0) do |c2, (v, n)|
      c2 + (m..(data.length-1)).inject(0) do |c3, lm|
        c3 + ((n+1)..(row.length-1)).inject(0) do |c4, ln|
          square2?(m, n, lm, ln, data) ? (c4 + 1) : c4
        end
      end
    end
  end
end

p "Problem 1:"
with_time { p p1(data) }
p "Problem 2:"
with_time { p p2(data) }
