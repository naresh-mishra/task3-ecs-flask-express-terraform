module "vpc" {
  source = "../../modules/vpc"
}

module "ecr" {
  source = "../../modules/ecr"
}

module "alb" {
  source = "../../modules/alb"

  vpc_id         = module.vpc.vpc_id
  public_subnets = module.vpc.public_subnets
}

module "ecs" {
  source = "../../modules/ecs"

  vpc_id           = module.vpc.vpc_id
  public_subnets   = module.vpc.public_subnets

  flask_repo_url   = module.ecr.flask_repo_url
  express_repo_url = module.ecr.express_repo_url

  flask_tg_arn     = module.alb.flask_tg_arn
  express_tg_arn   = module.alb.express_tg_arn
}