output "created_files" {
  value = {
    for env, mod in module.files :
    env => mod.file_name
  }
}
