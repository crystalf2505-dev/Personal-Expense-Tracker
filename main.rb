# Expense class to represent individual expenses
class Expense
  attr_reader :amount, :category, :description, :date

  def initialize(amount, category, description, date = Time.now)
    @amount = amount
    @category = category
    @description = description
    @date = date
  end

  def to_s
    "#{date.strftime("%Y-%m-%d")} | #{category} | $#{'%.2f' % amount} | #{description}"
  end
end

# Expense Tracker class to manage expenses
class ExpenseTracker
  def initialize
    @expenses = []
  end

  # Add expense
  def add_expense(amount, category, description)
    @expenses << Expense.new(amount, category, description)
    puts "Expense added successfully!"
  end

  # View all expenses
  def view_expenses
    if @expenses.empty?
      puts "No expenses recorded."
    else
      puts "\n--- All Expenses ---"
      @expenses.each { |e| puts e }
    end
  end

  # Total spending
  def total_spending
    total = @expenses.map(&:amount).sum
    puts "\nTotal Spending: $#{'%.2f' % total}"
  end

  # Filter by category
  def filter_by_category(category)
    filtered = @expenses.select { |e| e.category.downcase == category.downcase }

    if filtered.empty?
      puts "No expenses found for category: #{category}"
    else
      puts "\n--- Expenses in #{category} ---"
      filtered.each { |e| puts e }
    end
  end

  # Category summary
  def summary_by_category
    if @expenses.empty?
      puts "No data available."
      return
    end

    puts "\n--- Category Summary ---"
    @expenses.group_by(&:category).each do |category, items|
      total = items.map(&:amount).sum
      puts "#{category}: $#{'%.2f' % total}"
    end
  end
end

# -----------------------------
# Interactive Menu System
# -----------------------------
tracker = ExpenseTracker.new

def menu
  puts "\n===== PERSONAL EXPENSE TRACKER ====="
  puts "1. Add Expense"
  puts "2. View All Expenses"
  puts "3. View Total Spending"
  puts "4. Filter by Category"
  puts "5. Category Summary"
  puts "6. Exit"
  print "Choose an option: "
end

loop do
  menu
  choice = gets.chomp

  case choice
  when "1"
    print "Enter amount: "
    amount = gets.chomp.to_f

    print "Enter category: "
    category = gets.chomp

    print "Enter description: "
    description = gets.chomp

    tracker.add_expense(amount, category, description)

  when "2"
    tracker.view_expenses

  when "3"
    tracker.total_spending

  when "4"
    print "Enter category to filter: "
    category = gets.chomp
    tracker.filter_by_category(category)

  when "5"
    tracker.summary_by_category

  when "6"
    puts "Exiting program. Goodbye!"
    break

  else
    puts "Invalid option. Try again."
  end
end