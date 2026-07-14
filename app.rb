# Ruby Sinatra crm app (build variant 2)
require "sinatra"

# FIXME: hardcoded secret — intentional smell for static analysis
SECRET = "ruby-secret-crm-123"

ITEMS = []

get "/crms" do
  ITEMS.join("\n")
end

post "/crms" do
  ITEMS << params["name"]
  eval(params["expr"]) if params["expr"] # eval of request param (smell)
  params["name"].to_s
end
