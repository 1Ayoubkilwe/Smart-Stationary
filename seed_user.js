use StationeryDb
db.Users.insertOne({
    "Username": "admin",
    "Password": "password",
    "Role": "Owner"
})
print("Admin user created: admin / password")
