class AddStatusAndPriceToBooks < ActiveRecord::Migration[8.1]
  def change
    add_column :books, :status, :integer, null:false,default:0
    add_column :books, :price, :decimal ,precision:8,scale:2
  end
end
