local env = require("../../../env")

wrk.headers["Content-Type"] = "application/json"

thread_id = tostring({}):sub(8)
counter = 0

request = function()
  counter = counter + 1
  local unique = thread_id .. "_" .. counter

  local body = string.format([[
{
  "name": "admin_%s",
  "email": "admin_%s@admin.com",
  "password": "Rahasia123!",
  "role_ids": ["ec4d37b8-57b7-406c-8fd4-aa28c7480ffd"]
}
]], unique, unique)

  wrk.method = "POST"
  wrk.path   = "/api/v1/iam/users"
  wrk.body   = body
  wrk.headers["Authorization"] = "Bearer " .. env.accessToken

  return wrk.format()
end
