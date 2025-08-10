class Product
  attr_accessor :name, :price

  def initialize(name, price)
    @name = name
    @price = price
  end
end

class Tray
  attr_accessor :number, :products, :min

  def initialize(number, min)
    @number = number
    @products = []
    @min = min
  end

  def add_product(product, quantity = 1)
    @products << { product: product, quantity: quantity }
  end

  def buy_product(product_name, quantity = 1)
    item = @products.find { |p| p[:product].name == product_name }

    if item.nil?
      puts "Product does not exist"
      return
    end

    if quantity <= item[:quantity]
      item[:quantity] = item[:quantity] - quantity
      puts "Purchase Successful"

      if item[:quantity] < @min
        puts "The stock is below minimum #{@min}"
      end
    else
      puts "The requested quantity of the product is not available. Available quantity: #{item[:quantity]}"
    end   
   
  end
end

class VendingMachine 
  attr_accessor :trays

  def initialize 
    @trays = []
  end

  def add_tray(tray)
    @trays << tray
  end

  def buy_product(tray, product_name, quantity)
    selected_tray = @trays.find { |t| t.number == tray }

    if selected_tray.nil?
      puts "The selected tray is not available"
      return
    end

    selected_product = selected_tray.products.find { |p| p[:product].name == product_name}

    if selected_product.nil?
      puts "The selected product is not available"
      return
    end

    selected_tray.buy_product(product_name, quantity)
  end
end

product1 = Product.new("cake", 3)
product2 = Product.new("brigadeiro", 1)
product3 = Product.new("coxinha", 2)

tray1 = Tray.new(1, 1)
tray1.add_product(product1, 5)
tray1.add_product(product3, 1)
tray2 = Tray.new(2, 1)
tray2.add_product(product2, 3)

vending_machine = VendingMachine.new
vending_machine.add_tray(tray1)
vending_machine.add_tray(tray2)

vending_machine.trays.each_with_index do |tray, index|
  puts "Tray #{index + 1}:"
  tray.products.each do |item|
    puts "  Product name: #{item[:product].name}"
    puts "  Product price: #{item[:product].price}"
    puts "  Quantity: #{item[:quantity]}"
    puts "  ---"
  end
end

vending_machine.buy_product(2, "brigadeiro", 3)