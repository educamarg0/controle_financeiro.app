class AddKindToCategories < ActiveRecord::Migration[7.1]
  def change
    add_column :categories, :kind, :string
  end
end
