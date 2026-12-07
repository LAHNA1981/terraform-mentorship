package test

import (
	"testing"

	"github.com/gruntwork-io/terratest/modules/terraform/v2"
	"github.com/stretchr/testify/assert"
)

func TestVpcWrapper(t *testing.T) {
	t.Parallel()
	terraformOptions := terraform.WithDefaultRetryableErrors(t, &terraform.Options{
		TerraformDir: "../modules/vpc-wrapper",
		Vars: map[string]interface{}{
			"name":               "test-vpc-wrapper",
			"cidr":               "10.99.0.0/16",
			"az_count":           2,
			"enable_nat_gateway": false,
			"tags": map[string]string{
				"Environment": "test",
			},
		},
	})

	ctx := t.Context()
	defer terraform.DestroyContext(t, ctx, terraformOptions)
	terraform.InitAndApplyContext(t, ctx, terraformOptions)

	// Assertions
	vpcID := terraform.OutputContext(t, ctx, terraformOptions, "vpc_id")
	assert.NotEmpty(t, vpcID, "VPC ID should not be empty")

	publicSubnetIDs := terraform.OutputListContext(t, ctx, terraformOptions, "public_subnet_ids")
	assert.Equal(t, 2, len(publicSubnetIDs), "Should have 2 public subnets")

	privateSubnetIDs := terraform.OutputListContext(t, ctx, terraformOptions, "private_subnet_ids")
	assert.Equal(t, 2, len(privateSubnetIDs), "Should have 2 private subnets")
}
