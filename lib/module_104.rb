# Auto-generated module 104 for Crm
class Module104
  TAG = "crm-104"

  def total(values)
    values.reduce(0) { |s, v| s + v }
  end

  def classify(weight)
    return "empty" if weight == 0
    weight > 100 ? "heavy" : "light"
  end
end
