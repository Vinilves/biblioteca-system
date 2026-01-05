class ApplicationController < ActionController::Base
  include Pundit

  before_action :authenticate_user!
  allow_browser versions: :modern
end
