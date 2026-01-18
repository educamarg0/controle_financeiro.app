class Api::V1::IncomesController < Api::V1::BaseController
    def index
      incomes = current_user.incomes
  
      if params[:month].present?
        incomes = incomes.where(reference_month: params[:month])
      end
  
      render json: incomes, status: :ok
    end
  
    def create
      income = current_user.incomes.new(income_params)
  
      if income.save
        render json: income, status: :created
      else
        render json: { errors: income.errors.full_messages }, status: :unprocessable_entity
      end
    end
  
    private
  
    def income_params
      params.require(:income).permit(
        :amount,
        :description,
        :reference_month,
        :frequency
      )
    end
  end
  