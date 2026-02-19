package test

import (
	"testing"
	"fmt"
	"strings"

	"github.com/gruntwork-io/terratest/modules/aws"
	"github.com/gruntwork-io/terratest/modules/random"
	"github.com/gruntwork-io/terratest/modules/terraform"
	"github.com/stretchr/testify/assert"
	"github.com/stretchr/testify/require"
)

const awsRegion = "us-east-1"

// TestBasicExample validates the basic example deploys and outputs are correct.
func TestBasicExample(t *testing.T) {
	t.Parallel()

	uniqueID := strings.ToLower(random.UniqueId())
	name := fmt.Sprintf("test-%s", uniqueID)

	terraformOptions := &terraform.Options{
		TerraformDir: "../examples/basic",
		Vars: map[string]interface{}{
			"name":        name,
			"environment": "dev",
		},
		EnvVars: map[string]string{
			"AWS_DEFAULT_REGION": awsRegion,
		},
	}

	defer terraform.Destroy(t, terraformOptions)
	terraform.InitAndApply(t, terraformOptions)

	bucketID := terraform.Output(t, terraformOptions, "bucket_id")
	require.NotEmpty(t, bucketID)

	// Validate the bucket exists
	aws.AssertS3BucketExists(t, awsRegion, bucketID)

	// Validate versioning is enabled
	actualStatus := aws.GetS3BucketVersioning(t, awsRegion, bucketID)
	assert.Equal(t, "Enabled", actualStatus)
}

// TestCompleteExample validates all features of the complete example.
func TestCompleteExample(t *testing.T) {
	t.Parallel()

	uniqueID := strings.ToLower(random.UniqueId())
	name := fmt.Sprintf("test-%s", uniqueID)

	terraformOptions := &terraform.Options{
		TerraformDir: "../examples/complete",
		Vars: map[string]interface{}{
			"name":        name,
			"environment": "production",
		},
		EnvVars: map[string]string{
			"AWS_DEFAULT_REGION": awsRegion,
		},
	}

	defer terraform.Destroy(t, terraformOptions)
	terraform.InitAndApply(t, terraformOptions)

	bucketID := terraform.Output(t, terraformOptions, "bucket_id")
	bucketARN := terraform.Output(t, terraformOptions, "bucket_arn")
	logGroup := terraform.Output(t, terraformOptions, "log_group")

	require.NotEmpty(t, bucketID)
	require.NotEmpty(t, bucketARN)
	require.NotEmpty(t, logGroup)

	// Validate bucket exists and is properly configured
	aws.AssertS3BucketExists(t, awsRegion, bucketID)

	actualStatus := aws.GetS3BucketVersioning(t, awsRegion, bucketID)
	assert.Equal(t, "Enabled", actualStatus)
}
