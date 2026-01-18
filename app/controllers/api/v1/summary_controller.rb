class Api::V1::SummaryController < Api::V1::BaseController
    def index
      month = params[:month]
  
      expenses = current_user.expenses.where(reference_month: month)
      incomes  = current_user.incomes.where(reference_month: month)
  
      total_expenses = expenses.sum(:amount)
      total_incomes  = incomes.sum(:amount)
  
      expenses_by_category = expenses
        .joins(:category)
        .group("categories.name")
        .sum(:amount)
  
      render json: {
        month: month,
        total_incomes: total_incomes,
        total_expenses: total_expenses,
        balance: total_incomes - total_expenses,
        expenses_by_category: expenses_by_category
      }
    end
  end
  