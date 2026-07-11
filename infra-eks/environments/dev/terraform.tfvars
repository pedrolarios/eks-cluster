environment  = "dev"
project_name = "infra-eks"
region       = "us-east-2"

vpc_id = "vpc-f07bad9b"
private_subnet_ids = [
  "subnet-7abc4511",
  "subnet-29320553",
  "subnet-7f45da33"
]

tags = {
  Owner = "platform"
  Tier  = "dev"
}
