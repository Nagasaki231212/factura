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

      # Buscar por RFC emisor con ransack
      get :index, params: { q: { rfc_emisor_start: "ABC" } }

      # verificando respuesta
      expect(response).to have_http_status(:success)
      expect(assigns(:invoices)).to include(@invoice_abc) # Expectativa: @invoices debe contener la factura ABC
      expect(assigns(:invoices)).not_to include(@invoice_def) # NO debe aparecer la factura DEF
    end

    it "probar que el filtro de RFC receptor funcione " do

      # Buscar por RFC receptor con ransack
      get :index, params: { q: { rfc_receptor_start: "XYZ" } }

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
      get :index, params: { q: { fecha_eq: "2025-09-05"  } }

      # Verificar
      expect(response).to have_http_status(:success)
      expect(assigns(:invoices)).to include(invoice_fecha) # SÍ debe aparecer (fecha exacta)
      expect(assigns(:invoices)).not_to include(@invoice_abc) # NO debe aparecer (fecha diferente)
    end

    it "probar que el filtro de folio funcione" do

      # Buscar por folio específico
      get :index, params: { q: { folio_eq: "A001"  } }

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

    it "prueba RFC emisor en formato JSON" do

      # Buscar RFC emisor en formato JSON con ransack
      get :index, params: { q: { rfc_emisor_start: "ABC" } }, format: :json
      expect(response).to have_http_status(:success)
      expect(response.content_type).to include('application/json')

      # Convertims la respuesta JSON a ojeto Ruby
      json_response = JSON.parse(response.body)
      expect(json_response.length).to eq(1)  # Solo debe encontrar 1 sola factura
      expect(json_response.first['rfc_emisor']).to eq("ABC123") # Verifica que el RFC sea el correcto
    end

    it "prueba RFC receptor en formato JSON" do

      # Buscar RFC receptor en formato JSON con ransack
      get :index, params: { q: { rfc_receptor_start: "XYZ" } }, format: :json
      expect(response).to have_http_status(:success)
      expect(response.content_type).to include('application/json')

      # Convertimos la respuesta JSON a objeto Ruby
      json_response = JSON.parse(response.body)
      expect(json_response.length).to eq(1) # Solo debe encontrar 1 sola factura
      expect(json_response.first['rfc_receptor']).to eq("XYZ789") # Verifica que el RFC sea el correcto
    end

    it "prueba fecha en formato JSON" do
      # Crear factura con fecha específica para JSON
      fecha_especifica = Date.parse("2025-09-05")
      invoice_fecha = Invoice.create!(
        folio: "JSON012",
        fecha: fecha_especifica, # Fecha específica para buscar el JSON
        rfc_emisor: "JSON1232",
        rfc_receptor: "JSON2323",
        total: 12000 # como lo que voy a ganar
      )

      # Buscar por fecha en formato JSON con ransack
      get :index, params: { q: { fecha_eq: "2025-09-05" } }, format: :json
      expect(response).to have_http_status(:success)
      expect(response.content_type).to include('application/json')

      # Convertimos la respuesta JSON a objeto Ruby
      json_response = JSON.parse(response.body)
      expect(json_response.length).to eq(1) # Solo debe encontrar 1 sola factura con la fecha
      expect(json_response.first['fecha']).to eq("2025-09-05") # Verifica que la fecha sea la correcta
    end

    it "prueba folio en formato JSON" do

      # Busca folio específico en formato JSON con ransack
      get :index, params: { q: { folio_eq: "A001" } }, format: :json
      expect(response).to have_http_status(:success)
      expect(response.content_type).to include('application/json')

      # Convertir respuesta JSON a objeto Ruby para verificar
      json_response = JSON.parse(response.body)
      expect(json_response.length).to eq(1) # Solo debe encontrar 1 factura con ese folio
      expect(json_response.first['folio']).to eq("A001") # Verifica que el folio sea el correcto
    end
  end
end
