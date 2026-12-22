require 'database_cleaner/active_record'

RSpec.configure do |config|
  config.before(:suite) do
    DatabaseCleaner[:active_record].clean_with(:truncation)
    DatabaseCleaner[:active_record].strategy = :truncation, { cache_tables: false }
  end

  config.before(:each) do |example|
    ActiveRecord::Base.connection_pool.pin_connection!(true) unless example.metadata[:js]
  end

  config.after(:each) do |example|
    if example.metadata[:js]
      DatabaseCleaner[:active_record].clean
    else
      ActiveRecord::Base.connection_pool.unpin_connection!
    end
  end
end
