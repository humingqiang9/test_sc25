# A simple queue implementation in Ruby
class Crystal
  def initialize
    @queue = []
  end

  # Add an element to the back of the queue
  def enqueue(item)
    @queue << item
  end

  # Remove and return the front element of the queue
  def dequeue
    @queue.shift
  end

  # Return the front element without removing it
  def peek
    @queue.first
  end

  # Check if the queue is empty
  def empty?
    @queue.empty?
  end

  # Get the size of the queue
  def size
    @queue.size
  end

  # Display all elements in the queue
  def display
    puts @queue.inspect
  end
end

# Example usage:
queue = Crystal.new
queue.enqueue(1)
queue.enqueue(2)
queue.enqueue(3)
puts "Queue size: #{queue.size}"
puts "Front element: #{queue.peek}"
queue.display
puts "Dequeued: #{queue.dequeue}"
queue.display