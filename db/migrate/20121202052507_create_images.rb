class CreateImages < ActiveRecord::Migration
	def change
		create_table :images do |t|

			t.attachment :asset
			t.timestamps
		end
	end

	def self.up
		add_attachment :images, :asset
	end

	def self.down
		remove_attachment :images, :asset
	end
end
