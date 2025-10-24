# syntax=docker/dockerfile:1

ARG RUBY_VERSION=3.3.7
FROM ruby:${RUBY_VERSION}

WORKDIR /workspace


# Install OS dependencies
RUN apt-get update -qq && \
    apt-get install --no-install-recommends -y \
    build-essential curl git postgresql-client libpq-dev nodejs && \
    rm -rf /var/lib/apt/lists/*

# Install Bundler dan Rails
RUN gem install bundler && gem install rails

RUN rails new . --skip-bundle --database=postgresql --force



# Run the application as a non-root user.

# Copy entrypoint.sh to the container
COPY entrypoint.sh /usr/bin/entrypoint
RUN chmod +x /usr/bin/entrypoint

ENTRYPOINT ["entrypoint"]

