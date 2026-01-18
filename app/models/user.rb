class User < ApplicationRecord
  has_secure_password
  has_many :categories, dependent: :destroy
  has_many :expenses, dependent: :destroy
  has_many :incomes, dependent: :destroy

  validates :email, presence: true, uniqueness: true

  after_create :create_default_categories

private

 def create_default_categories
  categories.create!([
    { name: "Aluguel", kind: "fixed" },
    { name: "Luz", kind: "fixed" },
    { name: "Água", kind: "fixed" },
    { name: "Internet", kind: "fixed" },
    { name: "Plano de celular", kind: "fixed" },
    { name: "Cartão de crédito", kind: "fixed" },

    { name: "Alimentação", kind: "variable" },
    { name: "Transporte", kind: "variable" },
    { name: "Lazer", kind: "variable" },
    { name: "Outros", kind: "variable" }
  ])
  end   
end



