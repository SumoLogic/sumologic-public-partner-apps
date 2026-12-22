resource "sumologic_field_extraction_rule" "circleci_orb_build_fer" {
  name             = "SDO - CircleCI Build"
  scope            = "_sourceCategory=circleci/job-collector"
  enabled          = true
  depends_on       = [sumologic_field.commit_id, sumologic_field.datetime_epoch, sumologic_field.environment_name, sumologic_field.event_type, sumologic_field.repository_name, sumologic_field.service, sumologic_field.status, sumologic_field.team]
  parse_expression = <<EOT
    json "workflows.job_name" as job_type
    |where toLowerCase(job_type) matches "*build*" 
    |json "custom_data.env","custom_data.team","custom_data.service","workflows.job_id","user.login","build_url","start_time","branch","outcome","reponame","vcs_revision","job_name","build_num","messages" as environment_name,team,service,trace_id,user,link,datetime,target_branch,job_status,repository_name,commit_id,job_name,build_number,message nodrop
    | if(job_status == "success", "Success", "Failed") as status
    | toLong(parseDate(datetime, "yyyy-MM-dd'T'HH:mm:ss.SSS'Z'")) as datetime_epoch
    | concat(job_type, " # ",build_number) as title
    |"build" as event_type
    EOT
}

resource "sumologic_field_extraction_rule" "circleci_orb_deploy_fer" {
  name             = "SDO - CircleCI Deploy"
  scope            = "_sourceCategory=circleci/job-collector"
  enabled          = true
  depends_on       = [sumologic_field.commit_id, sumologic_field.datetime_epoch, sumologic_field.environment_name, sumologic_field.event_type, sumologic_field.repository_name, sumologic_field.service, sumologic_field.status, sumologic_field.team]
  parse_expression = <<EOT
    json "workflows.job_name" as job_type
    |where toLowerCase(job_type) matches ("*deploy*")
    |json "custom_data.env","custom_data.team","custom_data.service","workflows.job_id","user.login","build_url","start_time","branch","outcome","reponame","vcs_revision","job_name","messages","build_num" as environment_name,team,service,trace_id,user,link,datetime,target_branch,job_status,repository_name,commit_id,job_name,message,job_num nodrop
    | if(job_status == "success", "Success", "Failed") as status
    | toLong(parseDate(datetime, "yyyy-MM-dd'T'HH:mm:ss.SSS'Z'","etc/utc")) as datetime_epoch
    | concat(job_type, " # ",job_num) as title
    |"deploy" as event_type
    EOT
}
