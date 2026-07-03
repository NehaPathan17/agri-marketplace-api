require 'swagger_helper'

RSpec.describe 'Authentication API', type: :request do

  path '/api/v1/login' do
    post 'Login User' do
      tags 'Authentication'
      consumes 'application/json'
      produces 'application/json'

      parameter name: :login_params,
          in: :body,
          schema: {
            type: :object,
            properties: {
              phone: {
                type: :string,
                example: '9999999999'
              }
            },
            required: ['phone']
          }
      response '200', 'Login Successful' do
        let(:login_params) { { phone: '9999999999' } }
        run_test!
      end

    end

  end

end