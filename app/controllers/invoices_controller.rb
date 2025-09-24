class InvoicesController < ApplicationController
  def index
    @busqueda = Invoice.ransack(params[:q]) # filtrado de busqueda con el metodo ransack, [:q] obligatorio q = query (consulta)
    @invoices = @busqueda.result # resultado del filtrado de ransack
    respond_to do |format|
      format.html #  formato HTML por default
      format.json { render json: @invoices } #  formato  json,  /invoices.json
    end
  end
end
