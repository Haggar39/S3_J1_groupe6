# lib/01_temperature.rb



def ftoc(fahrenheit)
  # Formule : (F - 32) * 5/9
  ((fahrenheit - 32) * 5.0 / 9.0).round
end

def ctof(celsius)
  # Formule : (C * 9/5) + 32
  (celsius * 9.0 / 5.0) + 32
end
