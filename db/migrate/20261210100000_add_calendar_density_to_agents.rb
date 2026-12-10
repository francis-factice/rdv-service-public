class AddCalendarDensityToAgents < ActiveRecord::Migration[8.1]
  def change
    add_column :agents, :calendar_density, :string, null: false, default: "standard"
  end
end
