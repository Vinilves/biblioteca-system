class ApplicationController < ActionController::Base
  include Pundit::Authorization

  before_action :authenticate_user!
  allow_browser versions: :modern
end
