package pttk.onlineshopman.model;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.ArrayList;

public class ImportedInvoice {
	private int id;
	private float payment;
	private LocalDate paymentDate;
    private int staffId;
    private int supplierId;
	private ArrayList<ImportedGoods> itemList;
	public ImportedInvoice(int id, float payment, LocalDate paymentDate, int staffId, int supplierId,
			ArrayList<ImportedGoods> itemList) {
		super();
		this.id = id;
		this.payment = payment;
		this.paymentDate = paymentDate;
		this.staffId = staffId;
		this.supplierId = supplierId;
		this.itemList = itemList;
	}
	public ImportedInvoice() {
		super();
	}
	public int getId() {
		return id;
	}
	public void setId(int id) {
		this.id = id;
	}
	public float getPayment() {
		return payment;
	}
	public void setPayment(float payment) {
		this.payment = payment;
	}
	public LocalDate getPaymentDate() {
		return paymentDate;
	}
	public void setPaymentDate(LocalDate paymentDate) {
		this.paymentDate = paymentDate;
	}
	public int getStaffId() {
		return staffId;
	}
	public void setStaffId(int staffId) {
		this.staffId = staffId;
	}
	public int getSupplierId() {
		return supplierId;
	}
	public void setSupplierId(int supplierId) {
		this.supplierId = supplierId;
	}
	public ArrayList<ImportedGoods> getItemList() {
		return itemList;
	}
	public void setItemList(ArrayList<ImportedGoods> itemList) {
		this.itemList = itemList;
	}
	
}
