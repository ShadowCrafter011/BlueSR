# RailsSettings Model
class Setting < RailsSettings::Base
  cache_prefix { "v1" }

  field :fishing_enabled, type: :boolean, default: true
end
