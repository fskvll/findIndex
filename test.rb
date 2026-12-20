# Slavkovic 2022 - FSST Übung

daten = [17, 11, 22, 45, 78, 8, 7, 9, 2]

def heap_sort(daten, n)
  (n/2 - 1).downto(0) do |i|
    turnheap(daten, n, i)
  end

  print daten

  # The sorted tail starts just after i.
  (n-1).downto(0) do |i|
    daten[0], daten[i] = daten[i], daten[0]
    turnheap(daten, i, 0)
  end
end

def turnheap(daten, n, i)
  largest = i
  l = 2 * i + 1
  r = 2 * i + 2

  if l < n && daten[l] > daten[largest]
    largest = l
  end

  if r < n && daten[r] > daten[largest]
    largest = r
  end

  if largest != i
    daten[i], daten[largest] = daten[largest], daten[i]
    turnheap(daten, n, largest)
  end
end

def binary_search(daten, n, value)
  left = 0
  right = n - 1

  while left <= right
    middle = (left + right) / 2

    if daten[middle] == value
      return middle
    elsif daten[middle] < value
      left = middle + 1
    else
      right = middle - 1
    end
  end

  -1
end

heap_sort(daten, daten.length)

loop do
  print "Wert = "
  value = gets.to_i
  break if value == -1
  index = binary_search(daten, daten.length, value)
  puts "Index = #{index}"
end
