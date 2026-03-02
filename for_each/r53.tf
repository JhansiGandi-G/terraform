
resource "aws_route53_record" "www"{
    for_each = aws_instance.example
    zone_id = var.zone_id
    name = "${each.key}.${var.domain_name}"
    type = "A"
    ttl = 1
    records = [each.value.private_ip]
    allow_overwrite = true
}

resource "aws_route53_record" "www1" {
  zone_id = var.zone_id
  # interpolation
  name    = "roboshop.${var.domain_name}" # roboshop.daws88s.online
  type    = "A"
  ttl     = 1
  records = [lookup(aws_instance.example, "frontend").public_ip]
  allow_overwrite = true
}

# resource "aws_route53_record" "www" {
#   for_each = aws_instance.example
#   zone_id = var.zone_id
#   name    = each.key == "frontend" ? var.domain_name : "${each.key}.${var.domain_name}"
#   type    = "A"
#   ttl     = 1
#   records = each.key == "frontend" ? [each.value.public_ip] : [each.value.private_ip]
#   # if records already exists
#   allow_overwrite = true
# }