class AddDefaultsAndConstraintsToProjects < ActiveRecord::Migration[8.1]
  def change
    change_column_default :projects, :active, from: nil, to: true
    change_column_null :projects, :active, false
    change_column_null :projects, :name, false
    change_column_null :projects, :slug, false
    change_column_null :projects, :local_path, false
    add_index :projects, :slug, unique: true
    add_index :projects, :active
  end
end
