package pttk.onlineshopman.model;

public class Goods {
	private int id;
	private String name, unit, type, description;
	public Goods(int id, String name, String unit, String type, String description) {
		super();
		this.id = id;
		this.name = name;
		this.unit = unit;
		this.type = type;
		this.description = description;
	}
	public Goods() {
		super();
	}
	public int getId() {
		return id;
	}
	public void setId(int id) {
		this.id = id;
	}
	public String getName() {
		return name;
	}
	public void setName(String name) {
		this.name = name;
	}
	public String getUnit() {
		return unit;
	}
	public void setUnit(String unit) {
		this.unit = unit;
	}
	public String getType() {
		return type;
	}
	public void setType(String type) {
		this.type = type;
	}
	public String getDescription() {
		return description;
	}
	public void setDescription(String description) {
		this.description = description;
	}
	
}
