require 'rails_helper'

RSpec.describe InvoicesController, type: :controller do
  describe "GET #index" do
    # bloque before que se ejecuta antes de cada test para crear datos de prueba
    before do
      @invoice_abc = Invoice.create!(
        folio: "A001",
        fecha: Date.current,
        rfc_emisor: "ABC123", # Esta SÍ debe aparecer (empieza con "ABC")
        rfc_receptor: "XYZ789", # Esta SÍ debe aparecer (empieza con "XYZ")
        total: 1000
      )
      @invoice_def = Invoice.create!(
        folio: "A002",
        fecha: Date.current,
        rfc_emisor: "DEF456", # Esta NO debe aparecer (empieza con "DEF")
        rfc_receptor: "UVW012", # Esta NO debe aparecer (empieza con "UVW")
        total: 2000
      )
    end

    it "devuelve la respuesta 200 del index" do
      get :index
      expect(response).to have_http_status(:success) # expectativa de respuesta es que la página cargue sin errores el (código 200)
    end

    it "probar que el filtro de RFC emisor funcione correctamente" do
      # Buscar por RFC emisor
      get :index, params: { rfc_emisor: "ABC" }
      # verificando respuesta
      expect(response).to have_http_status(:success)
      expect(assigns(:invoices)).to include(@invoice_abc) # Expectativa: @invoices debe contener la factura ABC
      expect(assigns(:invoices)).not_to include(@invoice_def) # NO debe aparecer la factura DEF
    end

    it "probar que el filtro de RFC receptor funcione correctamente" do
      # Buscar por RFC receptor
      get :index, params: { rfc_receptor: "XYZ" }
      # Verificar
      expect(response).to have_http_status(:success)
      expect(assigns(:invoices)).to include(@invoice_abc) # Expectativa: @invoices debe contener la factura XYZ
      expect(assigns(:invoices)).not_to include(@invoice_def) # NO debe aparecer
    end
  end
end
