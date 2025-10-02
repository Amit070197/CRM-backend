require 'swagger_helper'

RSpec.describe 'Contacts API', type: :request do
  path '/contacts' do
    get 'Retrieves all contacts for the authenticated user' do
      tags 'Contacts'
      security [bearerAuth: []]
      produces 'application/json'
      response '200', 'contacts found' do
        run_test!
      end
    end
    post 'Creates a contact for the authenticated user' do
      tags 'Contacts'
      security [bearerAuth: []]
      consumes 'application/json'
      parameter name: :contact, in: :body, schema: {
        type: :object,
        properties: {
          name: { type: :string },
          email: { type: :string },
          phone: { type: :string },
          company: { type: :string },
          notes: { type: :string }
        },
        required: [ 'name', 'email' ]
      }
      response '201', 'contact created' do
        run_test!
      end
    end
  end
  path '/contacts/{id}' do
    get 'Retrieves a contact' do
      tags 'Contacts'
      security [bearerAuth: []]
      produces 'application/json'
      parameter name: :id, in: :path, type: :string
      response '200', 'contact found' do
        run_test!
      end
    end
    patch 'Updates a contact' do
      tags 'Contacts'
      security [bearerAuth: []]
      consumes 'application/json'
      parameter name: :id, in: :path, type: :string
      parameter name: :contact, in: :body, schema: {
        type: :object,
        properties: {
          name: { type: :string },
          email: { type: :string },
          phone: { type: :string },
          company: { type: :string },
          notes: { type: :string }
        }
      }
      response '200', 'contact updated' do
        run_test!
      end
    end
    delete 'Deletes a contact' do
      tags 'Contacts'
      security [bearerAuth: []]
      parameter name: :id, in: :path, type: :string
      response '204', 'contact deleted' do
        run_test!
      end
    end
  end
end
