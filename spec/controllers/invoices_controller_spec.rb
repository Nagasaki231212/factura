require 'rails_helper'

RSpec.describe InvoicesController, type: :controller do
  describe "GET #index" do
    it "devuelve la respuesta 200 del index" do
      get :index
      expect(response).to have_http_status(:success) # expectativa de repuesta es  que la página cargue sin errores el (código 200)
    end

    it "probar que el filtro de RFC emisor funcione correctamente" do

      # creando facturas de prueba
      invoice1 = Invoice.create!(
        folio: "A001",
        fecha: Date.current,
        rfc_emisor: "ABC123", # Esta SÍ debe aparecer (empieza con "ABC")
        rfc_receptor: "XYZ789",
        total: 1000
      )

      invoice2 = Invoice.create!(
        folio: "A002",
        fecha: Date.current,
        rfc_emisor: "DEF456", # Esta NO debe aparecer (empieza con "DEF")
        rfc_receptor: "UVW012",
        total: 2000
      )

      # Buscar por RFC emisor
      get :index, params: { rfc_emisor: "ABC" }

      # verificando repuesta
      expect(response).to have_http_status(:success)
      expect(assigns(:invoices)).to include(invoice1) # Expectativa: @invoices debe contener invoice1 (porque "ABC123" empieza con "ABC")
      expect(assigns(:invoices)).not_to include(invoice2)
    end

      it "probar que el filtro de RFC receptor funcione correctamente" do

        # creando facturas de prueba
        invoice1 = Invoice.create!(
          folio: "B001",
          fecha: Date.current,
          rfc_emisor: "EMISOR1",
          rfc_receptor: "XYZ789", # Esta SÍ debe aparecer
          total: 1500
        )

        invoice2 = Invoice.create!(
          folio: "B002",
          fecha: Date.current,
          rfc_emisor: "EMISOR2",
          rfc_receptor: "UVW012", # Esta NO debe aparecer
          total: 2500
        )

        # Buscar por RFC receptor
        get :index, params: { rfc_receptor: "XYZ" }

        # Verificar
        expect(response).to have_http_status(:success)
        expect(assigns(:invoices)).to include(invoice1) # Expectativa: @invoices debe contener invoice1 (porque "XYZ789" empieza con "XYZ")
        expect(assigns(:invoices)).not_to include(invoice2) # NO debe aparecer
    end
  end
end
