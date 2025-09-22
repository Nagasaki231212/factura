class InvoicesController < ApplicationController
    def index
      @busqueda = Invoice.ransack(params[:q])
      @invoices = @busqueda.result
      respond_to do |format|
        format.html #  formato HTML por default
        format.json { render json: @invoices } #  formato  json,  /invoices.json
      end
    end
end
