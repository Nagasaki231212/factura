class InvoicesController < ApplicationController
  def index
    busqueda_rfc = params[:rfc_emisor]&.upcase

    if busqueda_rfc && busqueda_rfc != ""
      @invoices = buscar_facturas(busqueda_rfc)
    else
      @invoices = Invoice.all
    end

    respond_to do |format|
      format.html
      format.json { render json: @invoices }
    end
  end

  private

  def buscar_facturas(buscar)
    Invoice.where("rfc_emisor LIKE ?", "#{buscar}%")
  end
end
