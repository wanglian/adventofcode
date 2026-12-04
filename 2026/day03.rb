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
  count = 0
  data.each_with_index do |row, m|
    row.each_with_index do |v, n|
      l = n + 1
      while l < row.length
        count += 1 if square?(m, n, l, data)
        l += 1
      end
    end
  end
  count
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
  count = 0
  data.each_with_index do |row, m|
    row.each_with_index do |v, n|
      lm = m
      while lm < data.length
        ln = n + 1
        while ln < row.length
          count += 1 if square2?(m, n, lm, ln, data)
          ln += 1
        end
        lm += 1
      end
    end
  end
  count
end

p "Problem 1:"
with_time { p p1(data) }
p "Problem 2:"
with_time { p p2(data) }
