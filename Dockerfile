FROM ruby:3.4.2

# Install system dependencies including Node.js and Yarn
RUN curl -fsSL https://deb.nodesource.com/setup_18.x | bash - && \
    apt-get update -qq && apt-get install -y \
    nodejs \
    postgresql-client \
    build-essential \
    libpq-dev \
    && rm -rf /var/lib/apt/lists/*

# Install Yarn
RUN npm install --global yarn

# Set working directory
WORKDIR /app

# Copy Gemfile and Gemfile.lock
COPY Gemfile Gemfile.lock ./

# Install gems
RUN bundle install

# Copy the rest of the application
COPY . .

# Create assets directories if they don't exist
RUN mkdir -p app/assets/config app/assets/javascripts app/assets/stylesheets app/assets/images app/assets/builds

# Expose port 3000
EXPOSE 3000

CMD ["rails", "server", "-b", "0.0.0.0"]
