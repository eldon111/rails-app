class CreateAlbums < ActiveRecord::Migration
  def change
    create_table :albums do |t|
      t.date :taken_at
      t.string :title
      t.string :shortdesc
      t.text :longdesc

      t.timestamps
    end
  end
end
