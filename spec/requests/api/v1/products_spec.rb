require 'swagger_helper'

RSpec.describe 'Products API', type: :request do

  path '/api/v1/products' do

    get 'List Products' do

      tags 'Products'

      produces 'application/json'

      parameter name: :page,
                in: :query,
                type: :integer,
                required: false

      parameter name: :per_page,
                in: :query,
                type: :integer,
                required: false

      parameter name: :search,
                in: :query,
                type: :string,
                required: false

      parameter name: :category_id,
                in: :query,
                type: :integer,
                required: false

      parameter name: :city,
                in: :query,
                type: :string,
                required: false

      parameter name: :organic,
                in: :query,
                type: :boolean,
                required: false

      parameter name: :available,
                in: :query,
                type: :boolean,
                required: false

      parameter name: :min_price,
                in: :query,
                type: :number,
                required: false

      parameter name: :max_price,
                in: :query,
                type: :number,
                required: false

      parameter name: :sort,
                in: :query,
                type: :string,
                required: false

      response '200', 'Products Found' do

        run_test!

      end

    end

  end

  path '/api/v1/products/{id}' do

    get 'Show Product' do

      tags 'Products'

      produces 'application/json'

      parameter name: :id,
                in: :path,
                type: :integer

      response '200', 'Product Found' do

        let(:category) do
          Category.create!(
            name: 'Vegetables'
          )
        end

        let(:user) do
          User.create!(
            name: 'Admin',
            phone: '9999999999',
            role: :admin
          )
        end

        let(:id) do
          Product.create!(
            category: category,
            user: user,
            name: 'Tomato',
            slug: 'tomato',
            price: 40,
            quantity: 1,
            unit: 'kg'
          ).id
        end

        run_test!

      end

    end

  end

  path '/api/v1/products' do

    post 'Create Product' do

      tags 'Products'

      security [Bearer: []]

      consumes 'application/json'

      produces 'application/json'

      parameter name: :product,
                in: :body,
                schema: {

                  type: :object,

                  properties: {

                    category_id: {
                      type: :integer,
                      example: 1
                    },

                    name: {
                      type: :string,
                      example: "Tomato"
                    },

                    description: {
                      type: :string,
                      example: "Fresh Tomato"
                    },

                    price: {
                      type: :number,
                      example: 40
                    },

                    discount_price: {
                      type: :number,
                      example: 35
                    },

                    quantity: {
                      type: :number,
                      example: 1
                    },

                    unit: {
                      type: :string,
                      example: "kg"
                    },

                    stock: {
                      type: :integer,
                      example: 100
                    },

                    city: {
                      type: :string,
                      example: "Nagpur"
                    },

                    is_available: {
                      type: :boolean,
                      example: true
                    },

                    is_featured: {
                      type: :boolean,
                      example: true
                    },

                    is_organic: {
                      type: :boolean,
                      example: true
                    }

                  },

                  required: %w[
                    category_id
                    name
                    price
                    quantity
                    unit
                  ]

                }

      response '201', 'Created Successfully' do

        let(:product) do

          {
            category_id: 1,
            name: "Tomato",
            description: "Fresh Tomato",
            price: 40,
            discount_price: 35,
            quantity: 1,
            unit: "kg",
            stock: 100,
            city: "Nagpur",
            is_available: true,
            is_featured: true,
            is_organic: true
          }

        end

        run_test!

      end

    end

  end

  path '/api/v1/products/{id}' do

    patch 'Update Product' do

      tags 'Products'

      security [Bearer: []]

      consumes 'application/json'

      parameter name: :id,
                in: :path,
                type: :integer

      parameter name: :product,
                in: :body,
                schema: {

                  type: :object,

                  properties: {

                    name: {
                      type: :string
                    },

                    price: {
                      type: :number
                    }

                  }

                }

      response '200', 'Updated Successfully' do

        run_test!

      end

    end

  end

  path '/api/v1/products/{id}' do

    delete 'Delete Product' do

      tags 'Products'

      security [Bearer: []]

      parameter name: :id,
                in: :path,
                type: :integer

      response '200', 'Deleted Successfully' do

        run_test!

      end

    end

  end

  
end 