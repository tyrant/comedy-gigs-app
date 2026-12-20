# Use this file to easily define all of your cron jobs.
# Learn more: http://github.com/javan/whenever

# Set environment to run in production mode
set :environment, "production"

# Set output path for cron logs
set :output, { error: "/home/noob/comedy-gigs-app/shared/log/cron_error.log", standard: "/home/noob/comedy-gigs-app/shared/log/cron.log" }

# Set job template to include the correct environment and path
set :job_template, '/bin/bash -l -c ":job"'

# Ruby through rbenv by its full path: the server sets rbenv up in .bashrc,
# which a cron job's login shell doesn't read, so plain `bundle` isn't found.
# rbenv picks the release's .ruby-version.
job_type :rake, "cd :path && :environment_variable=:environment /home/noob/.rbenv/bin/rbenv exec bundle exec rake :task --silent :output"

# Every source's import (Ticketmaster, Eventfinda, Skiddle), bios, a prune
# of old gigs, then tours. 13:10 UTC is 2:10 am in NZ summer, when the sites
# are quiet, and done before the monitor checks for missing runs at 14:00 UTC
every 1.day, at: "1:10 pm" do
  rake "import:all"
end

# Uncomment and modify for additional scheduled tasks
# every :sunday, at: '12:00 pm' do
#   rake 'some:weekly:task'
# end
