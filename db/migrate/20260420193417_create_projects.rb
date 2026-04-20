class CreateProjects < ActiveRecord::Migration[8.1]
  def change
    create_table :projects do |t|
      t.string :name
      t.string :slug
      t.string :local_path
      t.string :default_branch
      t.boolean :active
      t.string :codex_mode

      t.timestamps
    end
  end
end
