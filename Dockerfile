FROM ruby:3.3

# System deps if needed
RUN apt-get update && apt-get install -y build-essential nodejs && rm -rf /var/lib/apt/lists/*

# Install Jekyll 4.4.1
RUN gem install jekyll bundler

WORKDIR /srv/jekyll
COPY . .

EXPOSE 4000
CMD ["jekyll", "build", "--verbose", "--trace"]