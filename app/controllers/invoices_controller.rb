class InvoicesController < ApplicationController

  def index
    busqueda_rfc_emisor = params[:rfc_emisor]&.upcase
    busqueda_rfc_receptor = params[:rfc_receptor]&.upcase

    # Consulta Todas las facturas
    @invoices = Invoice.all

    # filtro  RFC Emisor
    if busqueda_rfc_emisor && busqueda_rfc_emisor != ""
      @invoices = @invoices.where("rfc_emisor LIKE ?", "#{busqueda_rfc_emisor}%")
    end

    # filtro de RFC receptor
    if busqueda_rfc_receptor && busqueda_rfc_receptor != ""
      @invoices = @invoices.where("rfc_receptor LIKE ?", "#{busqueda_rfc_receptor}%")
    end

    respond_to do |format|
      format.html #  formato HTML por default
      format.json { render json: @invoices } #  formato  json,  /invoices.json
    end
  end
end
