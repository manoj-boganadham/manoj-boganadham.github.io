FROM ruby:3.2

# Install dependencies
RUN apt-get update -qq && apt-get install -y build-essential

# Set working directory
WORKDIR /usr/src/app

# Install Jekyll and Bundler
RUN gem install jekyll bundler

# Copy Gemfile
COPY Gemfile ./

# Install gems
RUN bundle install

# Default command to serve the site
# --host 0.0.0.0 is required for Docker
CMD ["bundle", "exec", "jekyll", "serve", "--host", "0.0.0.0", "--livereload"]
