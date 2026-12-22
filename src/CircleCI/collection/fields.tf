resource "sumologic_field" "commit_id" {
	data_type  = "String"
	field_name = "commit_id"
	state      = "Enabled"
}

resource "sumologic_field" "datetime_epoch" {
	data_type  = "Long"
	field_name = "datetime_epoch"
	state      = "Enabled"
}

resource "sumologic_field" "environment_name" {
	data_type  = "String"
	field_name = "environment_name"
	state      = "Enabled"
}

resource "sumologic_field" "event_type" {
	data_type  = "String"
	field_name = "event_type"
	state      = "Enabled"
}

resource "sumologic_field" "repository_name" {
	data_type  = "String"
	field_name = "repository_name"
	state      = "Enabled"
}

resource "sumologic_field" "service" {
	data_type  = "String"
	field_name = "service"
	state      = "Enabled"
}

resource "sumologic_field" "status" {
	data_type  = "String"
	field_name = "status"
	state      = "Enabled"
}

resource "sumologic_field" "team" {
	data_type  = "String"
	field_name = "team"
	state      = "Enabled"
}
