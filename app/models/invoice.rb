class Invoice < ApplicationRecord
  # Scope para buscar por RFC emisor
  scope :rfc_emisor, ->(rfc) { where("rfc_emisor LIKE ?", "#{rfc.upcase}%") if rfc.present? }

  # Scope para buscar por RFC receptor
  scope :rfc_receptor, ->(rfc) { where("rfc_receptor LIKE ?", "#{rfc.upcase}%") if rfc.present? }

  # Scope para buscar por fecha
  scope :fecha, ->(buscar_fecha) { where(fecha: buscar_fecha) if buscar_fecha.present? }
end
