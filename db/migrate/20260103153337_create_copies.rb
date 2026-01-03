class CreateCopies < ActiveRecord::Migration[8.0]
  def change
    create_table :copies do |t|
      t.string :code
      t.integer :status
      t.references :book, null: false, foreign_key: true

      t.timestamps
    end
  end
end
