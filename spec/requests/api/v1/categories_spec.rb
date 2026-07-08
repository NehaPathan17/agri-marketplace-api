require 'swagger_helper'

RSpec.describe 'Categories API', type: :request do

  path '/api/v1/categories' do

    get 'List Categories' do

      tags 'Categories'

      produces 'application/json'

      parameter name: :page,
                in: :query,
                type: :integer,
                required: false,
                description: 'Page Number'

      parameter name: :per_page,
                in: :query,
                type: :integer,
                required: false,
                description: 'Records Per Page'

      parameter name: :search,
                in: :query,
                type: :string,
                required: false,
                description: 'Search Category'

      response '200', 'Categories Found' do

        run_test!

      end

    end

  end

  path '/api/v1/categories/{id}' do

    get 'Show Category' do

      tags 'Categories'

      produces 'application/json'

      parameter name: :id,
                in: :path,
                type: :integer

      response '200', 'Category Found' do

        let(:id) do
          Category.create!(
            name: "Vegetables",
            description: "Fresh Vegetables"
          ).id
        end

        run_test!

      end

    end

  end

  path '/api/v1/categories' do

    post 'Create Category' do

      tags 'Categories'

      security [Bearer: []]

      consumes 'application/json'

      produces 'application/json'

      security [Bearer: []]

      parameter name: :category,
                in: :body,
                schema: {
                  type: :object,
                  properties: {

                    name: {
                      type: :string,
                      example: 'Vegetables'
                    },

                    description: {
                      type: :string,
                      example: 'Fresh Vegetables'
                    },

                    image_url: {
                      type: :string,
                      example: 'vegetables.png'
                    },

                    display_order: {
                      type: :integer,
                      example: 1
                    },

                    is_active: {
                      type: :boolean,
                      example: true
                    }

                  },

                  required: ['name']

                }

      response '201', 'Category Created' do

        let(:category) do

          {
            name: "Vegetables",
            description: "Fresh Vegetables",
            image_url: "vegetables.png",
            display_order: 1,
            is_active: true
          }

        end

        run_test!

      end

    end

  end

  path '/api/v1/categories/{id}' do

    patch 'Update Category' do

      tags 'Categories'

      security [Bearer: []]

      consumes 'application/json'

      parameter name: :id,
                in: :path,
                type: :integer

      parameter name: :category,
                in: :body,
                schema: {

                  type: :object,

                  properties: {

                    name: {
                      type: :string
                    }

                  }

                }

      response '200', 'Updated Successfully' do

        let(:id) do
          Category.create!(
            name: "Vegetables"
          ).id
        end

        let(:category) do

          {
            name: "Fresh Vegetables"
          }

        end

        run_test!

      end

    end

  end

  path '/api/v1/categories/{id}' do

    delete 'Delete Category' do

      tags 'Categories'

      security [Bearer: []]

      parameter name: :id,
                in: :path,
                type: :integer

      response '204', 'Deleted Successfully' do

        let(:id) do
          Category.create!(
            name: "Vegetables"
          ).id
        end

        run_test!

      end

    end

  end



end