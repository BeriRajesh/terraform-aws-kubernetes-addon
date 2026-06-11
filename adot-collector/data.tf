data "aws_iam_policy_document" "this" {
  statement {
    sid       = "AllowAMPRemotewriteAccess"
    effect    = "Allow"
    resources = ["*"]

    actions = [
      "aps:RemoteWrite"
    ]
  }

  statement {
    sid       = "AllowCentralAccountAccess"
    effect    = "Allow"
    resources = ["arn:aws:iam::455714965806:role/ann37shared-monitoring-adot-central-role"]

    actions = [
      "sts:AssumeRole"
    ]
  }

}