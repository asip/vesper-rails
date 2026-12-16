# frozen_string_literal: true

Rails.application.config.to_prepare do
  ActiveModel::Type.register(:hash, Vesper::Model::Types::HashType)
end
