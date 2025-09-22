class Invoice < ApplicationRecord
  def self.ransackable_attributes(auth_object = nil)
    ["fecha", "folio", "rfc_emisor", "rfc_receptor", "total"]
  end
end
