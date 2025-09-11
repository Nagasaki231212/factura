class InvoicesController < ApplicationController

  def index

    # Consulta Todas las facturas
    @invoices = Invoice.all

    # filtro  RFC Emisor
    if params[:rfc_emisor].present?
      @invoices = @invoices.where("rfc_emisor ILIKE ?", "#{params[:rfc_emisor].upcase}%")
    end

    # filtro de RFC receptor
   if params[:rfc_receptor].present?
     @invoices = @invoices.where("rfc_receptor ILIKE ?", "#{params[:rfc_receptor].upcase}%")
   end

    respond_to do |format|
      format.html #  formato HTML por default
      format.json { render json: @invoices } #  formato  json,  /invoices.json
    end
  end
end
