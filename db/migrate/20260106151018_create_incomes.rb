class CreateIncomes < ActiveRecord::Migration[7.1]
  def change
    create_table :incomes do |t|
      t.string :description
      t.decimal :amount
      t.string :reference_month
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
