module Api
  module V1
    class CategoriesController < BaseController
      def index
        categories = current_user.categories
        render json: categories
      end

      def create
        category = current_user.categories.new(category_params)

        if category.save
          render json: category, status: :created
        else
          render json: { errors: category.errors.full_messages }, status: :unprocessable_entity
        end
      end

      private

      def category_params
        params.require(:category).permit(:name, :kind)
      end
    end
  end
end
