class CreateStudents < ActiveRecord::Migration[8.1]
  def change
    create_table :students do |t|
      t.string :first_name, null: false
      t.string :last_name, null: false
      t.string :surname, null: false
      t.bigint :class_id, null: false
      t.references :school, null: false, foreign_key: true
      t.string :auth_token, null: false

      t.timestamps
    end

    add_foreign_key :students, :classes, column: :class_id
    add_index :students, :class_id
    add_index :students, :auth_token, unique: true
  end
end
