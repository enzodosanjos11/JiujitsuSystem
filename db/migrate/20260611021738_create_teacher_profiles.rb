class CreateTeacherProfiles < ActiveRecord::Migration[8.0]
  def change
    create_table :teacher_profiles do |t|
      t.integer :age
      t.string :belt
      t.decimal :salary
      t.text :bio

      t.timestamps
    end
  end
end
