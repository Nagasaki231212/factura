class InvoicesController < ApplicationController

  def index
    # Consulta Todas las facturas
    @invoices = Invoice.all
    # filtro  RFC Emisor (usando scope)
    @invoices = @invoices.rfc_emisor(params[:rfc_emisor])
    # filtro de RFC receptor (usando scope)
    @invoices = @invoices.rfc_receptor(params[:rfc_receptor])
    # Filtro de Buscar fechas
    @invoices = @invoices.fecha(params[:fecha])
    # Filtro de Buscar Folio
    @invoices = @invoices.folio(params[:folio])
    respond_to do |format|
      format.html #  formato HTML por default
      format.json { render json: @invoices } #  formato  json,  /invoices.json
    end
  end
end
