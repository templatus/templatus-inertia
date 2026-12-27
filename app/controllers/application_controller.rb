class ApplicationController < ActionController::Base
  include InertiaErrors

  inertia_share flash: lambda {
    { notice: flash.notice, alert: flash.alert }.compact
  }
end
