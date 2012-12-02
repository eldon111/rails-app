class CreatePhotoalbums < ActiveRecord::Migration
  def change
    create_table :photoalbums do |t|
      t.integer :album_id
      t.integer :photo_id
      t.integer :position

      t.timestamps
    end

  end
end
