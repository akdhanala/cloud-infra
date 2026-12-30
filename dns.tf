# The zone was created outside Terraform, so it's only looked up here
data "aws_route53_zone" "akhilles" {
  name         = "akhilles.com"
  private_zone = false
}

# Points akhilles.com at the Vercel project "home-assistant"
resource "aws_route53_record" "apex" {
  zone_id = data.aws_route53_zone.akhilles.zone_id
  name    = "akhilles.com"
  type    = "A"
  ttl     = 300
  records = ["216.198.79.1", "64.29.17.1"]
}
