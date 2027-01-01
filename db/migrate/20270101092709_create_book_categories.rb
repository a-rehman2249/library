class CreateBookCategories < ActiveRecord::Migration[8.1]
  def change
    create_table :book_categories do |t|
      t.references :book, null:false , foreign_key:true
      t.references :category, null:false , foreign_key:true
      t.boolean :featured ,null:false ,default:false

      t.timestamps
    end

    add_index :book_categories, [:book_id , :category_id], unique:true
  end
end
