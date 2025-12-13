class HomeController < ApplicationController
  before_action :require_authentication
  
  def index
    Rails.logger.debug("SESSION: #{session.to_hash}")
    Rails.logger.debug("COOKIES: #{cookies.to_hash.keys}")
  end
end
