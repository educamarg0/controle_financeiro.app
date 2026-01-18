module Api
    module V1
      class ExpensesController < BaseController
        def index
          expenses = @current_user.expenses
          render json: expenses
        end
  
        def create
          expense = @current_user.expenses.new(expense_params)
  
          if expense.save
            render json: expense, status: :created
          else
            render json: { errors: expense.errors.full_messages }, status: :unprocessable_entity
          end
        end
  
        private
  
        def expense_params
            params.require(:expense).permit(
                :description,
                :amount,
                :reference_month,
                :frequency,
                :category_id,
                :expense_date
              )
          
        end
      end
    end
  end
  