terraform {
  backend "s3" {
    # Твій бакет, який ми створили раніше
    bucket = "tf-state-lab3-mykhaylyuk-yarema-12"
    # Шлях до файлу стану згідно з варіантом 12
    key     = "env/dev/var-12.tfstate"
    region  = "eu-central-1"
    encrypt = true
    # Нова фішка Terraform 1.10+ для блокування без DynamoDB
    use_lockfile = true
  }
}