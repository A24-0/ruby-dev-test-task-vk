class CreateClasses < ActiveRecord::Migration[8.1]
  def change
    create_table :classes do |t|
      t.integer :number, null: false
      t.string :letter, null: false
      t.references :school, null: false, foreign_key: true

      t.timestamps
    end

    add_index :classes, [ :school_id, :number, :letter ], unique: true
  end
end
