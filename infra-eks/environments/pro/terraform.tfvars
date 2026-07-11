environment  = "pro"
project_name = "infra-eks"
region       = "us-east-2"

vpc_id = "<COLOQUE_AQUI_O_ID_DA_VPC>"
private_subnet_ids = [
  "<COLOQUE_AQUI_O_ID_DA_SUBNET_1>",
  "<COLOQUE_AQUI_O_ID_DA_SUBNET_2>",
  "<COLOQUE_AQUI_O_ID_DA_SUBNET_3>"
]

tags = {
  Owner = "platform"
  Tier  = "pro"
}
