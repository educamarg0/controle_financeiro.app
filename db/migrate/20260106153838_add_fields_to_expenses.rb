class AddFieldsToExpenses < ActiveRecord::Migration[7.1]
  def change
    add_reference :expenses, :category, foreign_key: true

    add_column :expenses, :frequency, :integer, default: 0, null: false
    add_column :expenses, :reference_month, :string
    add_column :expenses, :expense_date, :date
  end
end

