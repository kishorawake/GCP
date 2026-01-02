project  = "kkgcplabs01-022"
region   = "us-central1"
vpc_name = "my-vpc-new"
subnet_configs = [
  {
    name                     = "subnet-1-new"
    cidr                     = "10.0.1.0/24"
    private_ip_google_access = false
  },
  {
    name                     = "subnet-2-new"
    cidr                     = "10.0.2.0/24"
    private_ip_google_access = true
  }
]