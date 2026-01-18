class AddFrequencyToIncomes < ActiveRecord::Migration[7.1]
  def change
    add_column :incomes, :frequency, :string
  end
end
