module ApplicationHelper
  def assign_cntr_group(value)
    case value
    when 1, 2, 3
      "dryGroup"
    when 4, 5
      "rfGroup"
    when 6, 7
      "otGroup"
    when 8, 9
      "frGroup"
    else
      "emptyGroup"
    end
  end

  def locale
    params[:locale] || "en"
  end
end
