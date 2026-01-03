class CreateLoans < ActiveRecord::Migration[8.0]
  def change
    create_table :loans do |t|
      t.references :user, null: false, foreign_key: true
      t.references :copy, null: false, foreign_key: true
      t.date :loan_date
      t.date :due_date
      t.date :return_date
      t.integer :status

      t.timestamps
    end
  end
end
