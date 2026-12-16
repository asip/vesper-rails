# frozen_string_literal: true

module Vesper
  module Devise
    module JWT
      # Vesper::Devise::JWT::FailureApp module
      module FailureApp
        def http_auth
          self.status = 401
          self.headers["WWW-Authenticate"] = %(Basic realm=#{Devise.http_authentication_realm.inspect}) if http_auth_header?
          if request.content_type == "application/json" || request_format == :json
            self.content_type = "application/problem+json"
          else
            self.content_type = request.format.to_s
          end
          self.response_body = http_auth_body
        end

        protected

        def http_auth_body
          return i18n_message unless request_format
          format = request_format
          # puts format
          method = "to_#{format}"
          # puts method
          if format == :xml
            { error: i18n_message }.to_xml(root: "errors")
          elsif format == :json
            JsonUtil.stringify({ title: "Unauthorized", detail: i18n_message })
          elsif {}.respond_to?(method)
            { error: i18n_message }.send(method)
          else
            i18n_message
          end
        end
      end
    end
  end
end
