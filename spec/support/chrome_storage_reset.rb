# frozen_string_literal: true

require 'capybara/selenium/driver'

# Chrome 158+ rejects the '*' origin Capybara 3.40 clears storage with. Delete this
# once a release includes https://github.com/teamcapybara/capybara/pull/2868
module ChromeStorageReset
  private

  def execute_cdp(command, params = {})
    return super unless command == 'Storage.clearDataForOrigin' && params[:origin] == '*'

    super('Network.clearBrowserCookies')
    super(command, params.merge(origin: session.server_url)) if session&.server_url
  end
end
Capybara::Selenium::Driver::ChromeDriver.prepend(ChromeStorageReset)
