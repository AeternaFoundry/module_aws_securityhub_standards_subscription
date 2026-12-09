resource "aws_securityhub_standards_subscription" "securityhub_standards_subscriptions" {
  for_each = var.securityhub_standards_subscriptions

  standards_arn = each.value.standards_arn
  region        = each.value.region

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
    }
  }
}

