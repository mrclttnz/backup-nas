#!/bin/bash

# Save environment variables so they are available to the cron job
printenv | grep -v "no_proxy" >> /etc/environment


# Create the log file to be able to run tail
touch /var/log/cron.log

# Start the cron service
cron

# Execute the command passed to the container
exec "$@"
