class CreateInvoices < ActiveRecord::Migration[8.0]
  def change
    create_table :invoices do |t|
      t.string :folio
      t.date :fecha
      t.string :rfc_emisor
      t.string :rfc_receptor
      t.decimal :total

      t.timestamps
    end
  end
end
