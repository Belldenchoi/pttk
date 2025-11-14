package pttk.onlineshopman.model;

public class ImportedGoods extends Goods {
    private float unitPrice;
    private int quantity;

    public ImportedGoods(int id, String name, String type, String desc, String unit, float unitPrice, int quantity) {
        super(id, name, type, desc, unit);
        this.unitPrice = unitPrice;
        this.quantity = quantity;
    }

    public float getUnitPrice() { return unitPrice; }
    public void setUnitPrice(float unitPrice) { this.unitPrice = unitPrice; }

    public int getQuantity() { return quantity; }
    public void setQuantity(int quantity) { this.quantity = quantity; }
}
