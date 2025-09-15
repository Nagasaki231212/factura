class Invoice < ApplicationRecord
  # Scope para Buscar por RFC emisor
  scope :rfc_emisor, ->(rfc) { where("rfc_emisor LIKE ?", "#{rfc.upcase}%") if rfc.present? }

  # Scope para Buscar por RFC receptor
  scope :rfc_receptor, ->(rfc) { where("rfc_receptor LIKE ?", "#{rfc.upcase}%") if rfc.present? }

  # Scope para Buscar por fecha
  scope :fecha, ->(buscar_fecha) { where(fecha: buscar_fecha) if buscar_fecha.present? }

  # Scope para Buscar folio
  scope :folio, ->(buscar_folio) { where(folio: buscar_folio) if buscar_folio.present? }
end
