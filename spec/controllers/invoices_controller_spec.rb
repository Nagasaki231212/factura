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

    it "probar que el filtro de RFC emisor funcione" do

      # Buscar por RFC emisor
      get :index, params: { rfc_emisor: "ABC" }

      # verificando respuesta
      expect(response).to have_http_status(:success)
      expect(assigns(:invoices)).to include(@invoice_abc) # Expectativa: @invoices debe contener la factura ABC
      expect(assigns(:invoices)).not_to include(@invoice_def) # NO debe aparecer la factura DEF
    end

    it "probar que el filtro de RFC receptor funcione " do

      # Buscar por RFC receptor
      get :index, params: { rfc_receptor: "XYZ" }
      # Verificar
      expect(response).to have_http_status(:success)
      expect(assigns(:invoices)).to include(@invoice_abc) # Expectativa: @invoices debe contener la factura XYZ
      expect(assigns(:invoices)).not_to include(@invoice_def) # NO debe aparecer
    end

    it "probar que el filtro de fecha funcione" do

      # Crear factura con fecha específica
      fecha_especifica = Date.parse("2025-09-05")
      invoice_fecha = Invoice.create!(
        folio: "F0012",
        fecha: fecha_especifica, # Fecha específica para buscar
        rfc_emisor: "FECHA12",
        rfc_receptor: "FECHA23",
        total: 3000
      )

      # Buscar por fecha
      get :index, params: { fecha: "2025-09-05" }

      # Verificar
      expect(response).to have_http_status(:success)
      expect(assigns(:invoices)).to include(invoice_fecha) # SÍ debe aparecer (fecha exacta)
      expect(assigns(:invoices)).not_to include(@invoice_abc) # NO debe aparecer (fecha diferente)
    end

    it "probar que el filtro de folio funcione" do

      # Buscar por folio específico
      get :index, params: { folio: "A001" }

      # Verificar
      expect(response).to have_http_status(:success)
      expect(assigns(:invoices)).to include(@invoice_abc) # SÍ debe aparecer (folio "A001")
      expect(assigns(:invoices)).not_to include(@invoice_def) # NO debe aparecer (folio "A002")
    end

    it "devuelve la respuesta JSON exitosa" do

      # Buscar JSON invoices.json
      get :index, format: :json

      expect(response).to have_http_status(:success)
      expect(response.content_type).to include('application/json')
    end
  end
end
