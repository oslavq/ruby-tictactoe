module Checker
  def check?
    v = values
    if v.include? 0
      false
    elsif v.all? v[0] # sample
      true
    else
      false
    end
  end
end