# frozen_string_literal: true

##
# Capybara 3.40 resets Chrome sessions with Storage.clearDataForOrigin(origin: "*"), which newer Chrome rejects
# as an invalid URL. Clear cookies and the app server's storage explicitly instead.
module ChromeStorageResetFix
  def execute_cdp(cmd, params = {})
    return super unless cmd == "Storage.clearDataForOrigin" && params[:origin] == "*"

    super("Network.clearBrowserCookies")
    origins = [Capybara.app_host, Capybara.current_session.server&.base_url].compact.uniq
    origins.each { |origin| super(cmd, params.merge(origin: origin)) }
  end
end

Capybara::Selenium::Driver::ChromeDriver.prepend(ChromeStorageResetFix)
