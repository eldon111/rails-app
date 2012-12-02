class CreatePhotos < ActiveRecord::Migration
  def change
    create_table :photos do |t|
      t.string :shortdesc
      t.text :longdesc
      t.date :taken_at
      t.attachment :image

      t.timestamps
    end

    add_index :photos, :image_file_name, :unique => true
  end

  def self.up
    add_attachment :photos, :image
  end

  def self.down
    remove_attachment :photos, :image
  end
end
