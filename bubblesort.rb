def arr_swap(array, idx_a, idx_b)
  original = array.dup
  array[idx_a], array[idx_b] = array[idx_b], array[idx_a]
  original
end

def bubble_sort(array)
  return [] if array.empty?
  def iterate(array, k)
    sorted = true # List already sorted optimization
    (0..(array.length - 1 - k)).each do |idx|
      if array[idx] > array[idx+1]
        arr_swap(array, idx, idx+1)
        sorted = false
      end
    end
    sorted
  end
  k = 1 # Sorted rightmost elements optimization
  until iterate(array, k)
    k += 1
  end
  array
end

bubble_sort([4,3,78,2,0,2])
