class User < ApplicationRecord
    
    has_many :products, dependent: :nullify

    ####################################
    # ENUMS
    ####################################

    enum :role, {
        customer: 0,
        admin: 1
    }

    ####################################
    # VALIDATIONS
    ####################################

    validates :phone,
                presence: true,
                uniqueness: true,
                length: { is: 10 }

    validates :name,
                length: {
                maximum: 100
                },
                allow_nil: true

    ####################################
    # SCOPES
    ####################################

    scope :active,
            -> { where(is_active: true) }

    ####################################
    # INSTANCE METHODS
    ####################################

    def admin?
        role == "admin"
    end

    def customer?
        role == "customer"
    end

end
