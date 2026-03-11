################################################################################
# SQS Queue
################################################################################

resource "aws_sqs_queue" "this" {
  name = "${var.project_name}-${var.environment}-${var.queue_name}"

  visibility_timeout_seconds = var.visibility_timeout_seconds
  message_retention_seconds  = var.message_retention_seconds
  max_message_size           = var.max_message_size
  delay_seconds              = var.delay_seconds
  receive_wait_time_seconds  = var.receive_wait_time_seconds

  sqs_managed_sse_enabled = var.sqs_managed_sse_enabled
  kms_master_key_id       = var.kms_master_key_id

  redrive_policy = var.enable_dlq ? jsonencode({
    deadLetterTargetArn = aws_sqs_queue.dlq[0].arn
    maxReceiveCount     = var.max_receive_count
  }) : null

  tags = merge(var.tags, {
    Name = "${var.project_name}-${var.environment}-${var.queue_name}"
  })
}

################################################################################
# Dead Letter Queue (Optional)
################################################################################

resource "aws_sqs_queue" "dlq" {
  count = var.enable_dlq ? 1 : 0

  name                       = "${var.project_name}-${var.environment}-${var.queue_name}-dlq"
  message_retention_seconds  = var.dlq_message_retention_seconds
  sqs_managed_sse_enabled    = var.sqs_managed_sse_enabled
  kms_master_key_id          = var.kms_master_key_id

  tags = merge(var.tags, {
    Name = "${var.project_name}-${var.environment}-${var.queue_name}-dlq"
  })
}

################################################################################
# Queue Policy (Optional)
################################################################################

resource "aws_sqs_queue_policy" "this" {
  count = var.queue_policy != null ? 1 : 0

  queue_url = aws_sqs_queue.this.id
  policy    = var.queue_policy
}
